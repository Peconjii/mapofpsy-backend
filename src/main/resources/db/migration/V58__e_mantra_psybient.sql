-- E-Mantra (Romania; goa and downtempo/ambient, Discogs): off Neo-goa, on Psybient / Psychill as the main star.
-- Night Walker and Snow Began to Fall (from Echoes From The Void, Altar Records: ambient, downtempo) move along.
delete from map_artist_genres where artist_name = 'E-Mantra' and genre_id = 'neogoa';
insert into map_artist_genres (artist_name, genre_id, main)
select 'E-Mantra', 'psybient', true
where exists (select 1 from map_artist_genres)
  and not exists (select 1 from map_artist_genres x where x.artist_name = 'E-Mantra' and x.genre_id = 'psybient');
update map_artist_genres set main = (genre_id = 'psybient') where artist_name = 'E-Mantra';

update map_genre_content
set tracks = (tracks::jsonb || '[{"artist":"E-Mantra","title":"Night Walker","year":2012,"youtube":"rm5AWlDjZd4","famous":false,"verified":false,"drop":null},{"artist":"E-Mantra","title":"Snow Began to Fall","year":null,"youtube":"wnf-aFAzuWs","famous":false,"verified":false,"drop":null}]'::jsonb)::text
where genre_id = 'psybient'
  and not tracks::jsonb @> '[{"youtube":"rm5AWlDjZd4"}]'::jsonb and not tracks::jsonb @> '[{"youtube":"wnf-aFAzuWs"}]'::jsonb;
update map_genre_content
set tracks = (select coalesce(jsonb_agg(e), '[]'::jsonb) from jsonb_array_elements(tracks::jsonb) e
              where e ->> 'youtube' not in ('rm5AWlDjZd4', 'wnf-aFAzuWs'))::text
where genre_id = 'neogoa';
