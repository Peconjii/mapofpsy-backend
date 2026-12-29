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

/** Admin -> Insights: for admins only; names just for what the Privacy page says an admin can see */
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

    @Test
    void saysWhoOnlyForWhatPrivacyAllows() throws Exception {
        mockMvc.perform(post("/api/auth/register").contentType(MediaType.APPLICATION_JSON).content("""
                {"username": "%s", "email": "%s@example.com", "password": "%s"}
                """.formatted(ADMIN, ADMIN, PASSWORD)));
        String admin = login(ADMIN, PASSWORD);
        String username = uniqueUsername();
        register(username, PASSWORD);
        String token = login(username, PASSWORD);
        jdbc.sql("insert into attendances (user_id, event_id, event_name, created_at) select id, 77, 'Moon Party', now() from app_user where username = :u").param("u", username).update();
        jdbc.sql("insert into favorites (user_id, event_id, event_name) select id, '78', 'Sun Party' from app_user where username = :u").param("u", username).update();
        jdbc.sql("insert into artist_follows (user_id, artist_slug, artist_name, created_at) select id, 'astrix', 'Astrix', now() from app_user where username = :u").param("u", username).update();
        jdbc.sql("insert into label_follows (user_id, label_name, created_at) select id, 'Iboga Records', now() from app_user where username = :u").param("u", username).update();

        String[][] lists = {{"going", "Moon Party"}, {"eventFavorites", "Sun Party"}, {"artistFollows", "Astrix"}, {"labelFollows", "Iboga Records"}};
        for (String[] list : lists) {
            mockMvc.perform(get("/api/admin/insights/" + list[0])).andExpect(status().isUnauthorized());
            mockMvc.perform(get("/api/admin/insights/" + list[0]).header("Authorization", bearer(token))).andExpect(status().isForbidden());
            mockMvc.perform(get("/api/admin/insights/" + list[0]).header("Authorization", bearer(admin))).andExpect(status().isOk())
                    .andExpect(jsonPath("$[0].username").value(username)).andExpect(jsonPath("$[0].name").value(list[1]));
        }
        for (String secret : new String[]{"visits", "albumFavorites", "albumLists", "gigAreas", "crews"}) {
            mockMvc.perform(get("/api/admin/insights/" + secret).header("Authorization", bearer(admin))).andExpect(status().isNotFound());
        }

        // Buddies: only while they are visible
        mockMvc.perform(get("/api/admin/insights/buddies").header("Authorization", bearer(token))).andExpect(status().isForbidden());
        mockMvc.perform(get("/api/admin/insights/buddies").header("Authorization", bearer(admin)))
                .andExpect(jsonPath("$[?(@.username == '" + username + "')]").isEmpty());
        jdbc.sql("update app_user set buddy_visible = true, country = 'RS' where username = :u").param("u", username).update();
        mockMvc.perform(get("/api/admin/insights/buddies").header("Authorization", bearer(admin)))
                .andExpect(jsonPath("$[?(@.username == '" + username + "')].country").value("RS"));
        jdbc.sql("update app_user set buddy_visible = false where username = :u").param("u", username).update();
    }
}
