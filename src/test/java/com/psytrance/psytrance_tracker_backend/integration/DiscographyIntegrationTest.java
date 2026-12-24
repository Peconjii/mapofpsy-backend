package com.psytrance.psytrance_tracker_backend.integration;

import com.jayway.jsonpath.JsonPath;

import com.psytrance.psytrance_tracker_backend.client.GoabaseParty;
import com.psytrance.psytrance_tracker_backend.service.artists.ArtistService;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.MediaType;

import java.time.Instant;
import java.time.LocalDate;
import java.util.List;
import java.util.concurrent.atomic.AtomicLong;

import static org.hamcrest.Matchers.hasItem;
import static org.hamcrest.Matchers.not;
import static org.mockito.Mockito.when;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.put;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

/** Albums and festival sets live in the database: the bundled files fill it once, artists and festivals edit their own */
class DiscographyIntegrationTest extends IntegrationTest {

    private static final AtomicLong NEXT_EVENT_ID = new AtomicLong(975_000);
    private static final String ADMIN = "feedback_admin"; // the admin of every integration test
    private static final String PASSWORD = "secret-password-123";

    @Autowired
    private ArtistService artistService;

    private String adminToken;

    @BeforeEach
    void anAdmin() throws Exception {
        mockMvc.perform(post("/api/auth/register").contentType(MediaType.APPLICATION_JSON).content("""
                {"username": "%s", "email": "%s@example.com", "password": "%s"}
                """.formatted(ADMIN, ADMIN, PASSWORD)));
        adminToken = login(ADMIN, PASSWORD);
    }

