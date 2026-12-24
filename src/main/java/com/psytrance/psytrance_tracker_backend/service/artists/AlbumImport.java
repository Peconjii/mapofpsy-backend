package com.psytrance.psytrance_tracker_backend.service.artists;

import com.psytrance.psytrance_tracker_backend.client.YouTubeClient;
import com.psytrance.psytrance_tracker_backend.exception.YouTubeUnavailableException;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpStatus;
import org.springframework.http.client.JdkClientHttpRequestFactory;
import org.springframework.stereotype.Service;
import org.springframework.web.client.RestClient;
import org.springframework.web.client.RestClientException;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.web.util.HtmlUtils;
import tools.jackson.databind.JsonNode;
import tools.jackson.databind.json.JsonMapper;

import static com.psytrance.psytrance_tracker_backend.util.Texts.blankToNull;

import java.net.URI;
import java.net.http.HttpClient;
import java.text.Normalizer;
import java.time.Duration;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * An album from one link, so artists don't type their track lists by hand: Deezer and Bandcamp give the tracks, label,
 * year and cover; a YouTube playlist gives a video per track. For Deezer and Bandcamp the album's YouTube playlist is
 * looked up too, and the tracks get the videos whose titles match. Nothing is saved here: the editor shows the result
 * and the artist saves it.
 */
@Service
public class AlbumImport {

    private static final Pattern DEEZER_ALBUM = Pattern.compile("^https?://(?:www\\.)?deezer\\.com/(?:[a-z]{2}/)?album/(\\d+)");
    private static final Pattern DEEZER_SHORT = Pattern.compile("^https?://(?:link\\.deezer\\.com|deezer\\.page\\.link)/\\S+");
    private static final Pattern BANDCAMP_ALBUM = Pattern.compile("^https?://[a-z0-9-]+\\.bandcamp\\.com/album/[A-Za-z0-9_-]+");
    private static final Pattern YOUTUBE_LIST = Pattern.compile("^https?://(?:www\\.|music\\.|m\\.)?youtube\\.com/\\S*[?&]list=([A-Za-z0-9_-]+)");
    private static final Pattern TRALBUM = Pattern.compile("data-tralbum=\"([^\"]+)\"");
    private static final Pattern YEAR = Pattern.compile("\\b(19[6-9]\\d|20\\d\\d)\\b");

    private final RestClient http;
    private final RestClient noRedirects;
    private final String deezerApi;
    private final JsonMapper json;
    private final YouTubeClient youtube;
    private final ArtistEditing artistEditing;

    public AlbumImport(@Value("${deezer.base-url:https://api.deezer.com}") String deezerApi, JsonMapper json,
                       YouTubeClient youtube, ArtistEditing artistEditing) {
        this.http = client(HttpClient.Redirect.NORMAL);
        this.noRedirects = client(HttpClient.Redirect.NEVER);
        this.deezerApi = deezerApi;
        this.json = json;
        this.youtube = youtube;
        this.artistEditing = artistEditing;
    }

    private static RestClient client(HttpClient.Redirect redirect) {
        HttpClient httpClient = HttpClient.newBuilder().connectTimeout(Duration.ofSeconds(5)).followRedirects(redirect).build();
        JdkClientHttpRequestFactory factory = new JdkClientHttpRequestFactory(httpClient);
        factory.setReadTimeout(Duration.ofSeconds(10));
        return RestClient.builder().requestFactory(factory).defaultHeader("User-Agent", "MapOfPsy/1.0 (+https://mapofpsy.com)").build();
    }

    /** The album behind the link, for the artist (or an admin) editing this page */
    public ArtistDiscography.Album fromLink(String slug, String link, String username) {
        return read(artistEditing.requireEditorName(slug, username), link);
    }

    /** The album behind the link, by this artist (used to find its YouTube videos); the caller checks who may edit */
    public ArtistDiscography.Album read(String artist, String link) {
        String url = link == null ? "" : link.trim();
        try {
            Matcher m;
            if (DEEZER_SHORT.matcher(url).find()) {
                url = resolveShortLink(url);
            }
            if ((m = DEEZER_ALBUM.matcher(url)).find()) {
                return withYouTube(artist, fromDeezer(m.group(1), url));
            }
            if ((m = BANDCAMP_ALBUM.matcher(url)).find()) {
                return withYouTube(artist, fromBandcamp(m.group()));
            }
            if ((m = YOUTUBE_LIST.matcher(url)).find()) {
                return fromYouTube(m.group(1), url);
            }
        } catch (RestClientException | YouTubeUnavailableException e) {
            throw new ResponseStatusException(HttpStatus.BAD_GATEWAY, "Could not read the album there right now. Try again later.");
        }
        throw new ResponseStatusException(HttpStatus.BAD_REQUEST,
                "Paste a link to one album on Deezer, Bandcamp or a YouTube / YouTube Music playlist.");
    }

    // link.deezer.com/s/… (the app's share button) answers with a redirect to the album page
    private String resolveShortLink(String url) {
        URI location = noRedirects.get().uri(url).exchange((req, res) -> res.getHeaders().getLocation());
        return location == null ? url : location.toString();
    }

