package com.psytrance.psytrance_tracker_backend.integration;

import com.psytrance.psytrance_tracker_backend.service.map.MapAnswers;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.MediaType;
import org.springframework.jdbc.core.simple.JdbcClient;
import org.springframework.test.context.TestPropertySource;

import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.Callable;
import java.util.concurrent.Executors;
import java.util.concurrent.TimeUnit;

import static org.assertj.core.api.Assertions.assertThat;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.put;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.header;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

/** The galaxy's data is kept ready in memory, and a saved change is on the galaxy at once */
@TestPropertySource(properties = "app.map-answers.enabled=true")
class MapAnswersIntegrationTest extends IntegrationTest {

    private static final String CONTENT = "/api/map/content";

    @Autowired
    private MapAnswers mapAnswers;

    @Autowired
    private JdbcClient jdbc;

    private String admin;

    @BeforeEach
    void logIn() throws Exception {
        mockMvc.perform(post("/api/auth/register").contentType(MediaType.APPLICATION_JSON).content("""
                {"username": "feedback_admin", "email": "feedback_admin@example.com", "password": "secret-password-123"}
                """));
        admin = login("feedback_admin", "secret-password-123");
        mapAnswers.changed();
    }

    @Test
    void theAnswerIsKeptUntilSomethingIsSavedOnTheSite() throws Exception {
        String before = body(CONTENT);
        // Behind the site's back: the kept answer stays, so visitors don't reach the database
        jdbc.sql("update map_genre_content set description = 'changed in the table' where genre_id = 'psyworld'").update();
        assertThat(body(CONTENT)).isEqualTo(before);

        // A visitor's everyday click isn't on the galaxy
        String visitor = uniqueUsername();
        register(visitor, "password123");
        login(visitor, "password123");
        assertThat(body(CONTENT)).isEqualTo(before);

        // Saved in Admin -> Galaxy: there for the very next request
        mockMvc.perform(put("/api/admin/map/content/psyworld").header("Authorization", bearer(admin))
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"description\": \"A brand new text\", \"tracks\": []}"))
                .andExpect(status().isOk());
        assertThat(body(CONTENT)).contains("A brand new text");
    }

    @Test
    void aBrowserThatHasTheSameAnswerGetsNoBody() throws Exception {
        String etag = mockMvc.perform(get("/api/map/discography")).andExpect(status().isOk())
                .andExpect(header().string("Cache-Control", "no-cache"))
                .andReturn().getResponse().getHeader("ETag");
        String second = mockMvc.perform(get("/api/map/discography").header("If-None-Match", etag))
                .andExpect(status().isNotModified()).andReturn().getResponse().getContentAsString();
        assertThat(second).isEmpty();
    }

    @Test
    void aCrowdGetsAnswersEvenRightAfterAChange() throws Exception {
        var pool = Executors.newFixedThreadPool(24);
        try {
            List<Callable<Integer>> crowd = new ArrayList<>();
            for (int i = 0; i < 24; i++) {
                crowd.add(() -> mockMvc.perform(get("/api/map/events")).andReturn().getResponse().getStatus());
            }
            for (var answer : pool.invokeAll(crowd, 20, TimeUnit.SECONDS)) {
                assertThat(answer.get()).isEqualTo(200);
            }
        } finally {
            pool.shutdownNow();
        }
    }

    private String body(String path) throws Exception {
        return mockMvc.perform(get(path)).andExpect(status().isOk()).andReturn().getResponse().getContentAsString();
    }
}
