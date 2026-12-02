package com.psytrance.psytrance_tracker_backend.integration;

import com.psytrance.psytrance_tracker_backend.service.map.GalaxyContent;
import com.psytrance.psytrance_tracker_backend.service.map.MapPlacements;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.simple.JdbcClient;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

/**
 * genres.json fills the tables once; after that a restart only brings in genres that are new in the file (their
 * artists and their card), and leaves the genres admins already look after as they are.
 */
class NewGenreSeedingIntegrationTest extends IntegrationTest {

    @Autowired
    private JdbcClient jdbc;

    @Autowired
    private MapPlacements mapPlacements;

    @Autowired
    private GalaxyContent galaxyContent;

    private int count(String sql, String genre) {
        return jdbc.sql(sql).param("g", genre).query(Integer.class).single();
    }

    @Test
    void aGenreNewInTheFileGetsItsArtistsAndCardOnTheNextStart() {
        // As on a site that ran before Experimental was added to genres.json
        jdbc.sql("delete from map_artist_genres where genre_id = 'experimental'").update();
        jdbc.sql("delete from map_seeded_genres where genre_id = 'experimental'").update();
        jdbc.sql("delete from map_genre_content where genre_id = 'experimental'").update();

        mapPlacements.load();
        galaxyContent.load();

        assertTrue(count("select count(*) from map_artist_genres where genre_id = :g", "experimental") >= 5);
        assertEquals(1, count("select count(*) from map_genre_content where genre_id = :g", "experimental"));
        // An artist whose main star is elsewhere keeps it: !luuli orbits Psycore
        assertEquals(0, jdbc.sql("select count(*) from map_artist_genres where artist_name = '!luuli' and genre_id = 'experimental' and main")
                .query(Integer.class).single());
    }

    @Test
    void aGenreTheAdminsEmptiedStaysEmpty() {
        jdbc.sql("delete from map_artist_genres where genre_id = 'oldschool'").update();

        mapPlacements.load();

        assertEquals(0, count("select count(*) from map_artist_genres where genre_id = :g", "oldschool"));
    }

    @Test
    void aGenreAdminsLookAfterIsNotFilledAgain() {
        String removed = jdbc.sql("select artist_name from map_artist_genres where genre_id = 'goa' order by id limit 1")
                .query(String.class).single();
        jdbc.sql("delete from map_artist_genres where genre_id = 'goa' and artist_name = :a").param("a", removed).update();

        mapPlacements.load();

        assertFalse(jdbc.sql("select count(*) from map_artist_genres where genre_id = 'goa' and artist_name = :a")
                .param("a", removed).query(Integer.class).single() > 0);
    }
}
