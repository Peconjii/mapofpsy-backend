package com.psytrance.psytrance_tracker_backend.service.site;

import com.psytrance.psytrance_tracker_backend.service.map.MapFestivals;
import org.springframework.jdbc.core.simple.JdbcClient;
import org.springframework.stereotype.Service;

import java.io.IOException;
import java.io.InputStream;
import java.net.InetAddress;
import java.net.URI;
import java.net.UnknownHostException;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.time.Clock;
import java.time.Duration;
import java.time.Instant;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import java.util.function.Function;
import java.util.stream.Collectors;

/**
 * Admin -> Upkeep: links to other sites that stopped working: festivals (site, tickets, gallery) and labels. Runs when an admin asks; the last result is kept in memory.
 * Instagram and Facebook answer scripts with a login page whatever the link, so those are only counted.
 */
@Service
public class LinkCheck {

    private static final int AT_ONCE = 12;
    private static final int REDIRECTS = 5;

    /** Where the site uses a link. page: the path on our site; what: "Website", "Tickets"… */
    public record Link(String url, String page, String name, String what) {
    }

    /** gone: surely dead; else the site didn't answer us as it should, and an admin opens it by hand */
    public record Problem(String url, boolean gone, String problem, List<Link> usedAt) {
    }

    public record Result(Instant checkedAt, int checked, int skipped, List<Problem> problems) {
    }

    /** What a link answered: null when it works */
    record Answer(boolean gone, String problem) {
    }

    private final JdbcClient jdbc;
    private final MapFestivals mapFestivals;
    private final Clock clock;
    // Redirects are followed by hand, so every address on the way is checked (see isPublic)
    private final HttpClient http = HttpClient.newBuilder().connectTimeout(Duration.ofSeconds(8))
            .followRedirects(HttpClient.Redirect.NEVER).build();
    private volatile Result last;

    public LinkCheck(JdbcClient jdbc, MapFestivals mapFestivals, Clock clock) {
        this.jdbc = jdbc;
        this.mapFestivals = mapFestivals;
        this.clock = clock;
    }

    /** The last check, null before the first since the server started */
    public Result last() {
        return last;
    }

    /** Checks every link now: different sites at the same time, one site's links one after another */
    public synchronized Result check() {
        return check(this::ask);
    }

    // ask: what a link answers; separate so tests don't go online
    synchronized Result check(Function<String, Answer> ask) {
        Map<String, List<Link>> byUrl = links().stream().collect(Collectors.groupingBy(Link::url, LinkedHashMap::new, Collectors.toList()));
        List<String> urls = byUrl.keySet().stream().filter(url -> !isSocial(url)).toList();
        Map<String, List<String>> byHost = urls.stream().collect(Collectors.groupingBy(LinkCheck::host, LinkedHashMap::new, Collectors.toList()));
        List<Problem> problems = new ArrayList<>();
        ExecutorService pool = Executors.newFixedThreadPool(AT_ONCE);
        try {
            List<Future<List<Problem>>> running = byHost.values().stream().map(group -> pool.submit(() -> {
                List<Problem> found = new ArrayList<>();
                for (String url : group) {
                    Answer answer = ask.apply(url);
                    if (answer != null) {
                        found.add(new Problem(url, answer.gone(), answer.problem(), byUrl.get(url)));
                    }
                }
                return found;
            })).toList();
            for (Future<List<Problem>> site : running) {
                problems.addAll(site.get());
            }
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            throw new IllegalStateException("The check was stopped", e);
        } catch (java.util.concurrent.ExecutionException e) {
            throw new IllegalStateException("The check failed", e.getCause());
        } finally {
            pool.shutdownNow();
        }
        problems.sort(Comparator.comparing((Problem p) -> !p.gone()).thenComparing(p -> p.usedAt().get(0).name()));
        last = new Result(clock.instant(), urls.size(), byUrl.size() - urls.size(), problems);
        return last;
    }

    // ---- Which links ----

