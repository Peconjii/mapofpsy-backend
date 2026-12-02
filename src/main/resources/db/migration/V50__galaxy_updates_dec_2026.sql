-- Galaxy changes of December 2026 that genres.json alone can't bring to a running site (the tables are filled from
-- the file only on the first start). Each step changes nothing an admin has changed since, and nothing on an
-- empty database (a new install gets all of it from genres.json).

-- 1. Bass lines checked against outside sources (Wikipedia, Last.fm, genre guides): only where the old text stays
update map_genre_content set bass = 'Rolling bass locked to the kick, heavy sidechain'
where genre_id = 'prog' and bass = 'Off-beat bass or shorter rolling bass, heavy sidechain';
update map_genre_content set bass = 'Deep pads over a slow, gently pulsing bassline'
where genre_id = 'psybient' and bass = 'Deep, slow pads instead of a bassline';

-- 2. New key tracks, each added once
update map_genre_content
set tracks = (tracks::jsonb || '[{"artist":"Varazslo","title":"Hall of Purity","year":2020,"youtube":"c6ooyxngyhk","famous":false,"verified":false,"drop":null}]'::jsonb)::text
where genre_id = 'dark' and not tracks::jsonb @> '[{"youtube":"c6ooyxngyhk"}]'::jsonb;

update map_genre_content
set tracks = (tracks::jsonb || '[{"artist":"!luuli","title":"Psydistic","year":null,"youtube":"0WexJ2srCtw","famous":false,"verified":false,"drop":null}]'::jsonb)::text
where genre_id = 'psycore' and not tracks::jsonb @> '[{"youtube":"0WexJ2srCtw"}]'::jsonb;

update map_genre_content
set tracks = (tracks::jsonb || '[{"artist":"Jumpstreet","title":"Nanodroppin","year":null,"youtube":"8z8BKKZUHG8","famous":false,"verified":false,"drop":null}]'::jsonb)::text
where genre_id = 'twilight' and not tracks::jsonb @> '[{"youtube":"8z8BKKZUHG8"}]'::jsonb;

update map_genre_content
set tracks = (tracks::jsonb || '[{"artist":"Jumpstreet & Siloka","title":"Overmotivated","year":2025,"youtube":"PzKrKYclNLE","famous":false,"verified":false,"drop":null}]'::jsonb)::text
where genre_id = 'twilight' and not tracks::jsonb @> '[{"youtube":"PzKrKYclNLE"}]'::jsonb;

-- 3. Artists on their stars, in order (an artist's first star is the one they orbit). Only on a site whose
-- placements are already filled; the new Experimental star gets all of its artists here, so it isn't half empty.
-- One statement each, so an artist's second star sees the first one and doesn't become their main one too
insert into map_artist_genres (artist_name, genre_id, main)
select 'Varazslo', 'dark', not exists (select 1 from map_artist_genres x where x.artist_name = 'Varazslo' and x.main)
where exists (select 1 from map_artist_genres)
  and not exists (select 1 from map_artist_genres x where x.artist_name = 'Varazslo' and x.genre_id = 'dark');
insert into map_artist_genres (artist_name, genre_id, main)
select 'Varazslo', 'psycore', not exists (select 1 from map_artist_genres x where x.artist_name = 'Varazslo' and x.main)
where exists (select 1 from map_artist_genres)
  and not exists (select 1 from map_artist_genres x where x.artist_name = 'Varazslo' and x.genre_id = 'psycore');
insert into map_artist_genres (artist_name, genre_id, main)
select '!luuli', 'psycore', not exists (select 1 from map_artist_genres x where x.artist_name = '!luuli' and x.main)
where exists (select 1 from map_artist_genres)
  and not exists (select 1 from map_artist_genres x where x.artist_name = '!luuli' and x.genre_id = 'psycore');
insert into map_artist_genres (artist_name, genre_id, main)
select '!luuli', 'experimental', not exists (select 1 from map_artist_genres x where x.artist_name = '!luuli' and x.main)
where exists (select 1 from map_artist_genres)
  and not exists (select 1 from map_artist_genres x where x.artist_name = '!luuli' and x.genre_id = 'experimental');
insert into map_artist_genres (artist_name, genre_id, main)
select 'Jumpstreet', 'twilight', not exists (select 1 from map_artist_genres x where x.artist_name = 'Jumpstreet' and x.main)
where exists (select 1 from map_artist_genres)
  and not exists (select 1 from map_artist_genres x where x.artist_name = 'Jumpstreet' and x.genre_id = 'twilight');
insert into map_artist_genres (artist_name, genre_id, main)
select 'Sectio Aurea', 'experimental', not exists (select 1 from map_artist_genres x where x.artist_name = 'Sectio Aurea' and x.main)
where exists (select 1 from map_artist_genres)
  and not exists (select 1 from map_artist_genres x where x.artist_name = 'Sectio Aurea' and x.genre_id = 'experimental');
insert into map_artist_genres (artist_name, genre_id, main)
select 'Audiopathik', 'experimental', not exists (select 1 from map_artist_genres x where x.artist_name = 'Audiopathik' and x.main)
where exists (select 1 from map_artist_genres)
  and not exists (select 1 from map_artist_genres x where x.artist_name = 'Audiopathik' and x.genre_id = 'experimental');
insert into map_artist_genres (artist_name, genre_id, main)
select 'Oblium', 'experimental', not exists (select 1 from map_artist_genres x where x.artist_name = 'Oblium' and x.main)
where exists (select 1 from map_artist_genres)
  and not exists (select 1 from map_artist_genres x where x.artist_name = 'Oblium' and x.genre_id = 'experimental');
insert into map_artist_genres (artist_name, genre_id, main)
select 'Sanathana', 'experimental', not exists (select 1 from map_artist_genres x where x.artist_name = 'Sanathana' and x.main)
where exists (select 1 from map_artist_genres)
  and not exists (select 1 from map_artist_genres x where x.artist_name = 'Sanathana' and x.genre_id = 'experimental');
insert into map_artist_genres (artist_name, genre_id, main)
select 'Rose Red Flechette', 'experimental', not exists (select 1 from map_artist_genres x where x.artist_name = 'Rose Red Flechette' and x.main)
where exists (select 1 from map_artist_genres)
  and not exists (select 1 from map_artist_genres x where x.artist_name = 'Rose Red Flechette' and x.genre_id = 'experimental');
insert into map_artist_genres (artist_name, genre_id, main)
select 'Plankton', 'experimental', not exists (select 1 from map_artist_genres x where x.artist_name = 'Plankton' and x.main)
where exists (select 1 from map_artist_genres)
  and not exists (select 1 from map_artist_genres x where x.artist_name = 'Plankton' and x.genre_id = 'experimental');
insert into map_artist_genres (artist_name, genre_id, main)
select 'Barba Mutante', 'experimental', not exists (select 1 from map_artist_genres x where x.artist_name = 'Barba Mutante' and x.main)
where exists (select 1 from map_artist_genres)
  and not exists (select 1 from map_artist_genres x where x.artist_name = 'Barba Mutante' and x.genre_id = 'experimental');
insert into map_artist_genres (artist_name, genre_id, main)
select 'Okage', 'experimental', not exists (select 1 from map_artist_genres x where x.artist_name = 'Okage' and x.main)
where exists (select 1 from map_artist_genres)
  and not exists (select 1 from map_artist_genres x where x.artist_name = 'Okage' and x.genre_id = 'experimental');
