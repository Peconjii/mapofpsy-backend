package com.psytrance.psytrance_tracker_backend.service.account;

import com.psytrance.psytrance_tracker_backend.dto.EventDto;
import org.springframework.jdbc.core.simple.JdbcClient;
import org.springframework.stereotype.Service;

import java.util.Map;
import java.util.Optional;
import java.util.stream.Collectors;

/** Where an account wants its new-gig emails from: within some km of a town. No area: gigs anywhere, as before. */
@Service
public class GigAreas {

    private final JdbcClient jdbc;

    public GigAreas(JdbcClient jdbc) {
        this.jdbc = jdbc;
    }

    public record Area(String place, double lat, double lon, int radiusKm) {

        /** An event without a known place counts as near: better one email too many than a missed gig */
        public boolean covers(EventDto event) {
            return !event.hasCoordinates() || km(lat, lon, event.lat(), event.lon()) <= radiusKm;
        }
    }

    private record Row(long userId, String place, double lat, double lon, int radiusKm) {
    }

    public Optional<Area> of(String username) {
        return jdbc.sql("""
                        select g.place, g.lat, g.lon, g.radius_km from gig_areas g join app_user u on u.id = g.user_id
                        where u.username = :user
                        """).param("user", username).query(Area.class).optional();
    }

    /** Every account's area, by user id, for the hourly job */
    public Map<Long, Area> all() {
        return jdbc.sql("select user_id, place, lat, lon, radius_km from gig_areas").query(Row.class).list().stream()
                .collect(Collectors.toMap(Row::userId, r -> new Area(r.place(), r.lat(), r.lon(), r.radiusKm())));
    }

    /** The town is kept to about a kilometre: enough for the distance, and not somebody's street */
    public Area save(String username, Area area) {
        jdbc.sql("""
                        insert into gig_areas (user_id, place, lat, lon, radius_km)
                        select id, :place, :lat, :lon, :radius from app_user where username = :user
                        on conflict (user_id) do update set place = excluded.place, lat = excluded.lat, lon = excluded.lon,
                          radius_km = excluded.radius_km
                        """).param("place", area.place().strip()).param("lat", rounded(area.lat())).param("lon", rounded(area.lon()))
                .param("radius", area.radiusKm()).param("user", username).update();
        return of(username).orElseThrow();
    }

    public void clear(String username) {
        jdbc.sql("delete from gig_areas where user_id = (select id from app_user where username = :user)").param("user", username).update();
    }

    private static double rounded(double degrees) {
        return Math.round(degrees * 100) / 100.0;
    }

    // Great-circle distance
    static double km(double lat1, double lon1, double lat2, double lon2) {
        double dLat = Math.toRadians(lat2 - lat1);
        double dLon = Math.toRadians(lon2 - lon1);
        double h = Math.pow(Math.sin(dLat / 2), 2)
                + Math.cos(Math.toRadians(lat1)) * Math.cos(Math.toRadians(lat2)) * Math.pow(Math.sin(dLon / 2), 2);
        return 6371 * 2 * Math.asin(Math.sqrt(h));
    }
}
