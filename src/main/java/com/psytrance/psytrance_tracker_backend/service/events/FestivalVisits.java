package com.psytrance.psytrance_tracker_backend.service.events;

import com.psytrance.psytrance_tracker_backend.service.map.MapFestivals;
import org.springframework.http.HttpStatus;
import org.springframework.jdbc.core.simple.JdbcClient;
import org.springframework.stereotype.Service;
import org.springframework.web.server.ResponseStatusException;

import java.time.Clock;
import java.time.Year;
import java.util.List;

/** "I was there": the festival editions an account has been to, by year. Others see only how many people were there. */
@Service
public class FestivalVisits {

    private static final int FIRST_YEAR = 1985;

    private final JdbcClient jdbc;
    private final MapFestivals mapFestivals;
    private final Clock clock;

    public FestivalVisits(JdbcClient jdbc, MapFestivals mapFestivals, Clock clock) {
        this.jdbc = jdbc;
        this.mapFestivals = mapFestivals;
        this.clock = clock;
    }

    public record YearCount(int year, long people) {
    }

    public record Status(List<YearCount> years, List<Integer> mine) {
    }

    public record Visit(String festivalId, String name, int year) {
    }

    /** username null: a guest, who was nowhere */
    public Status status(String festivalId, String username) {
        return new Status(
                jdbc.sql("select year, count(*) as people from festival_visits where festival_id = :festival group by year order by year desc")
                        .param("festival", festivalId).query(YearCount.class).list(),
                username == null ? List.of() : jdbc.sql("""
                                select v.year from festival_visits v join app_user u on u.id = v.user_id
                                where v.festival_id = :festival and u.username = :user order by v.year desc
                                """).param("festival", festivalId).param("user", username).query(Integer.class).list());
    }

    public Status mark(String festivalId, int year, String username) {
        if (mapFestivals.name(festivalId).isEmpty()) {
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "No festival called " + festivalId);
        }
        if (year < FIRST_YEAR || year > Year.now(clock).getValue()) {
            throw new ResponseStatusException(HttpStatus.BAD_REQUEST, "Pick a year the festival already had");
        }
        jdbc.sql("""
                        insert into festival_visits (user_id, festival_id, year)
                        select id, :festival, :year from app_user where username = :user on conflict do nothing
                        """).param("festival", festivalId).param("year", year).param("user", username).update();
        return status(festivalId, username);
    }

    public Status unmark(String festivalId, int year, String username) {
        jdbc.sql("""
                        delete from festival_visits where festival_id = :festival and year = :year
                          and user_id = (select id from app_user where username = :user)
                        """).param("festival", festivalId).param("year", year).param("user", username).update();
        return status(festivalId, username);
    }

    /** Every edition the account was at, newest first */
    public List<Visit> of(String username) {
        return jdbc.sql("""
                        select v.festival_id, v.year from festival_visits v join app_user u on u.id = v.user_id
                        where u.username = :user order by v.year desc, v.festival_id
                        """).param("user", username)
                .query((rs, row) -> new Visit(rs.getString(1), mapFestivals.name(rs.getString(1)).orElse(rs.getString(1)), rs.getInt(2)))
                .list();
    }
}
