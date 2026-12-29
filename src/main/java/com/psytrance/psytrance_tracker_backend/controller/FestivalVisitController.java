package com.psytrance.psytrance_tracker_backend.controller;

import com.psytrance.psytrance_tracker_backend.service.events.FestivalVisits;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

import static com.psytrance.psytrance_tracker_backend.util.Logins.usernameOrNull;

/** "I was there" on a festival's page: {@code ?id=ozora&year=2019}. Anyone sees the counts; marking needs login. */
@RestController
public class FestivalVisitController {

    private final FestivalVisits festivalVisits;

    public FestivalVisitController(FestivalVisits festivalVisits) {
        this.festivalVisits = festivalVisits;
    }

    @GetMapping("/api/festivals/visits")
    public FestivalVisits.Status status(@RequestParam String id, Authentication authentication) {
        return festivalVisits.status(id, usernameOrNull(authentication));
    }

    @PutMapping("/api/festivals/visits")
    public FestivalVisits.Status mark(@RequestParam String id, @RequestParam int year, Authentication authentication) {
        return festivalVisits.mark(id, year, authentication.getName());
    }

    @DeleteMapping("/api/festivals/visits")
    public FestivalVisits.Status unmark(@RequestParam String id, @RequestParam int year, Authentication authentication) {
        return festivalVisits.unmark(id, year, authentication.getName());
    }

    @GetMapping("/api/me/visits")
    public List<FestivalVisits.Visit> mine(Authentication authentication) {
        return festivalVisits.of(authentication.getName());
    }
}
