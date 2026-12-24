package com.psytrance.psytrance_tracker_backend.service.artists;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import com.psytrance.psytrance_tracker_backend.model.AdminChange;
import com.psytrance.psytrance_tracker_backend.repository.AdminChangeRepository;
import com.psytrance.psytrance_tracker_backend.service.map.MapFestivals;
import com.psytrance.psytrance_tracker_backend.service.map.MapGenres;
import com.psytrance.psytrance_tracker_backend.service.pages.FestivalPages;
import com.psytrance.psytrance_tracker_backend.service.pages.LabelPages;
import com.psytrance.psytrance_tracker_backend.util.ArtistNames;
import jakarta.annotation.PostConstruct;
import org.springframework.core.io.ClassPathResource;
import org.springframework.http.HttpStatus;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.simple.JdbcClient;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;
import tools.jackson.core.type.TypeReference;
import tools.jackson.databind.json.JsonMapper;

import java.io.IOException;
import java.io.InputStream;
import java.io.UncheckedIOException;
import java.sql.Timestamp;
import java.time.Clock;
import java.time.Year;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * What used to be bundled with the map and fixed only with a deploy, now in the database for the people it's about:
 * <ul>
 *   <li>an artist's country, first year and albums (map/artists.json), edited by the artist or an admin;</li>
 *   <li>festival sets (map/appearances.json), copied into the artist's "Festivals played" list (artist_festivals),
 *       so the artist edits one list; a festival's owner (or an admin) edits the sets played at their festival.</li>
 * </ul>
 * The bundled files only fill the tables the first time (data_seeds); from then on the tables are the truth.
 */
@Service
public class ArtistDiscography {

    static final int MAX_ALBUMS = 80;
    static final int MAX_TRACKS = 60;
    static final int MAX_ALBUM_GENRES = 5;
    static final List<String> TYPES = List.of("album", "ep", "single", "compilation", "live");
    private static final Pattern VIDEO_ID = Pattern.compile("[\\w-]{11}");
    static final int MAX_SETS = 200;
    private static final Pattern YEAR = Pattern.compile("\\b(19[6-9]\\d|20\\d\\d)\\b");
    /** A SoundCloud track page: soundcloud.com/artist/track (300 characters at most) */
    private static final Pattern SOUNDCLOUD_TRACK = Pattern.compile("^https://soundcloud\\.com/[\\w-]+/[\\w./-]{1,250}$");
    private static final Pattern YOUTUBE = Pattern.compile("(?:youtube\\.com/watch\\?v=|youtu\\.be/)([\\w-]{11})");

    private final JdbcClient jdbc;
    private final JdbcTemplate jdbcTemplate;
    private final JsonMapper jsonMapper;
    private final MapFestivals mapFestivals;
    private final MapGenres mapGenres;
    private final FestivalPages festivalPages;
    private final LabelPages labelPages;
    private final ArtistEditing artistEditing;
    private final AdminChangeRepository changeRepository;
    private final Clock clock;

    public ArtistDiscography(JdbcClient jdbc, JdbcTemplate jdbcTemplate, JsonMapper jsonMapper, MapFestivals mapFestivals, MapGenres mapGenres, FestivalPages festivalPages,
                             LabelPages labelPages, ArtistEditing artistEditing, AdminChangeRepository changeRepository, Clock clock) {
        this.jdbc = jdbc;
        this.jdbcTemplate = jdbcTemplate;
        this.jsonMapper = jsonMapper;
        this.mapFestivals = mapFestivals;
        this.mapGenres = mapGenres;
        this.festivalPages = festivalPages;
        this.labelPages = labelPages;
        this.artistEditing = artistEditing;
        this.changeRepository = changeRepository;
        this.clock = clock;
    }

    /**
     * One release. type: album, ep, single, compilation or live; link: where to listen (YouTube playlist or Deezer);
     * genres: map genre ids the artist gives it; tracks: only in one artist's discography (not in the list of all).
     */
    @JsonIgnoreProperties(ignoreUnknown = true)
    public record Album(String title, Integer year, String type, String label, String cover, String link,
                        List<String> genres, List<AlbumTrack> tracks) {
        public Album(String title, Integer year) {
            this(title, year, null, null, null, null, null, null);
        }
    }

    /** artists: who made the track when not (only) the album's artist, as on a compilation */
    @JsonIgnoreProperties(ignoreUnknown = true)
    public record AlbumTrack(String title, Integer length, List<String> artists, String youtube, String soundcloud) {
    }

