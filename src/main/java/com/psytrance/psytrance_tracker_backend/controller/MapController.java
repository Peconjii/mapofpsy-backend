package com.psytrance.psytrance_tracker_backend.controller;

import com.psytrance.psytrance_tracker_backend.dto.GenreShare;
import com.psytrance.psytrance_tracker_backend.dto.MapPeriod;
import com.psytrance.psytrance_tracker_backend.service.map.MapAnswers;
import com.psytrance.psytrance_tracker_backend.service.map.MapAnswers.Kind;
import com.psytrance.psytrance_tracker_backend.service.map.MapService;
import jakarta.validation.constraints.Size;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;
import java.util.Map;

/** Data for the galaxy map (Map of Psy). */
@RestController
@RequestMapping("/api/map")
public class MapController {

    private final MapService mapService;
    private final MapAnswers mapAnswers;

    public MapController(MapService mapService, MapAnswers mapAnswers) {
        this.mapService = mapService;
        this.mapAnswers = mapAnswers;
    }

    /** Which artists orbit which genre star: {@code {"forest": ["Derango", ...], ...}}. Admins edit it in the panel. */
    @GetMapping("/placements")
    public ResponseEntity<byte[]> getPlacements() {
        return mapAnswers.get(Kind.PLACEMENTS);
    }

    /** {@code GET /api/map/main-genres}: {@code artist -> genre id}, the one star each artist orbits */
    @GetMapping("/main-genres")
    public ResponseEntity<byte[]> mainGenres() {
        return mapAnswers.get(Kind.MAIN_GENRES);
    }

    /**
     * {@code GET /api/map/artist-tracks}: {@code artist -> [{title, url}]}, the tracks the artists on the map put on
     * their own profiles. The galaxy shows them on their star, next to the key tracks; artists without any are left out.
     */
    @GetMapping("/artist-tracks")
    public ResponseEntity<byte[]> artistTracks() {
        return mapAnswers.get(Kind.ARTIST_TRACKS);
    }

    /** Each genre's texts and key tracks, as admins and editors fixed them in Admin -> Galaxy */
    @GetMapping("/content")
    public ResponseEntity<byte[]> getContent() {
        return mapAnswers.get(Kind.CONTENT);
    }

    /** The labels and festivals admins added to the map, next to the ones in the bundled map files */
    @GetMapping("/extras")
    public ResponseEntity<byte[]> getExtras() {
        return mapAnswers.get(Kind.EXTRAS);
    }

    /** Every upcoming festival with a genre (kind Festival, three days or more), however far ahead */
    @GetMapping("/festivals")
    public ResponseEntity<byte[]> getFestivals() {
        return mapAnswers.get(Kind.FESTIVALS);
    }

    /** Example: {@code GET /api/map/events?period=MONTH}. Events with their Map of Psy genres, soonest first. */
    @GetMapping("/events")
    public ResponseEntity<byte[]> getEvents(@RequestParam(defaultValue = "WEEK") MapPeriod period) {
        return mapAnswers.get(Kind.events(period));
    }

    /**
     * {@code GET /api/map/timetables?period=WEEK}: the timetables of the period's events that have set times, so the
     * map can send a ship to each genre's star when it plays. Times are on the venue clock, with its UTC offset.
     */
    @GetMapping("/timetables")
    public ResponseEntity<byte[]> getTimetables(@RequestParam(defaultValue = "WEEK") MapPeriod period) {
        return mapAnswers.get(Kind.timetables(period));
    }

    /**
     * The Map of Psy genres of a whole page of events in one request, e.g. {@code GET /api/map/genres?ids=1,2,3}
     * answers {@code {"1": [{"genreId": "forest", "share": 0.75, "source": "ARTIST"}, ...]}}. Events with
     * no known genre are left out.
     */
    @GetMapping("/genres")
    public Map<Long, List<GenreShare>> getGenres(@RequestParam @Size(max = 100) List<Long> ids) {
        return mapService.findGenres(ids);
    }
}
