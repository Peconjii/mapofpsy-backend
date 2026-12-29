package com.psytrance.psytrance_tracker_backend.integration;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.MediaType;
import org.springframework.jdbc.core.simple.JdbcClient;

import static org.assertj.core.api.Assertions.assertThat;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.put;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

/** Admin -> Insights: counts for admins only, and never who keeps what */
class InsightsIntegrationTest extends IntegrationTest {

    private static final String ADMIN = "feedback_admin"; // the admin of every integration test
    private static final String PASSWORD = "secret-password-123";

    @Autowired
    private JdbcClient jdbc;

    @Test
    void countsWhatPeopleUseWithoutSayingWho() throws Exception {
        mockMvc.perform(post("/api/auth/register").contentType(MediaType.APPLICATION_JSON).content("""
                {"username": "%s", "email": "%s@example.com", "password": "%s"}
                """.formatted(ADMIN, ADMIN, PASSWORD)));
        String admin = login(ADMIN, PASSWORD);
        String username = uniqueUsername();
        register(username, PASSWORD);
        String token = login(username, PASSWORD);
        jdbc.sql("delete from festival_visits").update();
        jdbc.sql("delete from gig_areas").update();
        for (int year : new int[]{2024, 2025}) {
            mockMvc.perform(put("/api/festivals/visits").param("id", "ozora").param("year", String.valueOf(year))
                    .header("Authorization", bearer(token))).andExpect(status().isOk());
        }
        jdbc.sql("insert into gig_areas (user_id, place, lat, lon, radius_km) select id, 'Secretville', 1, 1, 50 from app_user where username = :u")
                .param("u", username).update();
        jdbc.sql("insert into festival_owners (festival_id, user_id, created_at) select 'boom', id, now() from app_user where username = :u on conflict do nothing")
                .param("u", username).update();

        mockMvc.perform(get("/api/admin/insights")).andExpect(status().isUnauthorized());
        mockMvc.perform(get("/api/admin/insights").header("Authorization", bearer(token))).andExpect(status().isForbidden());
        String body = mockMvc.perform(get("/api/admin/insights").header("Authorization", bearer(admin))).andExpect(status().isOk())
                .andExpect(jsonPath("$.usage[?(@.key == 'visits')].people").value(1))
                .andExpect(jsonPath("$.usage[?(@.key == 'visits')].total").value(2))
                .andExpect(jsonPath("$.usage[?(@.key == 'gigAreas')].people").value(1))
                .andExpect(jsonPath("$.festivals[0].name").value("Ozora Festival")).andExpect(jsonPath("$.festivals[0].count").value(1))
                .andExpect(jsonPath("$.festivalsWithoutOwner[0].key").value("ozora"))
                .andExpect(jsonPath("$.festivalsWithoutOwner[?(@.key == 'boom')]").isEmpty())
                .andExpect(jsonPath("$.emptyPages[?(@.kind == 'FESTIVAL' && @.key == 'boom')]").isNotEmpty())
                .andReturn().getResponse().getContentAsString();
        assertThat(body).doesNotContain("Secretville");
        jdbc.sql("delete from festival_owners where festival_id = 'boom'").update();
    }
}