    private ArtistDiscography.Album fromDeezer(String id, String link) {
        JsonNode a = json.readTree(http.get().uri(deezerApi + "/album/" + id).retrieve().body(String.class));
        if (a.has("error")) {
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "Deezer doesn't know that album.");
        }
        List<ArtistDiscography.AlbumTrack> tracks = new ArrayList<>();
        for (JsonNode t : a.path("tracks").path("data")) {
            tracks.add(new ArtistDiscography.AlbumTrack(t.path("title").asString(""), positive(t.path("duration").asInt(0)), null, null, null));
        }
        String type = switch (a.path("record_type").asString("")) {
            case "ep" -> "ep";
            case "single" -> "single";
            case "compile" -> "compilation";
            default -> "album";
        };
        return new ArtistDiscography.Album(a.path("title").asString(""), year(a.path("release_date").asString("")), type,
                blankToNull(a.path("label").asString("")), blankToNull(a.path("cover_xl").asString("")),
                "https://www.deezer.com/album/" + id, null, tracks);
    }

    private ArtistDiscography.Album fromBandcamp(String url) {
        String page = http.get().uri(url).retrieve().body(String.class);
        Matcher m = TRALBUM.matcher(page == null ? "" : page);
        if (!m.find()) {
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "Bandcamp shows no album there.");
        }
        JsonNode a = json.readTree(HtmlUtils.htmlUnescape(m.group(1)));
        List<ArtistDiscography.AlbumTrack> tracks = new ArrayList<>();
        for (JsonNode t : a.path("trackinfo")) {
            tracks.add(new ArtistDiscography.AlbumTrack(t.path("title").asString(""), positive((int) Math.round(t.path("duration").asDouble(0))), null, null, null));
        }
        long art = a.path("art_id").asLong(0);
        return new ArtistDiscography.Album(a.path("current").path("title").asString(""),
                year(a.path("current").path("release_date").asString("") + " " + a.path("album_release_date").asString("")),
                tracks.size() <= 2 ? "single" : tracks.size() <= 6 ? "ep" : "album", null,
                art > 0 ? "https://f4.bcbits.com/img/a" + art + "_10.jpg" : null, url, null, tracks);
    }

    private ArtistDiscography.Album fromYouTube(String listId, String link) {
        if (!youtube.isEnabled()) {
            // No YOUTUBE_API_KEY on this server: say so, instead of "private playlist"
            throw new ResponseStatusException(HttpStatus.SERVICE_UNAVAILABLE,
                    "Reading YouTube playlists isn't switched on right now. Paste the album's Deezer or Bandcamp link instead.");
        }
        YouTubeClient.Playlist p = youtube.playlist(listId);
        if (p == null) {
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "YouTube doesn't show that playlist (is it private?).");
        }
        List<ArtistDiscography.AlbumTrack> tracks = p.videos().stream()
                .filter(v -> !v.title().equals("Deleted video") && !v.title().equals("Private video"))
                .map(v -> new ArtistDiscography.AlbumTrack(trackTitle(v.title()), null, null, v.videoId(), null)).toList();
        // YouTube Music names album playlists "Album - <title>"
        String title = p.title().replaceFirst("^(Album|EP|Single) - ", "");
        return new ArtistDiscography.Album(title, null, tracks.size() <= 6 ? "ep" : "album", null, null,
                "https://www.youtube.com/playlist?list=" + listId, null, tracks);
    }

    // The album's YouTube playlist: each track takes the video with the same title. Leaves the album as it is when none fits.
    private ArtistDiscography.Album withYouTube(String artist, ArtistDiscography.Album album) {
        if (!youtube.isEnabled() || album.tracks().isEmpty()) {
            return album;
        }
        try {
            for (String listId : youtube.searchPlaylists(artist + " " + album.title()).stream().limit(3).toList()) {
                YouTubeClient.Playlist p = youtube.playlist(listId);
                if (p == null) {
                    continue;
                }
                List<ArtistDiscography.AlbumTrack> matched = new ArrayList<>();
                int found = 0;
                for (ArtistDiscography.AlbumTrack t : album.tracks()) {
                    String video = p.videos().stream().filter(v -> sameTitle(trackTitle(v.title()), t.title()))
                            .map(YouTubeClient.YouTubeVideo::videoId).findFirst().orElse(null);
                    if (video != null) {
                        found++;
                    }
                    matched.add(new ArtistDiscography.AlbumTrack(t.title(), t.length(), t.artists(), video, t.soundcloud()));
                }
                // Most of the album, or it is some other playlist with the same name
                if (found * 2 >= album.tracks().size()) {
                    return new ArtistDiscography.Album(album.title(), album.year(), album.type(), album.label(), album.cover(),
                            album.link(), album.genres(), matched);
                }
            }
        } catch (YouTubeUnavailableException e) {
            // Quota used up for today: the track list alone is still worth having
        }
        return album;
    }

    // "Astrix - Deep Jungle Walk" -> "Deep Jungle Walk"; uploads often put the artist first
    static String trackTitle(String videoTitle) {
        String t = videoTitle.replaceAll("(?i)\\s*[(\\[](official|full|hq|hd|audio|video|premiere)[^)\\]]*[)\\]]", "").trim();
        int dash = t.indexOf(" - ");
        return dash > 0 && dash < t.length() - 3 ? t.substring(dash + 3).trim() : t;
    }

    static boolean sameTitle(String a, String b) {
        String x = norm(a);
        String y = norm(b);
        return !x.isEmpty() && (x.equals(y) || x.startsWith(y + " ") || y.startsWith(x + " "));
    }

    private static String norm(String s) {
        return Normalizer.normalize(s, Normalizer.Form.NFD).replaceAll("\\p{M}", "").toLowerCase(Locale.ROOT)
                .replaceAll("[^a-z0-9]+", " ").trim();
    }

    private static Integer year(String text) {
        Matcher m = YEAR.matcher(text);
        return m.find() ? Integer.valueOf(m.group(1)) : null;
    }

    private static Integer positive(int seconds) {
        return seconds > 0 ? seconds : null;
    }
}
