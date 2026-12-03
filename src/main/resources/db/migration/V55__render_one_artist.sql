-- V53 added "Render" to Twilight, but the site already had the same artist as "RENDER" (Twilight and Night full-on,
-- with its own page). Keep RENDER: drop the duplicate "Render" rows and name the key track's artist the same way.
delete from map_artist_genres
where artist_name = 'Render'
  and exists (select 1 from map_artist_genres x where x.artist_name = 'RENDER');
update map_artist_genres set artist_name = 'RENDER'
where artist_name = 'Render'
  and not exists (select 1 from map_artist_genres x where x.artist_name = 'RENDER');

update map_genre_content
set tracks = (select jsonb_agg(case when e ->> 'artist' = 'Render & Oxyflux'
                                    then jsonb_set(e, '{artist}', '"RENDER & Oxyflux"') else e end)
              from jsonb_array_elements(tracks::jsonb) e)::text
where genre_id = 'twilight' and tracks::jsonb @> '[{"artist":"Render & Oxyflux"}]'::jsonb;
