package com.psytrance.psytrance_tracker_backend.integration;

import com.jayway.jsonpath.JsonPath;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.MediaType;
import org.springframework.jdbc.core.simple.JdbcClient;
import org.springframework.test.web.servlet.ResultActions;

import java.time.Year;

import static org.hamcrest.Matchers.contains;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.delete;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.put;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

/** What an account keeps for itself: favorite albums and album lists, and the festivals it was at */
class KeepsakesIntegrationTest extends IntegrationTest {

    private static final String PASSWORD = "secret-password-123";
    private static final String LISTS = "/api/me/album-lists";

    @Autowired
    private JdbcClient jdbc;

    private String token;
    private String album;
    private String slug;
    private String title;

    @BeforeEach
    void anAccountAndAnAlbum() throws Exception {
        token = newToken();
        slug = jdbc.sql("select artist_slug from artist_albums order by id limit 1").query(String.class).single();
        title = jdbc.sql("select title from artist_albums order by id limit 1").query(String.class).single();
        album = body(title);
    }

    @Test
    void theHeartMakesTheFavoritesOnce() throws Exception {
        mockMvc.perform(get(LISTS)).andExpect(status().isUnauthorized());
        mine().andExpect(jsonPath("$.length()").value(0));
        for (int i = 0; i < 2; i++) {
            mockMvc.perform(put(LISTS + "/albums").header("Authorization", bearer(token)).contentType(MediaType.APPLICATION_JSON).content(album))
                    .andExpect(status().isOk());
        }
        mine().andExpect(jsonPath("$.length()").value(1)).andExpect(jsonPath("$[0].favorites").value(true))
                .andExpect(jsonPath("$[0].albums.length()").value(1)).andExpect(jsonPath("$[0].albums[0].title").value(title));
        mockMvc.perform(put(LISTS + "/albums").header("Authorization", bearer(token)).contentType(MediaType.APPLICATION_JSON)
                .content(body("No Such Album " + uniqueLetters()))).andExpect(status().isNotFound());
        mockMvc.perform(delete(LISTS + "/albums").param("artist", slug).param("title", title).header("Authorization", bearer(token)))
                .andExpect(jsonPath("$[0].albums.length()").value(0));
    }

    @Test
    void listsAreNamedFilledAndOnlyTheirOwners() throws Exception {
        String made = mockMvc.perform(post(LISTS).header("Authorization", bearer(token)).contentType(MediaType.APPLICATION_JSON)
                .content("{\"name\": \"Sunrise\"}")).andExpect(status().isOk()).andReturn().getResponse().getContentAsString();
        int id = JsonPath.read(made, "$[0].id");
        mockMvc.perform(put(LISTS + "/albums").param("list", "" + id).header("Authorization", bearer(token))
                        .contentType(MediaType.APPLICATION_JSON).content(album))
                .andExpect(jsonPath("$[0].albums[0].artistSlug").value(slug));
        mockMvc.perform(put(LISTS + "/" + id).header("Authorization", bearer(token)).contentType(MediaType.APPLICATION_JSON)
                .content("{\"name\": \"Night\"}")).andExpect(jsonPath("$[0].name").value("Night"));

        String other = newToken();
        mockMvc.perform(put(LISTS + "/albums").param("list", "" + id).header("Authorization", bearer(other))
                .contentType(MediaType.APPLICATION_JSON).content(album)).andExpect(status().isNotFound());
        mockMvc.perform(delete(LISTS + "/" + id).header("Authorization", bearer(other))).andExpect(status().isNotFound());
        mockMvc.perform(delete(LISTS + "/" + id).header("Authorization", bearer(token))).andExpect(jsonPath("$.length()").value(0));
    }

    @Test
    void beingAtAFestivalIsKeptByYear() throws Exception {
        String visits = "/api/festivals/visits";
        mockMvc.perform(put(visits).param("id", "psyfi").param("year", "2019")).andExpect(status().isUnauthorized());
        mockMvc.perform(put(visits).param("id", "psyfi").param("year", "2019").header("Authorization", bearer(token)))
                .andExpect(status().isOk()).andExpect(jsonPath("$.mine", contains(2019)));
        mockMvc.perform(get(visits).param("id", "psyfi")).andExpect(jsonPath("$.mine.length()").value(0))
                .andExpect(jsonPath("$.years[?(@.year == 2019)].people").value(contains(1)));
        mockMvc.perform(get("/api/me/visits").header("Authorization", bearer(token))).andExpect(jsonPath("$[0].festivalId").value("psyfi"));
        mockMvc.perform(put(visits).param("id", "psyfi").param("year", "" + (Year.now().getValue() + 1)).header("Authorization", bearer(token)))
                .andExpect(status().isBadRequest());
        mockMvc.perform(put(visits).param("id", "no-such-festival").param("year", "2019").header("Authorization", bearer(token)))
                .andExpect(status().isNotFound());
        mockMvc.perform(delete(visits).param("id", "psyfi").param("year", "2019").header("Authorization", bearer(token)))
                .andExpect(jsonPath("$.mine.length()").value(0));
    }

    private ResultActions mine() throws Exception {
        return mockMvc.perform(get(LISTS).header("Authorization", bearer(token)));
    }

    private String body(String albumTitle) {
        return "{\"artistSlug\": \"%s\", \"artistName\": \"Some One\", \"title\": \"%s\"}".formatted(slug, albumTitle.replace("\"", "\\\""));
    }

    private String newToken() throws Exception {
        String username = uniqueUsername();
        register(username, PASSWORD);
        return login(username, PASSWORD);
    }
}
