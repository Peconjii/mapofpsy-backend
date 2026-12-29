package com.psytrance.psytrance_tracker_backend.controller;

import com.psytrance.psytrance_tracker_backend.service.account.AlbumLists;
import jakarta.validation.Valid;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import org.springframework.security.core.Authentication;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

/** The logged-in user's album lists. Every call answers with all the lists as they are now. */
@RestController
@RequestMapping("/api/me/album-lists")
public class AlbumListController {

    private final AlbumLists albumLists;

    public AlbumListController(AlbumLists albumLists) {
        this.albumLists = albumLists;
    }

    public record ListName(@NotBlank @Size(max = 60) String name) {
    }

    public record AlbumRequest(@NotBlank @Size(max = 200) String artistSlug, @NotBlank @Size(max = 200) String artistName,
                               @NotBlank @Size(max = 300) String title) {
    }

    @GetMapping
    public List<AlbumLists.AlbumList> mine(Authentication authentication) {
        return albumLists.of(authentication.getName());
    }

    @PostMapping
    public List<AlbumLists.AlbumList> create(@Valid @RequestBody ListName request, Authentication authentication) {
        return albumLists.create(authentication.getName(), request.name());
    }

    @PutMapping("/{id}")
    public List<AlbumLists.AlbumList> rename(@PathVariable long id, @Valid @RequestBody ListName request, Authentication authentication) {
        return albumLists.rename(authentication.getName(), id, request.name());
    }

    @DeleteMapping("/{id}")
    public List<AlbumLists.AlbumList> delete(@PathVariable long id, Authentication authentication) {
        return albumLists.delete(authentication.getName(), id);
    }

    /** Without {@code list}: the favorites */
    @PutMapping("/albums")
    public List<AlbumLists.AlbumList> add(@RequestParam(required = false) Long list, @Valid @RequestBody AlbumRequest album,
                                          Authentication authentication) {
        return albumLists.add(authentication.getName(), list,
                new AlbumLists.Album(album.artistSlug(), album.artistName(), album.title()));
    }

    @DeleteMapping("/albums")
    public List<AlbumLists.AlbumList> remove(@RequestParam(required = false) Long list, @RequestParam String artist,
                                             @RequestParam String title, Authentication authentication) {
        return albumLists.remove(authentication.getName(), list, artist, title);
    }
}