    @Test
    void theBundledAlbumsAndSetsAreInTheDatabase() throws Exception {
        mockMvc.perform(get("/api/map/discography"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$['astral-projection'].country").value("Israel"))
                // a release without a track list stays off the public list, but its artist still sees it to add tracks
                .andExpect(jsonPath("$['texas-faggott'].albums[*].title").value(not(hasItem("From Israel With Love"))));
        mockMvc.perform(get("/api/artists/texas-faggott/discography"))
                .andExpect(jsonPath("$.albums[*].title").value(hasItem("From Israel With Love")));
        mockMvc.perform(get("/api/map/sets"))
                .andExpect(jsonPath("$[?(@.artistSlug == 'astral-projection')].festivalId").value(hasItem("ozora")));
        mockMvc.perform(get("/api/artists/astral-projection/discography"))
                .andExpect(jsonPath("$.since").value(1993));
    }

    @Test
    void theBundledAlbumDetailsAndTracksAreInTheDatabase() throws Exception {
        String album = "$['1200-micrograms'].albums[?(@.title == '1200 Micrograms')]";
        mockMvc.perform(get("/api/map/discography"))
                .andExpect(jsonPath(album + ".link").value(hasItem(org.hamcrest.Matchers.startsWith("https://www.youtube.com/playlist"))))
                .andExpect(jsonPath(album + ".tracks").value(hasItem(org.hamcrest.Matchers.nullValue())));
        mockMvc.perform(get("/api/artists/1200-micrograms/discography"))
                .andExpect(jsonPath("$.albums[?(@.title == '1200 Micrograms')].tracks[0].title").value(hasItem("Ayahuasca")))
                // the label and type come from the album's own file when artists.json has none
                .andExpect(jsonPath("$.albums[?(@.title == '1200 Micrograms')].label").value(hasItem("Tip Records")))
                .andExpect(jsonPath("$.albums[?(@.title == 'The Crystal Skulls EP')].type").value(hasItem("ep")));
    }

    @Test
    void anArtistSavesAnAlbumsTypeLabelLinksGenresAndTracks() throws Exception {
        long gig = NEXT_EVENT_ID.getAndIncrement();
        String unique = uniqueLetters();
        String name = "Detail Test " + unique;
        String slug = "detail-test-" + unique;
        when(goabaseClient.fetchAllParties()).thenReturn(List.of(new GoabaseParty(gig, "Detail Fest",
                LocalDate.now().plusDays(7) + "T22:00:00+02:00", null, "Festival", "Scheduled", "Serbia", "Novi Sad",
                45.2, 19.8, null, null)));
        artistService.saveLineUp(gig, List.of(name), Instant.now());

        String albums = """
                {"albums": [{"title": "Night Shift", "year": 2020, "type": "ep", "label": "Iboga Records",
                  "cover": "https://img.example.com/cover.jpg", "link": "https://example.bandcamp.com/album/night-shift",
                  "genres": ["dark", "forest"], "tracks": [{"title": "Owl", "youtube": "dQw4w9WgXcQ"}, {"title": "Moth", "soundcloud": "https://soundcloud.com/some-artist/moth"}]}]}
                """;
        mockMvc.perform(put("/api/artists/{slug}/discography", slug).header("Authorization", bearer(adminToken))
                        .contentType(MediaType.APPLICATION_JSON).content(albums))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.albums[0].label").value("Iboga Records"))
                .andExpect(jsonPath("$.albums[0].genres[1]").value("forest"))
                .andExpect(jsonPath("$.albums[0].tracks[0].youtube").value("dQw4w9WgXcQ"))
                .andExpect(jsonPath("$.albums[0].tracks[1].title").value("Moth"))
                .andExpect(jsonPath("$.albums[0].tracks[1].soundcloud").value("https://soundcloud.com/some-artist/moth"));

        for (String bad : List.of(albums.replace("\"ep\"", "\"mixtape\""), albums.replace("\"forest\"", "\"polka\""),
                albums.replace("dQw4w9WgXcQ", "not a video"), albums.replace("https://img", "javascript://img"),
                albums.replace("https://soundcloud.com/some-artist/moth", "https://evil.example.com/moth"))) {
            mockMvc.perform(put("/api/artists/{slug}/discography", slug).header("Authorization", bearer(adminToken))
                            .contentType(MediaType.APPLICATION_JSON).content(bad))
                    .andExpect(status().isBadRequest());
        }

        // An admin puts the albums back as they were before a change, once, and only while it is the newest
        mockMvc.perform(put("/api/artists/{slug}/discography", slug).header("Authorization", bearer(adminToken))
                        .contentType(MediaType.APPLICATION_JSON).content(albums.replace("Night Shift", "Day Shift")))
                .andExpect(status().isOk());
        String history = mockMvc.perform(get("/api/admin/changes").header("Authorization", bearer(adminToken)))
                .andReturn().getResponse().getContentAsString();
        List<Integer> ids = JsonPath.read(history, "$[?(@.kind == 'ALBUMS_EDIT' && @.target == '%s')].id".formatted(name));
        mockMvc.perform(post("/api/admin/changes/{id}/undo", ids.get(1)).header("Authorization", bearer(adminToken)))
                .andExpect(status().isConflict());
        mockMvc.perform(post("/api/admin/changes/{id}/undo", ids.get(0)).header("Authorization", bearer(adminToken)))
                .andExpect(status().isOk());
        mockMvc.perform(get("/api/artists/{slug}/discography", slug))
                .andExpect(jsonPath("$.albums[0].title").value("Night Shift"))
                .andExpect(jsonPath("$.albums[0].tracks[0].title").value("Owl"));
        mockMvc.perform(post("/api/admin/changes/{id}/undo", ids.get(0)).header("Authorization", bearer(adminToken)))
                .andExpect(status().isConflict());
    }

    @Test
    void anArtistsAlbumsAreWrittenByThemOrAnAdminAndAFestivalWritesItsSets() throws Exception {
        long gig = NEXT_EVENT_ID.getAndIncrement();
        String unique = uniqueLetters();
        String name = "Album Test " + unique;
        String slug = "album-test-" + unique;
        when(goabaseClient.fetchAllParties()).thenReturn(List.of(new GoabaseParty(gig, "Album Fest",
                LocalDate.now().plusDays(7) + "T22:00:00+02:00", null, "Festival", "Scheduled", "Serbia", "Novi Sad",
                45.2, 19.8, null, null)));
        artistService.saveLineUp(gig, List.of(name), Instant.now());

        String albums = """
                {"country": "Serbia", "since": 2015, "albums": [{"title": "First Light", "year": 2018}, {"title": "Deep Roots"}]}
                """;
        mockMvc.perform(put("/api/artists/{slug}/discography", slug).header("Authorization", bearer(adminToken))
                        .contentType(MediaType.APPLICATION_JSON).content(albums))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.albums[0].title").value("First Light"))
                .andExpect(jsonPath("$.albums[1].year").doesNotExist());
        mockMvc.perform(get("/api/map/discography")).andExpect(jsonPath("$['" + slug + "'].country").value("Serbia"));

        // Someone who isn't the artist, and a guest
        String user = uniqueUsername();
        register(user, PASSWORD);
        String userToken = login(user, PASSWORD);
        mockMvc.perform(put("/api/artists/{slug}/discography", slug).header("Authorization", bearer(userToken))
                        .contentType(MediaType.APPLICATION_JSON).content(albums))
                .andExpect(status().isForbidden());
        mockMvc.perform(put("/api/artists/{slug}/discography", slug).contentType(MediaType.APPLICATION_JSON).content(albums))
                .andExpect(status().isUnauthorized());

        // The festival's sets: written for the festival, they land in the artist's "Festivals played"
        String sets = "[{\"artist\": \"%s\", \"year\": 2024, \"url\": \"https://www.youtube.com/watch?v=dQw4w9WgXcQ\"}]".formatted(name);
        mockMvc.perform(put("/api/festivals/sets").param("id", "naturaiz").header("Authorization", bearer(adminToken))
                        .contentType(MediaType.APPLICATION_JSON).content(sets))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.length()").value(1))
                .andExpect(jsonPath("$[0].artist").value(name));
        mockMvc.perform(get("/api/map/sets"))
                .andExpect(jsonPath("$[?(@.artistSlug == '" + slug + "')].festivalId").value(hasItem("naturaiz")));
        mockMvc.perform(get("/api/artists/{slug}", slug))
                .andExpect(jsonPath("$.festivals[*].year").value(hasItem(2024)));
        mockMvc.perform(put("/api/festivals/sets").param("id", "naturaiz").header("Authorization", bearer(userToken))
                        .contentType(MediaType.APPLICATION_JSON).content(sets))
                .andExpect(status().isForbidden());
        mockMvc.perform(put("/api/festivals/sets").param("id", "naturaiz").header("Authorization", bearer(adminToken))
                        .contentType(MediaType.APPLICATION_JSON).content(sets.replace("https://", "javascript:")))
                .andExpect(status().isBadRequest());
    }

    @Test
    void onlyTheArtistOrAnAdminImportsAnAlbumAndOnlyFromKnownSites() throws Exception {
        String body = """
                {"link": "https://example.com/my-album"}
                """;
        mockMvc.perform(post("/api/artists/{slug}/albums/import", "astrix").contentType(MediaType.APPLICATION_JSON).content(body))
                .andExpect(status().isUnauthorized());
        String someone = uniqueUsername();
        register(someone, PASSWORD);
        mockMvc.perform(post("/api/artists/{slug}/albums/import", "astrix").header("Authorization", bearer(login(someone, PASSWORD)))
                        .contentType(MediaType.APPLICATION_JSON).content(body))
                .andExpect(status().isForbidden());
        // Any other site is refused before anything is fetched
        mockMvc.perform(post("/api/artists/{slug}/albums/import", "astrix").header("Authorization", bearer(adminToken))
                        .contentType(MediaType.APPLICATION_JSON).content(body))
                .andExpect(status().isBadRequest());
    }

    @Test
    void anArtistWithASetButNoLineUpGetsAPage() throws Exception {
        String name = "Set Only " + uniqueLetters();
        String slug = "set-only-" + name.substring("Set Only ".length()).toLowerCase();
        mockMvc.perform(get("/api/artists/{slug}", slug)).andExpect(status().isNotFound());
        mockMvc.perform(put("/api/festivals/sets").param("id", "naturaiz").header("Authorization", bearer(adminToken))
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("[{\"artist\": \"%s\", \"year\": 2025, \"url\": \"https://www.youtube.com/watch?v=dQw4w9WgXcQ\"}]".formatted(name)))
                .andExpect(status().isOk());
        mockMvc.perform(get("/api/artists/{slug}", slug))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.name").value(name));
    }
}
