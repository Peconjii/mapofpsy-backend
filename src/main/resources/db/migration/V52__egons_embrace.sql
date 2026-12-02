-- Egon's Embrace (Serbia; Parvati and Sangoma releases): Forest, then Dark psy, with a key track on Forest.
-- Like V50: only on a running site, and nothing an admin changed since is touched.
insert into map_artist_genres (artist_name, genre_id, main)
select 'Egon''s Embrace', 'forest', not exists (select 1 from map_artist_genres x where x.artist_name = 'Egon''s Embrace' and x.main)
where exists (select 1 from map_artist_genres)
  and not exists (select 1 from map_artist_genres x where x.artist_name = 'Egon''s Embrace' and x.genre_id = 'forest');
insert into map_artist_genres (artist_name, genre_id, main)
select 'Egon''s Embrace', 'dark', not exists (select 1 from map_artist_genres x where x.artist_name = 'Egon''s Embrace' and x.main)
where exists (select 1 from map_artist_genres)
  and not exists (select 1 from map_artist_genres x where x.artist_name = 'Egon''s Embrace' and x.genre_id = 'dark');

update map_genre_content
set tracks = (tracks::jsonb || '[{"artist":"Egon''s Embrace & Third Eye of Monkey","title":"A Memory of a Memory (The Hidden Council Remix)","year":null,"youtube":"uMDoB9X4-CI","famous":false,"verified":false,"drop":null}]'::jsonb)::text
where genre_id = 'forest' and not tracks::jsonb @> '[{"youtube":"uMDoB9X4-CI"}]'::jsonb;
update map_genre_content
set tracks = (tracks::jsonb || '[{"artist":"Egon''s Embrace","title":"Alein a Ny","year":2023,"youtube":"SPKhvQm7pIE","famous":false,"verified":false,"drop":null}]'::jsonb)::text
where genre_id = 'forest' and not tracks::jsonb @> '[{"youtube":"SPKhvQm7pIE"}]'::jsonb;
update map_genre_content
set tracks = (tracks::jsonb || '[{"artist":"Sequoya & Egon''s Embrace","title":"Every Word, Every Silence","year":null,"youtube":"RBDx-UYD6Sw","famous":false,"verified":false,"drop":null}]'::jsonb)::text
where genre_id = 'forest' and not tracks::jsonb @> '[{"youtube":"RBDx-UYD6Sw"}]'::jsonb;
