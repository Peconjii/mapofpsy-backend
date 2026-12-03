-- New artists, checked on Discogs: Braincell (Switzerland; Nano, Iboga, BooM!) and Mandala (UK; Nano Records),
-- the Undercover Babas duo, on Morning full-on; E-Clip (Serbia; Iboga, Iono, Sounds Of Akasha) on Progressive, then Full-on.
-- Key tracks from the labels' own YouTube channels. Like V50: only on a running site, nothing already there is touched.

insert into map_artist_genres (artist_name, genre_id, main)
select 'Braincell', 'morning', not exists (select 1 from map_artist_genres x where x.artist_name = 'Braincell' and x.main)
where exists (select 1 from map_artist_genres)
  and not exists (select 1 from map_artist_genres x where x.artist_name = 'Braincell' and x.genre_id = 'morning');
insert into map_artist_genres (artist_name, genre_id, main)
select 'Mandala', 'morning', not exists (select 1 from map_artist_genres x where x.artist_name = 'Mandala' and x.main)
where exists (select 1 from map_artist_genres)
  and not exists (select 1 from map_artist_genres x where x.artist_name = 'Mandala' and x.genre_id = 'morning');
insert into map_artist_genres (artist_name, genre_id, main)
select 'E-Clip', 'prog', not exists (select 1 from map_artist_genres x where x.artist_name = 'E-Clip' and x.main)
where exists (select 1 from map_artist_genres)
  and not exists (select 1 from map_artist_genres x where x.artist_name = 'E-Clip' and x.genre_id = 'prog');
insert into map_artist_genres (artist_name, genre_id, main)
select 'E-Clip', 'fullon', not exists (select 1 from map_artist_genres x where x.artist_name = 'E-Clip' and x.main)
where exists (select 1 from map_artist_genres)
  and not exists (select 1 from map_artist_genres x where x.artist_name = 'E-Clip' and x.genre_id = 'fullon');
update map_genre_content set tracks = (tracks::jsonb || '[{"artist":"Braincell","title":"Back In The Woods","year":null,"youtube":"eGrp-Yv9Zi0","famous":false,"verified":false,"drop":null}]'::jsonb)::text
where genre_id = 'morning' and not tracks::jsonb @> '[{"youtube":"eGrp-Yv9Zi0"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist":"Braincell & Martian Arts","title":"Groovy Days","year":null,"youtube":"fRI74MzpUtk","famous":false,"verified":false,"drop":null}]'::jsonb)::text
where genre_id = 'morning' and not tracks::jsonb @> '[{"youtube":"fRI74MzpUtk"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist":"Mandala","title":"Chasing That Feeling","year":null,"youtube":"1TYoK_SovT0","famous":false,"verified":false,"drop":null}]'::jsonb)::text
where genre_id = 'morning' and not tracks::jsonb @> '[{"youtube":"1TYoK_SovT0"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist":"Mandala & Laughing Buddha","title":"Weirder and Weirder","year":null,"youtube":"fQC0_yvyptI","famous":false,"verified":false,"drop":null}]'::jsonb)::text
where genre_id = 'morning' and not tracks::jsonb @> '[{"youtube":"fQC0_yvyptI"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist":"E-Clip","title":"Chat With A Fire","year":null,"youtube":"Qex-6joqrUI","famous":false,"verified":false,"drop":null}]'::jsonb)::text
where genre_id = 'prog' and not tracks::jsonb @> '[{"youtube":"Qex-6joqrUI"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist":"E-Clip","title":"Wind Of Change","year":null,"youtube":"SIbXRFVXgYQ","famous":false,"verified":false,"drop":null}]'::jsonb)::text
where genre_id = 'prog' and not tracks::jsonb @> '[{"youtube":"SIbXRFVXgYQ"}]'::jsonb;
