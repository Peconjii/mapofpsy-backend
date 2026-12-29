package com.psytrance.psytrance_tracker_backend.service.account;

import org.springframework.http.HttpStatus;
import org.springframework.jdbc.core.simple.JdbcClient;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

import java.sql.Timestamp;
import java.time.Clock;
import java.util.List;

/** The albums an account keeps: its favorites (the heart) and lists it makes and names. Only the account sees them. */
@Service
public class AlbumLists {

    static final int MAX_LISTS = 50;
    static final int MAX_ALBUMS = 300;

    private final JdbcClient jdbc;
    private final Clock clock;

    public AlbumLists(JdbcClient jdbc, Clock clock) {
        this.jdbc = jdbc;
        this.clock = clock;
    }

    public record Album(String artistSlug, String artistName, String title) {
    }

    public record AlbumList(long id, String name, boolean favorites, List<Album> albums) {
    }

    /** The favorites first, then the lists by name; the albums in the order they were added */
    public List<AlbumList> of(String username) {
        record Row(long id, String name, boolean favorites) {
        }
        return jdbc.sql("""
                        select l.id, l.name, l.favorites from album_lists l join app_user u on u.id = l.user_id
                        where u.username = :user order by l.favorites desc, lower(l.name), l.id
                        """).param("user", username).query(Row.class).list().stream()
                .map(l -> new AlbumList(l.id(), l.name(), l.favorites(), jdbc.sql("""
                                select artist_slug, artist_name, title from album_list_items where list_id = :list order by id
                                """).param("list", l.id()).query(Album.class).list()))
                .toList();
    }

    @Transactional
    public List<AlbumList> create(String username, String name) {
        long lists = jdbc.sql("select count(*) from album_lists l join app_user u on u.id = l.user_id where u.username = :user")
                .param("user", username).query(Long.class).single();
        if (lists >= MAX_LISTS) {
            throw new ResponseStatusException(HttpStatus.CONFLICT, "You have " + MAX_LISTS + " lists already");
        }
        insert(username, name.strip(), false);
        return of(username);
    }

    @Transactional
    public List<AlbumList> rename(String username, long listId, String name) {
        requireOwn(username, listId, false);
        jdbc.sql("update album_lists set name = :name where id = :id").param("name", name.strip()).param("id", listId).update();
        return of(username);
    }

    @Transactional
    public List<AlbumList> delete(String username, long listId) {
        requireOwn(username, listId, false);
        jdbc.sql("delete from album_lists where id = :id").param("id", listId).update();
        return of(username);
    }

    /** listId null: the favorites, made with the first album. Adding twice changes nothing. */
    @Transactional
    public List<AlbumList> add(String username, Long listId, Album album) {
        long list = listId == null ? favorites(username) : requireOwn(username, listId, true);
        // Only albums the site has, so a list can't be filled with anything else
        if (jdbc.sql("select count(*) from artist_albums where artist_slug = :slug and title = :title")
                .param("slug", album.artistSlug()).param("title", album.title()).query(Long.class).single() == 0) {
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "No such album");
        }
        if (jdbc.sql("select count(*) from album_list_items where list_id = :list").param("list", list).query(Long.class).single() >= MAX_ALBUMS) {
            throw new ResponseStatusException(HttpStatus.CONFLICT, "A list holds " + MAX_ALBUMS + " albums");
        }
        jdbc.sql("""
                        insert into album_list_items (list_id, artist_slug, artist_name, title) values (:list, :slug, :artist, :title)
                        on conflict (list_id, artist_slug, title) do nothing
                        """).param("list", list).param("slug", album.artistSlug()).param("artist", album.artistName())
                .param("title", album.title()).update();
        return of(username);
    }

    @Transactional
    public List<AlbumList> remove(String username, Long listId, String artistSlug, String title) {
        long list = listId == null ? favorites(username) : requireOwn(username, listId, true);
        jdbc.sql("delete from album_list_items where list_id = :list and artist_slug = :slug and title = :title")
                .param("list", list).param("slug", artistSlug).param("title", title).update();
        return of(username);
    }

    private long favorites(String username) {
        // Two hearts at once make one list: the second insert does nothing
        insert(username, "Favorites", true);
        return jdbc.sql("select l.id from album_lists l join app_user u on u.id = l.user_id where u.username = :user and l.favorites")
                .param("user", username).query(Long.class).single();
    }

    private void insert(String username, String name, boolean favorites) {
        jdbc.sql("""
                        insert into album_lists (user_id, name, favorites, created_at)
                        select id, :name, :favorites, :now from app_user where username = :user
                        on conflict do nothing
                        """).param("name", name).param("favorites", favorites).param("user", username)
                .param("now", Timestamp.from(clock.instant())).update();
    }

    // Someone else's list is a 404 like one that isn't there; the favorites keep their name and stay
    private long requireOwn(String username, long listId, boolean favoritesToo) {
        boolean favorites = jdbc.sql("""
                        select l.favorites from album_lists l join app_user u on u.id = l.user_id
                        where l.id = :id and u.username = :user
                        """).param("id", listId).param("user", username).query(Boolean.class).optional()
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "No such list"));
        if (favorites && !favoritesToo) {
            throw new ResponseStatusException(HttpStatus.CONFLICT, "Favorites stay as they are");
        }
        return listId;
    }
}
