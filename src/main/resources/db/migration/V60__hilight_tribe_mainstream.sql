-- Hilight Tribe (France, "natural trance" played live; Kosmik Hoboes, Iboga, Armind) off Psy-world, onto Mainstream psy
-- as their main genre, with their track Esperanza. Like V58: only on a running site.
delete from map_artist_genres where artist_name = 'Hilight Tribe' and genre_id = 'psyworld';
insert into map_artist_genres (artist_name, genre_id, main)
select 'Hilight Tribe', 'mainstream', true
where exists (select 1 from map_artist_genres)
  and not exists (select 1 from map_artist_genres x where x.artist_name = 'Hilight Tribe' and x.genre_id = 'mainstream');
update map_artist_genres set main = (genre_id = 'mainstream') where artist_name = 'Hilight Tribe';
update map_genre_content set tracks = (tracks::jsonb || '[{"artist":"Hilight Tribe","title":"Esperanza","year":null,"youtube":"36M2M3lw6D0","famous":true,"verified":false,"drop":null}]'::jsonb)::text
where genre_id = 'mainstream' and not tracks::jsonb @> '[{"youtube":"36M2M3lw6D0"}]'::jsonb;
update map_genre_content set tracks = (select coalesce(jsonb_agg(e), '[]'::jsonb) from jsonb_array_elements(tracks::jsonb) e where e->>'youtube' <> '36M2M3lw6D0')::text
where genre_id = 'psyworld';
