package com.psytrance.psytrance_tracker_backend.controller;

import com.psytrance.psytrance_tracker_backend.service.artists.AlbumImport;
import com.psytrance.psytrance_tracker_backend.service.artists.ArtistDiscography;
import com.psytrance.psytrance_tracker_backend.service.map.MapAnswers;
import com.psytrance.psytrance_tracker_backend.service.map.MapAnswers.Kind;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;
import java.util.Map;

import static com.psytrance.psytrance_tracker_backend.util.Logins.usernameOrNull;

/** Artists' albums and festival sets: the map reads them, artists and festivals edit their own */
@RestController
public class DiscographyController {

    private final ArtistDiscography discography;
    private final AlbumImport albumImport;
    private final MapAnswers mapAnswers;

    public DiscographyController(ArtistDiscography discography, AlbumImport albumImport, MapAnswers mapAnswers) {
        this.mapAnswers = mapAnswers;
        this.discography = discography;
        this.albumImport = albumImport;
    }

    /** {@code artist slug -> country, since, albums} */
    @GetMapping("/api/map/discography")
    public ResponseEntity<byte[]> all() {
        return mapAnswers.get(Kind.DISCOGRAPHY);
    }

    /** Every set at a festival station of the map */
    @GetMapping("/api/map/sets")
    public ResponseEntity<byte[]> sets() {
        return mapAnswers.get(Kind.SETS);
    }

    @GetMapping("/api/artists/{slug}/discography")
    public ArtistDiscography.Discography of(@PathVariable String slug) {
        return discography.of(slug);
    }

    @PutMapping("/api/artists/{slug}/discography")
    public ArtistDiscography.Discography save(@PathVariable String slug, @RequestBody ArtistDiscography.Discography body,
                                              Authentication authentication) {
        return discography.save(slug, body, usernameOrNull(authentication));
    }

    /** One album read from a Deezer, Bandcamp or YouTube playlist link, for the editor to fill in; nothing is saved */
    @PostMapping("/api/artists/{slug}/albums/import")
    public ArtistDiscography.Album importAlbum(@PathVariable String slug, @RequestBody Map<String, String> body,
                                               Authentication authentication) {
        return albumImport.fromLink(slug, body.get("link"), usernameOrNull(authentication));
    }

    /** A label's releases with their tracks, for the label's owner (or an admin) */
    @GetMapping("/api/labels/releases")
    public List<ArtistDiscography.LabelRelease> releasesOn(@RequestParam String label, Authentication authentication) {
        return discography.releasesOn(label, usernameOrNull(authentication));
    }

    /** body: {artist, oldTitle (null for a new release), album} */
    @PutMapping("/api/labels/releases")
    public ArtistDiscography.LabelRelease saveRelease(@RequestParam String label, @RequestBody LabelReleaseRequest body,
                                                      Authentication authentication) {
        return discography.saveLabelRelease(label, body.artist(), body.oldTitle(), body.album(), usernameOrNull(authentication));
    }

    /** One release read from a link for the label's editor, body: {artist, link}; nothing is saved */
    @PostMapping("/api/labels/releases/import")
    public ArtistDiscography.Album importRelease(@RequestParam String label, @RequestBody Map<String, String> body,
                                                 Authentication authentication) {
        discography.requireLabelEditor(label, usernameOrNull(authentication));
        return albumImport.read(body.getOrDefault("artist", ""), body.get("link"));
    }

    public record LabelReleaseRequest(String artist, String oldTitle, ArtistDiscography.Album album) {
    }

    @GetMapping("/api/festivals/sets")
    public List<ArtistDiscography.FestivalSet> setsAt(@RequestParam String id) {
        return discography.setsAt(id);
    }

    @PutMapping("/api/festivals/sets")
    public List<ArtistDiscography.FestivalSet> saveSetsAt(@RequestParam String id, @RequestBody List<ArtistDiscography.FestivalSet> sets,
                                                          Authentication authentication) {
        return discography.saveSetsAt(id, sets, usernameOrNull(authentication));
    }
}
