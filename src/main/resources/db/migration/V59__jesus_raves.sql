-- New artist Jesus Raves (Serbia; Ultiva, Beatspace / Blue Magik, World of Hi-Tech, Active Meditation Music) on
-- Dark psy, then Hi-tech; two tracks from the album Sick Brain (2009). Like V54: only on a running site, nothing
-- already there is touched.

insert into map_artist_genres (artist_name, genre_id, main)
select 'Jesus Raves', 'dark', not exists (select 1 from map_artist_genres x where x.artist_name = 'Jesus Raves' and x.main)
where exists (select 1 from map_artist_genres)
  and not exists (select 1 from map_artist_genres x where x.artist_name = 'Jesus Raves' and x.genre_id = 'dark');
insert into map_artist_genres (artist_name, genre_id, main)
select 'Jesus Raves', 'hitech', not exists (select 1 from map_artist_genres x where x.artist_name = 'Jesus Raves' and x.main)
where exists (select 1 from map_artist_genres)
  and not exists (select 1 from map_artist_genres x where x.artist_name = 'Jesus Raves' and x.genre_id = 'hitech');
update map_genre_content set tracks = (tracks::jsonb || '[{"artist":"Jesus Raves","title":"Lobotomija","year":2009,"youtube":"jLN_b4-wD9A","famous":false,"verified":false,"drop":null}]'::jsonb)::text
where genre_id = 'dark' and not tracks::jsonb @> '[{"youtube":"jLN_b4-wD9A"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist":"Jesus Raves","title":"Fluo Diesel Junkie","year":2009,"youtube":"W4c_k1hTDlw","famous":false,"verified":false,"drop":null}]'::jsonb)::text
where genre_id = 'dark' and not tracks::jsonb @> '[{"youtube":"W4c_k1hTDlw"}]'::jsonb;