    /** country, since: where the project is from and the year it started (null when not known) */
    public record Discography(String country, Integer since, List<Album> albums) {
    }

    /** A set an artist played at a festival station; url: the recording (YouTube) or the line-up, if any */
    public record Set(String artistSlug, String artist, String festivalId, String festival, Integer year, String url) {
    }

    /** One set as a festival's owner writes it: who played, which year, a link to the recording */
    public record FestivalSet(String artist, Integer year, String url) {
    }

    // ---- First start: copy the bundled files ----

    @JsonIgnoreProperties(ignoreUnknown = true)
    record FileArtist(String country, Integer since, List<FileAlbum> albums) {
    }

    /** An album in artists.json: youtube (a playlist) is the link when there is one, else url (Deezer) */
    @JsonIgnoreProperties(ignoreUnknown = true)
    record FileAlbum(String title, Integer year, String type, String label, String cover, String youtube, String url) {
    }

    /** An album in map/albums/<artist>.json, the track lists (album-tracks.py) */
    @JsonIgnoreProperties(ignoreUnknown = true)
    record FileTracks(String title, String label, String type, List<AlbumTrack> tracks) {
    }

    @JsonIgnoreProperties(ignoreUnknown = true)
    record FileSet(String festival, String video, String title) {
    }

    @PostConstruct
    @Transactional
    void seed() {
        if (!seeded("artists.json")) {
            Map<String, FileArtist> artists = read("map/artists.json", new TypeReference<>() { });
            artists.forEach((name, a) -> {
                String slug = ArtistNames.slug(name);
                if (slug.isEmpty() || jdbc.sql("select count(*) from artist_discography where artist_slug = ?").param(slug)
                        .query(Integer.class).single() > 0) {
                    return;
                }
                jdbc.sql("insert into artist_discography (artist_slug, country, since) values (?, ?, ?)")
                        .params(slug, a.country(), a.since()).update();
                List<FileAlbum> albums = a.albums() == null ? List.of() : a.albums();
                for (int i = 0; i < albums.size(); i++) {
                    jdbc.sql("insert into artist_albums (artist_slug, position, title, year) values (?, ?, ?, ?)")
                            .params(slug, i, albums.get(i).title(), albums.get(i).year()).update();
                }
            });
            done("artists.json");
        }
        // December 2026: the albums and EPs checked against MusicBrainz and Deezer for the artists on the map. Added
        // once, next to what is there: nothing is removed, an album already listed (any spelling of case and
        // punctuation) isn't added twice, and an empty country or first year is filled in.
        if (!seeded("artists.json albums 2026-12")) {
            Map<String, FileArtist> artists = read("map/artists.json", new TypeReference<>() { });
            Map<String, List<String>> have = new HashMap<>();
            Map<String, Integer> next = new HashMap<>();
            jdbc.sql("select artist_slug, title, position from artist_albums").query(rs -> {
                have.computeIfAbsent(rs.getString(1), k -> new ArrayList<>()).add(titleKey(rs.getString(2)));
                next.merge(rs.getString(1), rs.getInt(3) + 1, Math::max);
            });
            List<Object[]> pages = new ArrayList<>();
            List<Object[]> albums = new ArrayList<>();
            artists.forEach((name, a) -> {
                String slug = ArtistNames.slug(name);
                if (slug.isEmpty()) return;
                pages.add(new Object[] {slug, a.country(), a.since()});
                List<String> titles = have.computeIfAbsent(slug, k -> new ArrayList<>());
                for (FileAlbum album : a.albums() == null ? List.<FileAlbum>of() : a.albums()) {
                    if (titles.size() >= MAX_ALBUMS) break;
                    String key = titleKey(album.title());
                    if (key.isEmpty() || titles.contains(key)) continue;
                    albums.add(new Object[] {slug, next.merge(slug, 1, Integer::sum) - 1, album.title(), album.year()});
                    titles.add(key);
                }
            });
            batch("""
                    insert into artist_discography (artist_slug, country, since) values (?, ?, ?)
                    on conflict (artist_slug) do update set country = coalesce(artist_discography.country, excluded.country),
                      since = coalesce(artist_discography.since, excluded.since)""", pages);
            batch("insert into artist_albums (artist_slug, position, title, year) values (?, ?, ?, ?)", albums);
            done("artists.json albums 2026-12");
        }
        // The details of those albums (type, label, cover, link, tracks), once and only into empty fields, so what an
        // artist wrote stays as they wrote it. Owned pages get them too: otherwise the page shows the file's tracks
        // while the owner's editor stays empty and they can't correct them.
        if (!seeded("album details 2026-12")) {
            Map<String, FileArtist> artists = read("map/artists.json", new TypeReference<>() { });
            List<Object[]> details = new ArrayList<>();
            artists.forEach((name, a) -> {
                String slug = ArtistNames.slug(name);
                if (slug.isEmpty() || a.albums() == null) return;
                Map<String, FileTracks> tracks = new HashMap<>();
                ClassPathResource file = new ClassPathResource("map/albums/" + slug + ".json");
                if (file.exists()) {
                    Map<String, FileTracks> byAlbum = read(file.getPath(), new TypeReference<>() { });
                    byAlbum.values().forEach(t -> tracks.put(titleKey(t.title()), t));
                }
                for (FileAlbum album : a.albums()) {
                    FileTracks t = tracks.get(titleKey(album.title()));
                    String link = album.youtube() != null ? album.youtube() : album.url();
                    String fileType = album.type() != null ? album.type() : t == null ? null : t.type();
                    String type = fileType == null ? null : "compile".equalsIgnoreCase(fileType) ? "compilation" : fileType.toLowerCase(java.util.Locale.ROOT);
                    String label = album.label() != null ? album.label() : t == null ? null : t.label();
                    details.add(new Object[] {type != null && TYPES.contains(type) ? type : null, label, album.cover(), link,
                            t == null || t.tracks() == null ? null : jsonMapper.writeValueAsString(t.tracks()),
                            slug, titleKey(album.title())});
                }
            });
            batch("""
                    update artist_albums set type = coalesce(type, ?), label = coalesce(label, ?),
                      cover = coalesce(cover, ?), link = coalesce(link, ?), tracks = coalesce(tracks, ?)
                    where artist_slug = ? and lower(regexp_replace(title, '[^[:alnum:]]', '', 'g')) = ?""", details);
            done("album details 2026-12");
        }
        if (!seeded("appearances.json")) {
            Map<String, List<FileSet>> sets = read("map/appearances.json", new TypeReference<>() { });
            sets.forEach((name, list) -> {
                String slug = ArtistNames.slug(name);
                if (slug.isEmpty()) return;
                for (FileSet set : list) {
                    if (mapFestivals.name(set.festival()).isEmpty()) continue;
                    // The artist may have written this festival already: their own line stays
                    boolean has = jdbc.sql("select name from artist_festivals where artist_slug = ?").param(slug)
                            .query(String.class).list().stream().anyMatch(n -> mapFestivals.idOf(n).filter(set.festival()::equals).isPresent());
                    if (has) continue;
                    insertFileSet(slug, set);
                }
            });
            done("appearances.json");
        }
        // December 2026: festival sets added to appearances.json since (Egon's Embrace at Psypek, and the sets from the
        // festivals' own YouTube channels). A set is added when the artist doesn't have that video yet; an artist who
        // looks after their own page (artist_owners) keeps their list exactly as they made it.
        if (!seeded("appearances.json 2026-12")) {
            Map<String, List<FileSet>> sets = read("map/appearances.json", new TypeReference<>() { });
            sets.forEach((name, list) -> {
                String slug = ArtistNames.slug(name);
                if (slug.isEmpty() || jdbc.sql("select count(*) from artist_owners where artist_slug = ?").param(slug)
                        .query(Integer.class).single() > 0) {
                    return;
                }
                for (FileSet set : list) {
                    String url = set.video() == null ? null : "https://www.youtube.com/watch?v=" + set.video();
                    if (url == null || jdbc.sql("select count(*) from artist_festivals where artist_slug = ? and url = ?")
                            .params(slug, url).query(Integer.class).single() > 0) {
                        continue;
                    }
                    insertFileSet(slug, set);
                }
            });
            done("appearances.json 2026-12");
        }
    }

