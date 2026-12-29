package com.psytrance.psytrance_tracker_backend.service.site;

import com.psytrance.psytrance_tracker_backend.service.map.MapFestivals;
import com.psytrance.psytrance_tracker_backend.service.map.MapLabels;
import org.springframework.http.HttpStatus;
import org.springframework.jdbc.core.simple.JdbcClient;
import org.springframework.stereotype.Service;
import org.springframework.web.server.ResponseStatusException;

import java.sql.Date;
import java.sql.Timestamp;
import java.time.Clock;
import java.time.Duration;
import java.time.Instant;
import java.time.LocalDate;
import java.util.Comparator;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * Admin -> Insights: what people use on the site, and which pages have someone behind them. Names only for
 * what the Privacy page says an admin can see ({@link #who}). Albums, "I was there", crews and "Gigs near you" are
 * promised to be private there, so those are counts only: never add them to {@link #WHO}.
 */
@Service
public class SiteInsights {

    private static final int TOP = 10;
    private static final int NEWEST = 1000;

    // What an admin can see by name; every query gives username, key, name, at (null where the site keeps no date)
    private static final Map<String, String> WHO = Map.of(
            "going", "select u.username, cast(a.event_id as varchar) as key, a.event_name as name, a.created_at as at from attendances a join app_user u on u.id = a.user_id order by a.id desc",
            "eventFavorites", "select u.username, f.event_id as key, f.event_name as name, cast(null as timestamp with time zone) as at from favorites f join app_user u on u.id = f.user_id order by f.id desc",
            "artistFollows", "select u.username, f.artist_slug as key, f.artist_name as name, f.created_at as at from artist_follows f join app_user u on u.id = f.user_id order by f.id desc",
            "labelFollows", "select u.username, f.label_name as key, f.label_name as name, f.created_at as at from label_follows f join app_user u on u.id = f.user_id order by f.id desc");

    private final JdbcClient jdbc;
    private final MapLabels mapLabels;
    private final MapFestivals mapFestivals;
    private final Clock clock;

    public SiteInsights(JdbcClient jdbc, MapLabels mapLabels, MapFestivals mapFestivals, Clock clock) {
        this.jdbc = jdbc;
        this.mapLabels = mapLabels;
        this.mapFestivals = mapFestivals;
        this.clock = clock;
    }

    /** people: accounts that use it; total: how many things; lastMonth: new in 30 days, null where the site keeps no date */
    public record Usage(String key, long people, long total, Long lastMonth) {
    }

    /** key: an artist's slug (albums and artists) or a festival's id */
    public record Top(String key, String name, long count) {
    }

    /** key: an event's id, an artist's slug or a label's name */
    public record Kept(String username, String key, String name, Instant at) {
    }

    /** Someone who turned Festival Buddies on, with what they wrote for the others */
    public record Buddy(String username, String country, String note, String instagram) {
    }

    /** empty: owned, but the owner wrote nothing yet */
    public record Pages(String kind, long total, long owned, long empty) {
    }

    public record EmptyPage(String kind, String key, String name, String owner) {
    }

    public record Unowned(String key, String name, long followers, long gigs) {
    }

    public record Insights(long accounts, List<Usage> usage, List<Top> albums, List<Top> festivals,
                           List<Pages> pages, List<EmptyPage> emptyPages, List<Unowned> artistsWithoutOwner,
                           List<Top> festivalsWithoutOwner) {
    }

    public Insights insights() {
        List<EmptyPage> empty = emptyPages();
        return new Insights(count("select count(*) from app_user"), usage(),
                jdbc.sql("""
                                select i.artist_slug, max(i.artist_name) || ' – ' || i.title, count(distinct l.user_id) as people
                                from album_list_items i join album_lists l on l.id = i.list_id
                                group by i.artist_slug, i.title order by people desc, 2 limit :top
                                """).param("top", TOP).query(this::top).list(),
                visits().stream().limit(TOP).toList(),
                List.of(pages("ARTIST", count("select count(*) from artists"), "artist_owners", empty),
                        pages("ORGANIZER", count("select count(*) from organizers"), "organizer_owners", empty),
                        pages("LABEL", mapLabels.names().size(), "label_owners", empty),
                        pages("FESTIVAL", mapFestivals.all().size(), "festival_owners", empty)),
                empty, artistsWithoutOwner(), festivalsWithoutOwner());
    }

    /** Who keeps what, the newest first: going, eventFavorites, artistFollows or labelFollows; anything else is not found */
    public List<Kept> who(String what) {
        String sql = WHO.get(what);
        if (sql == null) {
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "There is no such list");
        }
        return jdbc.sql(sql + " limit " + NEWEST).query((rs, row) -> new Kept(rs.getString("username"), rs.getString("key"),
                rs.getString("name"), rs.getTimestamp("at") == null ? null : rs.getTimestamp("at").toInstant())).list();
    }

    /** Only the people visible now: turning Festival Buddies off hides them here too */
    public List<Buddy> buddies() {
        return jdbc.sql("select username, country, buddy_note as note, instagram from app_user where buddy_visible order by username")
                .query(Buddy.class).list();
    }

    private List<Usage> usage() {
        return List.of(
                usage("going", "attendances", "true", "created_at"),
                usage("eventFavorites", "favorites", "true", null),
                usage("artistFollows", "artist_follows", "true", "created_at"),
                usage("labelFollows", "label_follows", "true", "created_at"),
                new Usage("albumFavorites", count("select count(distinct l.user_id) from album_lists l join album_list_items i on i.list_id = l.id where l.favorites"),
                        count("select count(*) from album_lists l join album_list_items i on i.list_id = l.id where l.favorites"), null),
                usage("albumLists", "album_lists", "not favorites", "created_at"),
                usage("visits", "festival_visits", "true", null),
                usage("gigAreas", "gig_areas", "true", null),
                // Crews are deleted a week after their event, so this is what there is now
                new Usage("crews", count("select count(distinct user_id) from crew_member"), count("select count(*) from crew"), since("crew", "true", "created_at")),
                new Usage("buddies", count("select count(*) from app_user where buddy_visible"), count("select count(*) from app_user where buddy_visible"), null),
                usage("reviews", "reviews", "true", "created_at"),
                usage("phones", "push_device", "true", "created_at"));
    }

    // Table and column names are this class's own, never from a request
    private Usage usage(String key, String table, String where, String dateColumn) {
        return new Usage(key, count("select count(distinct user_id) from " + table + " where " + where),
                count("select count(*) from " + table + " where " + where),
                dateColumn == null ? null : since(table, where, dateColumn));
    }

    private Long since(String table, String where, String dateColumn) {
        return jdbc.sql("select count(*) from " + table + " where " + where + " and " + dateColumn + " > :since")
                .param("since", Timestamp.from(clock.instant().minus(Duration.ofDays(30)))).query(Long.class).single();
    }

    // Festivals by how many people said "I was there" (once per person, whatever the years)
    private List<Top> visits() {
        return jdbc.sql("""
                        select festival_id, festival_id, count(distinct user_id) as people from festival_visits
                        group by festival_id order by people desc, 1
                        """).query(this::top).list().stream()
                .map(t -> new Top(t.key(), mapFestivals.name(t.key()).orElse(t.key()), t.count())).toList();
    }

    private Pages pages(String kind, long total, String owners, List<EmptyPage> empty) {
        return new Pages(kind, total, count("select count(*) from " + owners), empty.stream().filter(p -> p.kind().equals(kind)).count());
    }

    private List<EmptyPage> emptyPages() {
        return jdbc.sql("""
                        select 'ARTIST' as kind, a.slug as key, a.name as name, u.username as owner
                        from artist_owners o join artists a on a.slug = o.artist_slug join app_user u on u.id = o.user_id
                        left join artist_profiles p on p.slug = a.slug
                        where coalesce(p.photo_url, p.bio, p.soundcloud_url, p.bandcamp_url, p.instagram_url, p.website_url, p.booking_email) is null
                          and not exists (select 1 from artist_tracks t where t.artist_slug = a.slug)
                        union all
                        select 'ORGANIZER', g.slug, g.name, u.username
                        from organizer_owners o join organizers g on g.slug = o.organizer_slug join app_user u on u.id = o.user_id
                        where coalesce(g.photo_url, g.bio, g.instagram_url, g.website_url) is null
                        union all
                        select 'LABEL', o.label_name, o.label_name, u.username from label_owners o join app_user u on u.id = o.user_id
                        where not exists (select 1 from label_profiles p where p.label_name = o.label_name)
                        union all
                        select 'FESTIVAL', o.festival_id, o.festival_id, u.username from festival_owners o join app_user u on u.id = o.user_id
                        -- a gallery link alone is ours, not the owner's
                        where not exists (select 1 from festival_profiles p where p.festival_id = o.festival_id
                              and coalesce(p.description, p.website_url, p.ticket_url, p.instagram_url, p.organizer_slug, p.logo_url) is not null)
                        order by 1, 3
                        """)
                .query(EmptyPage.class).list().stream()
                .map(p -> "FESTIVAL".equals(p.kind())
                        ? new EmptyPage(p.kind(), p.key(), mapFestivals.name(p.key()).orElse(p.key()), p.owner()) : p).toList();
    }

    // Who to write to first: the most followed, then the ones with the most gigs coming up. Without a follower only
    // artists of the map count: the line-ups also hold names that are no artist ("More T.B.A").
    private List<Unowned> artistsWithoutOwner() {
        return jdbc.sql("""
                        select a.slug as key, a.name, coalesce(f.followers, 0) as followers, coalesce(g.gigs, 0) as gigs
                        from artists a
                        left join (select artist_slug, count(*) as followers from artist_follows group by artist_slug) f on f.artist_slug = a.slug
                        left join (select e.artist_id, count(distinct e.event_id) as gigs from artist_events e
                                   join event_summaries s on s.event_id = e.event_id where s.date_start >= :today group by e.artist_id) g on g.artist_id = a.id
                        where not exists (select 1 from artist_owners o where o.artist_slug = a.slug)
                          and (f.followers is not null or (g.gigs is not null
                              and exists (select 1 from map_artist_genres m where lower(m.artist_name) = lower(a.name))))
                        order by followers desc, gigs desc, a.name limit 20
                        """).param("today", Date.valueOf(LocalDate.now(clock))).query(Unowned.class).list();
    }

    private List<Top> festivalsWithoutOwner() {
        Set<String> owned = Set.copyOf(jdbc.sql("select festival_id from festival_owners").query(String.class).list());
        Map<String, Long> people = new HashMap<>();
        visits().forEach(t -> people.put(t.key(), t.count()));
        return mapFestivals.all().entrySet().stream().filter(f -> !owned.contains(f.getKey()))
                .map(f -> new Top(f.getKey(), f.getValue(), people.getOrDefault(f.getKey(), 0L)))
                .sorted(Comparator.comparing((Top t) -> -t.count()).thenComparing(Top::name)).toList();
    }

    private Top top(java.sql.ResultSet rs, int row) throws java.sql.SQLException {
        return new Top(rs.getString(1), rs.getString(2), rs.getLong(3));
    }

    private long count(String sql) {
        return jdbc.sql(sql).query(Long.class).single();
    }
}