    List<Link> links() {
        List<Link> links = new ArrayList<>();
        Map<String, String> festivals = mapFestivals.all();
        mapFestivals.websites().forEach((id, url) -> add(links, url, "/festivals/" + id, festivals.get(id), "Website"));
        jdbc.sql("select festival_id, website_url, ticket_url, gallery_url from festival_profiles").query((rs, row) -> {
            String id = rs.getString(1);
            add(links, rs.getString(2), "/festivals/" + id, festivals.getOrDefault(id, id), "Website");
            add(links, rs.getString(3), "/festivals/" + id, festivals.getOrDefault(id, id), "Tickets");
            add(links, rs.getString(4), "/festivals/" + id, festivals.getOrDefault(id, id), "Gallery");
            return id;
        }).list();
        jdbc.sql("select label_name, website_url, bandcamp_url from label_profiles").query((rs, row) -> {
            String page = "/labels/" + java.net.URLEncoder.encode(rs.getString(1), java.nio.charset.StandardCharsets.UTF_8).replace("+", "%20");
            add(links, rs.getString(2), page, rs.getString(1), "Website");
            add(links, rs.getString(3), page, rs.getString(1), "Bandcamp");
            return page;
        }).list();
        return links;
    }

    private static void add(List<Link> links, String url, String page, String name, String what) {
        if (url != null && url.startsWith("https://")) {
            links.add(new Link(url.strip(), page, name == null ? page : name, what));
        }
    }

    private static String host(String url) {
        try {
            String host = URI.create(url).getHost();
            return host == null ? url : host.toLowerCase();
        } catch (IllegalArgumentException e) {
            return url;
        }
    }

    private static boolean isSocial(String url) {
        String host = host(url);
        return List.of("instagram.com", "facebook.com").stream().anyMatch(site -> host.equals(site) || host.endsWith("." + site));
    }

    // ---- Asking ----

    private Answer ask(String url) {
        String now = url;
        try {
            for (int i = 0; i <= REDIRECTS; i++) {
                URI uri = URI.create(now);
                if (uri.getHost() == null || !("https".equals(uri.getScheme()) || "http".equals(uri.getScheme()))) {
                    return new Answer(false, "not a web address");
                }
                if (!isPublic(uri.getHost())) {
                    return new Answer(false, "not a public address");
                }
                HttpRequest request = HttpRequest.newBuilder(uri).timeout(Duration.ofSeconds(12))
                        .header("User-Agent", "Mozilla/5.0 (compatible; link check)").GET().build();
                HttpResponse<InputStream> response = http.send(request, HttpResponse.BodyHandlers.ofInputStream());
                response.body().close();
                int status = response.statusCode();
                String to = response.headers().firstValue("Location").orElse(null);
                if (status >= 300 && status < 400 && to != null) {
                    now = uri.resolve(to).toString();
                    continue;
                }
                return answerOf(status);
            }
            return new Answer(false, "too many redirects");
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            return new Answer(false, "stopped");
        } catch (UnknownHostException e) {
            return new Answer(true, "no such site");
        } catch (javax.net.ssl.SSLException e) {
            return new Answer(false, "certificate problem");
        } catch (IllegalArgumentException e) {
            return new Answer(false, "not a web address");
        } catch (IOException e) {
            return new Answer(false, "no answer");
        }
    }

    static Answer answerOf(int status) {
        if (status < 400) {
            return null;
        }
        return status == 404 || status == 410 ? new Answer(true, "page not found (" + status + ")")
                : new Answer(false, status == 401 || status == 403 || status == 429 ? "refuses scripts (" + status + ")" : "answers with " + status);
    }

    // Owners write some of these links: the server must not be sent to itself or into its own network
    static boolean isPublic(String host) throws UnknownHostException {
        for (InetAddress address : InetAddress.getAllByName(host)) {
            byte[] b = address.getAddress();
            boolean shared = b.length == 4 && (b[0] & 0xff) == 100 && (b[1] & 0xc0) == 64;   // 100.64.0.0/10
            boolean uniqueLocal = b.length == 16 && (b[0] & 0xfe) == 0xfc;                     // fc00::/7
            if (address.isLoopbackAddress() || address.isAnyLocalAddress() || address.isLinkLocalAddress()
                    || address.isSiteLocalAddress() || address.isMulticastAddress() || shared || uniqueLocal) {
                return false;
            }
        }
        return true;
    }
}
