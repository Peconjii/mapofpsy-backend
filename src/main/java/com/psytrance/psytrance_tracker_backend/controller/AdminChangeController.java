package com.psytrance.psytrance_tracker_backend.controller;

import com.psytrance.psytrance_tracker_backend.model.AdminChange;
import com.psytrance.psytrance_tracker_backend.repository.AdminChangeRepository;
import com.psytrance.psytrance_tracker_backend.service.artists.ArtistDiscography;

import com.psytrance.psytrance_tracker_backend.config.Admins;
import com.psytrance.psytrance_tracker_backend.dto.AdminChangeDto;
import com.psytrance.psytrance_tracker_backend.service.map.MapPlacements;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

/** The admin history: every change made in the admin panel, and undoing one. Admins only. */
@RestController
@RequestMapping("/api/admin/changes")
public class AdminChangeController {

    private final MapPlacements mapPlacements;
    private final ArtistDiscography discography;
    private final AdminChangeRepository changeRepository;
    private final Admins admins;

    public AdminChangeController(MapPlacements mapPlacements, ArtistDiscography discography,
                                 AdminChangeRepository changeRepository, Admins admins) {
        this.mapPlacements = mapPlacements;
        this.discography = discography;
        this.changeRepository = changeRepository;
        this.admins = admins;
    }

    /** {@code GET /api/admin/changes}: the latest 200 changes, newest first */
    @GetMapping
    public List<AdminChangeDto> history(Authentication authentication) {
        admins.requireAdmin(authentication);
        return mapPlacements.history();
    }

    /** {@code POST /api/admin/changes/12/undo}: puts back what change 12 replaced; returns change 12, now undone */
    @PostMapping("/{id}/undo")
    public AdminChangeDto undo(@PathVariable long id, Authentication authentication) {
        String admin = admins.requireAdmin(authentication);
        AdminChange change = changeRepository.findById(id).orElse(null);
        if (change != null && AdminChange.ALBUMS_EDIT.equals(change.getKind())) {
            discography.undoAlbums(change, admin);
            return AdminChangeDto.from(change, changeRepository.findFirstByUndoOf(id).map(AdminChange::getId).orElse(null));
        }
        return mapPlacements.undo(id, admin);
    }
}
