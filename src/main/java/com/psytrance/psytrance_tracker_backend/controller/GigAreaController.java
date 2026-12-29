package com.psytrance.psytrance_tracker_backend.controller;

import com.psytrance.psytrance_tracker_backend.service.account.GigAreas;
import jakarta.validation.Valid;
import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseStatus;
import org.springframework.web.bind.annotation.RestController;

/** "Only gigs near me": the town and distance for the logged-in user's new-gig emails */
@RestController
@RequestMapping("/api/me/gig-area")
public class GigAreaController {

    private final GigAreas gigAreas;

    public GigAreaController(GigAreas gigAreas) {
        this.gigAreas = gigAreas;
    }

    public record AreaRequest(@NotBlank @Size(max = 120) String place, @NotNull @Min(-90) @Max(90) Double lat,
                              @NotNull @Min(-180) @Max(180) Double lon, @NotNull @Min(10) @Max(3000) Integer radiusKm) {
    }

    /** 204 when none is set */
    @GetMapping
    public ResponseEntity<GigAreas.Area> mine(Authentication authentication) {
        return gigAreas.of(authentication.getName()).map(ResponseEntity::ok).orElse(ResponseEntity.noContent().build());
    }

    @PutMapping
    public GigAreas.Area save(@Valid @RequestBody AreaRequest area, Authentication authentication) {
        return gigAreas.save(authentication.getName(), new GigAreas.Area(area.place(), area.lat(), area.lon(), area.radiusKm()));
    }

    @DeleteMapping
    @ResponseStatus(HttpStatus.NO_CONTENT)
    public void clear(Authentication authentication) {
        gigAreas.clear(authentication.getName());
    }
}