    // ---- Albums ----

    /** {@code artist slug -> discography}, for the map and the artist pages */
    public Map<String, Discography> all() {
        Map<String, Discography> bySlug = new LinkedHashMap<>();
        Map<String, List<Album>> albums = albumsBySlug();
        jdbc.sql("select artist_slug, country, since from artist_discography order by artist_slug")
                .query((rs, n) -> Map.entry(rs.getString(1), new Discography(rs.getString(2), (Integer) rs.getObject(3),
                        albums.getOrDefault(rs.getString(1), List.of()))))
                .list().forEach(e -> bySlug.put(e.getKey(), e.getValue()));
        albums.forEach((slug, list) -> bySlug.putIfAbsent(slug, new Discography(null, null, list)));
        return bySlug;
    }

    /** One artist's discography, with each album's tracks */
    public Discography of(String slug) {
        String key = ArtistNames.slug(slug);
        Discography d = Optional.ofNullable(all().get(key)).orElse(new Discography(null, null, List.of()));
        return new Discography(d.country(), d.since(), albumsBySlug(key).getOrDefault(key, List.of()));
    }

    /** The artist (or an admin) writes their country, first year and albums; logged in the history */
    @Transactional
    public Discography save(String slug, Discography d, String username) {
        String artistName = artistEditing.requireEditorName(slug, username);
        String key = ArtistNames.slug(slug);
        List<Album> albums = d.albums() == null ? List.of() : d.albums();
        if (albums.size() > MAX_ALBUMS) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "At most " + MAX_ALBUMS + " albums");
        }
        int now = Year.now(clock).getValue();
        for (Album a : albums) {
            if (a.title() == null || a.title().isBlank() || a.title().strip().length() > 200) {
                throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Every album needs a title (200 characters at most)");
            }
            if (a.year() != null && (a.year() < 1960 || a.year() > now + 1)) {
                throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "An album's year is between 1960 and next year");
            }
            checkDetails(a);
        }
        if (d.since() != null && (d.since() < 1960 || d.since() > now)) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "The year it started is between 1960 and now");
        }
        String country = d.country() == null || d.country().isBlank() ? null : d.country().strip();
        if (country != null && country.length() > 100) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "The country is 100 characters at most");
        }
        jdbc.sql("delete from artist_discography where artist_slug = ?").param(key).update();
        jdbc.sql("insert into artist_discography (artist_slug, country, since, updated_by, updated_at) values (?, ?, ?, ?, ?)")
                .params(key, country, d.since(), username, Timestamp.from(clock.instant())).update();
        String before = snapshot(key);
        writeAlbums(key, albums);
        logAlbums(username, artistName, key, before, null);
        return of(key);
    }

    // ---- A label's releases ----

    /** One release on a label: whose it is, whether the artist runs their page, and the album with its tracks */
    public record LabelRelease(String artist, String artistSlug, boolean owned, Album album) {
    }

    /** Every release that names this label, for the label's owner (or an admin) to fix; newest first */
    public List<LabelRelease> releasesOn(String label, String username) {
        requireLabelEditor(label, username);
        Map<String, String> names = artistNames();
        List<LabelRelease> out = new ArrayList<>();
        albumsBySlug(null, label).forEach((slug, albums) -> albums.forEach(a ->
                out.add(new LabelRelease(names.getOrDefault(slug, slug), slug, artistEditing.isOwned(slug), a))));
        out.sort((x, y) -> Integer.compare(yearOf(y.album()), yearOf(x.album())));
        return out;
    }

    /**
     * The label's owner (or an admin) adds or fixes a release on their label: an album that already names the label
     * (found by oldTitle), or a new one for an artist of the label's crew. An artist who runs their own page decides
     * about their albums, so those stay as they are. The release's label stays this label.
     */
    @Transactional
    public LabelRelease saveLabelRelease(String label, String artist, String oldTitle, Album a, String username) {
        requireLabelEditor(label, username);
        String slug = ArtistNames.slug(artist == null ? "" : artist);
        String artistName = artistNames().get(slug);
        if (artistName == null) {
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "No artist called " + artist);
        }
        if (artistEditing.isOwned(slug)) {
            throw new ResponseStatusException(HttpStatus.CONFLICT,
                    artistName + " runs their own page, so they edit their albums. Ask them, or send a correction.");
        }
        if (a == null || a.title() == null || a.title().isBlank() || a.title().strip().length() > 200) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Every album needs a title (200 characters at most)");
        }
        int now = Year.now(clock).getValue();
        if (a.year() != null && (a.year() < 1960 || a.year() > now + 1)) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "An album's year is between 1960 and next year");
        }
        Album clean = new Album(a.title().strip(), a.year(), a.type(), label, a.cover(), a.link(), a.genres(), a.tracks());
        checkDetails(clean);
        List<Album> albums = albumsBySlug(slug).getOrDefault(slug, List.of());
        String oldKey = titleKey(oldTitle);
        int at = -1;
        int same = -1;
        for (int i = 0; i < albums.size(); i++) {
            String key = titleKey(albums.get(i).title());
            if (oldTitle != null && key.equals(oldKey)) at = i;
            if (key.equals(titleKey(clean.title()))) same = i;
        }
        if (oldTitle != null) {
            if (at < 0 || albums.get(at).label() == null || !label.equalsIgnoreCase(albums.get(at).label().strip())) {
                throw new ResponseStatusException(HttpStatus.NOT_FOUND, "No release called " + oldTitle + " on " + label);
            }
        } else if (labelPages.page(label).crew().stream().noneMatch(name -> ArtistNames.slug(name).equals(slug))) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, artistName + " isn't in the crew of " + label);
        } else if (albums.size() >= MAX_ALBUMS) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "At most " + MAX_ALBUMS + " albums");
        }
        if (same >= 0 && same != at) {
            throw new ResponseStatusException(HttpStatus.CONFLICT, artistName + " already has a release called " + clean.title());
        }
        String before = snapshot(slug);
        String genres = clean.genres() == null || clean.genres().isEmpty() ? null : String.join(",", clean.genres());
        String tracks = clean.tracks() == null || clean.tracks().isEmpty() ? null : jsonMapper.writeValueAsString(clean.tracks());
        if (at >= 0) {
            jdbc.sql("""
                            update artist_albums set title = ?, year = ?, type = ?, label = ?, cover = ?, link = ?, genres = ?, tracks = ?
                            where artist_slug = ? and title = ?""")
                    .params(clean.title(), clean.year(), blank(clean.type()), label, blank(clean.cover()), blank(clean.link()),
                            genres, tracks, slug, albums.get(at).title())
                    .update();
        } else {
            Integer position = jdbc.sql("select coalesce(max(position), -1) + 1 from artist_albums where artist_slug = ?")
                    .param(slug).query(Integer.class).single();
            jdbc.sql("""
                            insert into artist_albums (artist_slug, position, title, year, type, label, cover, link, genres, tracks)
                            values (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)""")
                    .params(slug, position, clean.title(), clean.year(), blank(clean.type()), label, blank(clean.cover()),
                            blank(clean.link()), genres, tracks)
                    .update();
        }
        logAlbums(username, artistName, slug, before, null);
        Album saved = albumsBySlug(slug).getOrDefault(slug, List.of()).stream()
                .filter(x -> titleKey(x.title()).equals(titleKey(clean.title()))).findFirst().orElse(clean);
        return new LabelRelease(artistName, slug, false, saved);
    }

    /** What the history keeps of an artist's albums: the whole list with tracks, to put back on undo */
    public record AlbumsSnapshot(String slug, List<Album> albums) {
    }

    private String snapshot(String slug) {
        return jsonMapper.writeValueAsString(new AlbumsSnapshot(slug, albumsBySlug(slug).getOrDefault(slug, List.of())));
    }

    private void logAlbums(String username, String artistName, String slug, String before, Long undoOf) {
        changeRepository.save(new AdminChange(username, AdminChange.ALBUMS_EDIT, artistName, before, snapshot(slug),
                clock.instant(), undoOf));
    }

    // The artist's albums become exactly these, in this order
    private void writeAlbums(String slug, List<Album> albums) {
        jdbc.sql("delete from artist_albums where artist_slug = ?").param(slug).update();
        for (int i = 0; i < albums.size(); i++) {
            Album a = albums.get(i);
            jdbc.sql("""
                            insert into artist_albums (artist_slug, position, title, year, type, label, cover, link, genres, tracks)
                            values (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)""")
                    .params(slug, i, a.title().strip(), a.year(), blank(a.type()), blank(a.label()), blank(a.cover()),
                            blank(a.link()), a.genres() == null || a.genres().isEmpty() ? null : String.join(",", a.genres()),
                            a.tracks() == null || a.tracks().isEmpty() ? null : jsonMapper.writeValueAsString(a.tracks()))
                    .update();
        }
    }

    /**
     * Admin -> History: puts an artist's albums back as they were before this change. Refused when the albums were
     * changed again since (undo the newer change first) or the change was undone already.
     */
    @Transactional
    public void undoAlbums(AdminChange change, String adminUsername) {
        if (!AdminChange.ALBUMS_EDIT.equals(change.getKind()) || change.getBeforeValue() == null) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "This change can't be undone here");
        }
        if (changeRepository.existsByUndoOf(change.getId())) {
            throw new ResponseStatusException(HttpStatus.CONFLICT, "This change was undone already");
        }
        AlbumsSnapshot before = jsonMapper.readValue(change.getBeforeValue(), AlbumsSnapshot.class);
        if (!snapshot(before.slug()).equals(change.getAfterValue())) {
            throw new ResponseStatusException(HttpStatus.CONFLICT,
                    change.getTarget() + "'s albums were changed again since. Undo the newer change first.");
        }
        String now = change.getAfterValue();
        writeAlbums(before.slug(), before.albums() == null ? List.of() : before.albums());
        logAlbums(adminUsername, change.getTarget(), before.slug(), now, change.getId());
    }

    private static int yearOf(Album a) {
        return a.year() == null ? 0 : a.year();
    }

    /** 403 unless this user may edit the label's releases (its owner or an admin) */
    public void requireLabelEditor(String label, String username) {
        labelPages.page(label);
        if (username == null) {
            throw new ResponseStatusException(HttpStatus.UNAUTHORIZED, "Log in first");
        }
        if (!labelPages.canEdit(label, username)) {
            throw new ResponseStatusException(HttpStatus.FORBIDDEN, "Only the label and admins can edit its releases");
        }
    }

    // ---- Festival sets ----

    /** Every set at a festival station of the map, for the map, the festival and label pages */
    /** Admin -> Upkeep: an artist's releases that stay off the site until they have a track list */
    public record HiddenReleases(String slug, String name, boolean owned, int count, List<String> titles) {
    }

    /** Artists whose releases are hidden for want of tracks: owners first (they can add them), then the most hidden */
    public List<HiddenReleases> hiddenReleases() {
        return jdbc.sql("""
                        select a.artist_slug, coalesce(max(r.name), a.artist_slug),
                               exists (select 1 from artist_owners o where o.artist_slug = a.artist_slug),
                               count(*), string_agg(a.title, '\u0001' order by a.year desc nulls last, a.position)
                        from artist_albums a left join artists r on r.slug = a.artist_slug
                        where a.tracks is null or a.tracks = '[]'
                        group by a.artist_slug
                        order by 3 desc, 4 desc, 2""")
                .query((rs, n) -> new HiddenReleases(rs.getString(1), rs.getString(2), rs.getBoolean(3), rs.getInt(4),
                        Arrays.asList(rs.getString(5).split("\u0001"))))
                .list();
    }

    public List<Set> sets() {
        Map<String, String> names = artistNames();
        List<Set> sets = new ArrayList<>();
        jdbc.sql("select artist_slug, name, year, url from artist_festivals order by artist_slug, position")
                .query((rs, n) -> new Object[]{rs.getString(1), rs.getString(2), rs.getObject(3), rs.getString(4)})
                .list().forEach(row -> {
                    String slug = (String) row[0];
                    String name = (String) row[1];
                    mapFestivals.idOf(name).ifPresent(id -> sets.add(new Set(slug, names.getOrDefault(slug, slug), id,
                            mapFestivals.name(id).orElse(name), (Integer) row[2], (String) row[3])));
                });
        return sets;
    }

    public List<FestivalSet> setsAt(String festivalId) {
        return sets().stream().filter(s -> s.festivalId().equals(festivalId))
                .map(s -> new FestivalSet(s.artist(), s.year(), s.url())).toList();
    }

    /**
     * The festival's owner (or an admin) writes the sets played there: the festival's lines in every artist's
     * "Festivals played" are replaced by these. An artist's other festivals stay as they are.
     */
    @Transactional
    public List<FestivalSet> saveSetsAt(String festivalId, List<FestivalSet> sets, String username) {
        String festival = mapFestivals.name(festivalId)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "No festival called " + festivalId));
        if (username == null) {
            throw new ResponseStatusException(HttpStatus.UNAUTHORIZED, "Log in first");
        }
        if (!festivalPages.canEdit(festivalId, username)) {
            throw new ResponseStatusException(HttpStatus.FORBIDDEN, "Only the festival and admins can edit its sets");
        }
        List<FestivalSet> clean = sets == null ? List.of() : sets;
        if (clean.size() > MAX_SETS) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "At most " + MAX_SETS + " sets");
        }
        int now = Year.now(clock).getValue();
        for (FestivalSet s : clean) {
            if (s.artist() == null || ArtistNames.slug(s.artist()).isEmpty() || s.artist().strip().length() > 100) {
                throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Every set needs the artist's name");
            }
            if (s.year() != null && (s.year() < 1960 || s.year() > now)) {
                throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "A set's year is between 1960 and now");
            }
            if (s.url() != null && !s.url().isBlank() && (!s.url().strip().startsWith("https://") || s.url().strip().length() > 300)) {
                throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "A link starts with https:// (300 characters at most)");
            }
        }
        // Out: this festival's lines, whichever spelling of its name they use
        List<Object[]> rows = jdbc.sql("select id, name from artist_festivals")
                .query((rs, n) -> new Object[]{rs.getLong(1), rs.getString(2)}).list();
        for (Object[] row : rows) {
            if (mapFestivals.idOf((String) row[1]).filter(festivalId::equals).isPresent()) {
                jdbc.sql("delete from artist_festivals where id = ?").param(row[0]).update();
            }
        }
        for (FestivalSet s : clean) {
            String url = s.url() == null || s.url().isBlank() ? null : s.url().strip();
            insertSet(ArtistNames.slug(s.artist()), festival, s.year(), url);
            givePage(s.artist().strip());
        }
        changeRepository.save(new AdminChange(username, AdminChange.ARTIST_FESTIVALS, "Festival: " + festival, null,
                summary(clean.stream().map(s -> s.year() == null ? s.artist() : s.artist() + " " + s.year()).toList()),
                clock.instant()));
        return setsAt(festivalId);
    }

    // ---- Helpers ----

    // An artist who played a set here gets an artist page, if they have none yet (and the name isn't merged into another)
    private void givePage(String name) {
        String slug = ArtistNames.slug(name);
        jdbc.sql("""
                        insert into artists (slug, name)
                        select :slug, :name
                        where not exists (select 1 from artists where slug = :slug)
                          and not exists (select 1 from artist_aliases where alias_slug = :slug)
                        """)
                .param("slug", slug).param("name", name).update();
    }

    /** A set from appearances.json, when its festival is on the map */
    private void insertFileSet(String slug, FileSet set) {
        mapFestivals.name(set.festival()).ifPresent(festival -> insertSet(slug, festival, yearIn(set.title()),
                set.video() == null ? null : "https://www.youtube.com/watch?v=" + set.video()));
    }

    private void insertSet(String slug, String festival, Integer year, String url) {
        Integer next = jdbc.sql("select coalesce(max(position) + 1, 0) from artist_festivals where artist_slug = ?").param(slug)
                .query(Integer.class).single();
        jdbc.sql("insert into artist_festivals (artist_slug, position, name, year, url) values (?, ?, ?, ?, ?)")
                .params(slug, next, festival, year, url).update();
    }

    // The names the line-ups (artists) and the map (placements) write, by slug
    private Map<String, String> artistNames() {
        Map<String, String> names = new HashMap<>();
        jdbc.sql("select artist_name from map_artist_genres").query(String.class).list()
                .forEach(n -> names.putIfAbsent(ArtistNames.slug(n), n));
        jdbc.sql("select slug, name from artists").query((rs, n) -> Map.entry(rs.getString(1), rs.getString(2))).list()
                .forEach(e -> names.putIfAbsent(e.getKey(), e.getValue()));
        return names;
    }

    // An album's fields, its tracks only when asked (the list of all artists stays small). The list of all shows only
    // releases with a track list: an EP we know just by name says nothing, and its artist can add the tracks
    private Map<String, List<Album>> albumsBySlug() {
        return albumsBySlug(null);
    }

    private Map<String, List<Album>> albumsBySlug(String onlySlug) {
        return albumsBySlug(onlySlug, null);
    }

    // One artist's albums or one label's releases, with their tracks; or every album with tracks (tracks not sent)
    private Map<String, List<Album>> albumsBySlug(String onlySlug, String onlyLabel) {
        Map<String, List<Album>> albums = new LinkedHashMap<>();
        boolean withTracks = onlySlug != null || onlyLabel != null;
        String where = onlySlug != null ? " where artist_slug = :slug"
                : onlyLabel != null ? " where lower(label) = lower(:label)" : " where tracks is not null and tracks <> '[]'";
        var query = jdbc.sql("select artist_slug, title, year, type, label, cover, link, genres, "
                + (withTracks ? "tracks" : "null") + " from artist_albums" + where + " order by artist_slug, position");
        if (onlySlug != null) query = query.param("slug", onlySlug);
        if (onlyLabel != null) query = query.param("label", onlyLabel.strip());
        query.query((rs, n) -> Map.entry(rs.getString(1), new Album(rs.getString(2), (Integer) rs.getObject(3),
                        rs.getString(4), rs.getString(5), rs.getString(6), rs.getString(7),
                        rs.getString(8) == null ? null : Arrays.asList(rs.getString(8).split(",")),
                        rs.getString(9) == null ? null : jsonMapper.readValue(rs.getString(9), new TypeReference<List<AlbumTrack>>() { }))))
                .list().forEach(e -> albums.computeIfAbsent(e.getKey(), k -> new ArrayList<>()).add(e.getValue()));
        return albums;
    }

    static Integer yearIn(String text) {
        if (text == null) return null;
        Matcher m = YEAR.matcher(text);
        return m.find() ? Integer.valueOf(m.group(1)) : null;
    }

    /** The YouTube video id of a link, if it is one */
    static String youtubeId(String url) {
        if (url == null) return null;
        Matcher m = YOUTUBE.matcher(url);
        return m.find() ? m.group(1) : null;
    }

    // Type, label, links, genres and tracks of an album the artist (or an admin) saves
    private void checkDetails(Album a) {
        if (a.type() != null && !a.type().isBlank() && !TYPES.contains(a.type().strip())) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "A release is an album, EP, single, compilation or live");
        }
        if (a.label() != null && a.label().strip().length() > 200) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "The label is 200 characters at most");
        }
        for (String url : Arrays.asList(a.cover(), a.link())) {
            if (url != null && !url.isBlank() && (!url.strip().startsWith("https://") || url.strip().length() > 500)) {
                throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Links start with https:// (500 characters at most)");
            }
        }
        List<String> genres = a.genres() == null ? List.of() : a.genres();
        if (genres.size() > MAX_ALBUM_GENRES || !genres.stream().allMatch(mapGenres::isGenre)) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Up to " + MAX_ALBUM_GENRES + " genres of the map per album");
        }
        List<AlbumTrack> tracks = a.tracks() == null ? List.of() : a.tracks();
        if (tracks.size() > MAX_TRACKS) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "At most " + MAX_TRACKS + " tracks per album");
        }
        for (AlbumTrack t : tracks) {
            if (t.title() == null || t.title().isBlank() || t.title().length() > 200) {
                throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Every track needs a title (200 characters at most)");
            }
            if (t.youtube() != null && !t.youtube().isBlank() && !VIDEO_ID.matcher(t.youtube()).matches()) {
                throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "A track's YouTube is the video's 11-character id");
            }
            if (t.soundcloud() != null && !t.soundcloud().isBlank() && !SOUNDCLOUD_TRACK.matcher(t.soundcloud()).matches()) {
                throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "A track's SoundCloud is its page, https://soundcloud.com/artist/track");
            }
        }
    }

    private static String blank(String text) {
        return text == null || text.isBlank() ? null : text.strip();
    }

    /** "Gourmet Noise" and "gourmet noise!" are the same album */
    static String titleKey(String title) {
        return title == null ? "" : title.toLowerCase(java.util.Locale.ROOT).replaceAll("[^\\p{L}\\p{N}]", "");
    }

    /** Many rows in one trip to the database: one by one, the first start outlasted Render's wait for an open port */
    private void batch(String sql, List<Object[]> rows) {
        jdbcTemplate.batchUpdate(sql, rows);
    }

    private boolean seeded(String name) {
        return jdbc.sql("select count(*) from data_seeds where name = ?").param(name).query(Integer.class).single() > 0;
    }

    private void done(String name) {
        jdbc.sql("insert into data_seeds (name, done_at) values (?, ?)").params(name, Timestamp.from(clock.instant())).update();
    }

    private <T> T read(String resource, TypeReference<T> type) {
        try (InputStream in = new ClassPathResource(resource).getInputStream()) {
            return jsonMapper.readValue(in, type);
        } catch (IOException e) {
            throw new UncheckedIOException("Could not read " + resource, e);
        }
    }

    private static String summary(List<String> items) {
        String text = String.join(", ", items);
        return text.length() > 900 ? text.substring(0, 900) + "…" : text;
    }
}
