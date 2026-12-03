-- Twilight clean-up (December 2026), checked against Discogs styles and labels:
-- artists that were on Twilight move to the star their releases point to, with their key tracks.
-- Like V50: only on a running site, and only while the artist is still on Twilight as the site first had them,
-- so an admin's own placement is never touched.

-- Hux Flux: Swedish psy/goa group (1998), Psy-Trance on 14 of 15 releases, Goa Trance on the early ones
insert into map_artist_genres (artist_name, genre_id, main)
select 'Hux Flux', v.g, false from (values ('psy'), ('goa')) v(g)
where exists (select 1 from map_artist_genres x where x.artist_name = 'Hux Flux' and x.genre_id = 'twilight' and x.main)
  and not exists (select 1 from map_artist_genres x where x.artist_name = 'Hux Flux' and x.genre_id = v.g);
update map_artist_genres set main = true where artist_name = 'Hux Flux' and genre_id = 'psy' and exists (select 1 from map_artist_genres x where x.artist_name = 'Hux Flux' and x.genre_id = 'twilight' and x.main);
delete from map_artist_genres where artist_name = 'Hux Flux' and genre_id = 'twilight' and main;

-- Ocelot: dark psy (Dropout Productions, Zaikadelic)
insert into map_artist_genres (artist_name, genre_id, main)
select 'Ocelot', v.g, false from (values ('dark')) v(g)
where exists (select 1 from map_artist_genres x where x.artist_name = 'Ocelot' and x.genre_id = 'twilight' and x.main)
  and not exists (select 1 from map_artist_genres x where x.artist_name = 'Ocelot' and x.genre_id = v.g);
update map_artist_genres set main = true where artist_name = 'Ocelot' and genre_id = 'dark' and exists (select 1 from map_artist_genres x where x.artist_name = 'Ocelot' and x.genre_id = 'twilight' and x.main);
delete from map_artist_genres where artist_name = 'Ocelot' and genre_id = 'twilight' and main;

-- Ajna: French melodic goa (Ovnimoon Records)
insert into map_artist_genres (artist_name, genre_id, main)
select 'Ajna', v.g, false from (values ('neogoa')) v(g)
where exists (select 1 from map_artist_genres x where x.artist_name = 'Ajna' and x.genre_id = 'twilight' and x.main)
  and not exists (select 1 from map_artist_genres x where x.artist_name = 'Ajna' and x.genre_id = v.g);
update map_artist_genres set main = true where artist_name = 'Ajna' and genre_id = 'neogoa' and exists (select 1 from map_artist_genres x where x.artist_name = 'Ajna' and x.genre_id = 'twilight' and x.main);
delete from map_artist_genres where artist_name = 'Ajna' and genre_id = 'twilight' and main;

-- Digicult: Belgian melodic full-on and progressive (Dacru Records)
insert into map_artist_genres (artist_name, genre_id, main)
select 'Digicult', v.g, false from (values ('morning'), ('prog')) v(g)
where exists (select 1 from map_artist_genres x where x.artist_name = 'Digicult' and x.genre_id = 'twilight' and x.main)
  and not exists (select 1 from map_artist_genres x where x.artist_name = 'Digicult' and x.genre_id = v.g);
update map_artist_genres set main = true where artist_name = 'Digicult' and genre_id = 'morning' and exists (select 1 from map_artist_genres x where x.artist_name = 'Digicult' and x.genre_id = 'twilight' and x.main);
delete from map_artist_genres where artist_name = 'Digicult' and genre_id = 'twilight' and main;


-- Key tracks onto their new stars (if not there yet); Ocelot's RTT leaves the map

update map_genre_content set tracks = (tracks::jsonb || '[{"artist":"Hux Flux","title":"Idiot","year":1999,"youtube":"-o-gCOSrJnI","famous":true,"verified":false,"drop":null}]'::jsonb)::text
where genre_id = 'psy' and not tracks::jsonb @> '[{"youtube":"-o-gCOSrJnI"}]'::jsonb;

update map_genre_content set tracks = (tracks::jsonb || '[{"artist":"Hux Flux","title":"Monkey Business","year":null,"youtube":"KYRGHBd__CI","famous":false,"verified":false,"drop":null}]'::jsonb)::text
where genre_id = 'psy' and not tracks::jsonb @> '[{"youtube":"KYRGHBd__CI"}]'::jsonb;

update map_genre_content set tracks = (tracks::jsonb || '[{"artist":"Ocelot","title":"Damn","year":null,"youtube":"pkDl5tIogYs","famous":false,"verified":false,"drop":null}]'::jsonb)::text
where genre_id = 'dark' and not tracks::jsonb @> '[{"youtube":"pkDl5tIogYs"}]'::jsonb;

update map_genre_content set tracks = (tracks::jsonb || '[{"artist":"Ajna","title":"Search For The Divine","year":null,"youtube":"oG68KAha0Ec","famous":false,"verified":false,"drop":null}]'::jsonb)::text
where genre_id = 'neogoa' and not tracks::jsonb @> '[{"youtube":"oG68KAha0Ec"}]'::jsonb;

update map_genre_content set tracks = (tracks::jsonb || '[{"artist":"Digicult & Hux Flux","title":"The Moksha Medicine","year":null,"youtube":"CQ8WNrkSTWE","famous":false,"verified":false,"drop":null}]'::jsonb)::text
where genre_id = 'morning' and not tracks::jsonb @> '[{"youtube":"CQ8WNrkSTWE"}]'::jsonb;

update map_genre_content
set tracks = (select coalesce(jsonb_agg(e), '[]'::jsonb) from jsonb_array_elements(tracks::jsonb) e
              where e ->> 'youtube' not in ('-o-gCOSrJnI', 'KYRGHBd__CI', 'pkDl5tIogYs', 'oG68KAha0Ec', 'CQ8WNrkSTWE', 'AhE56Ub6BWk'))::text
where genre_id = 'twilight';

-- Ka-Sol leaves the map (no reliable source for where the project belongs), with its key tracks
delete from map_artist_genres where artist_name = 'Ka-Sol';

-- Twilight gets Rezonant (Timecode, Sangoma) next to his main star, and Render (Sangoma) as his own
insert into map_artist_genres (artist_name, genre_id, main)
select v.a, 'twilight', not exists (select 1 from map_artist_genres x where x.artist_name = v.a and x.main)
from (values ('Rezonant'), ('Render')) v(a)
where exists (select 1 from map_artist_genres)
  and not exists (select 1 from map_artist_genres x where x.artist_name = v.a and x.genre_id = 'twilight');

-- Key tracks: Torog's Obscured by Clouds (a dark psy track) onto Dark psy; two new on Twilight; Ka-Sol's off the map
update map_genre_content set tracks = (tracks::jsonb || '[{"artist":"Torog","title":"Obscured by Clouds","year":null,"youtube":"5z9Ei33EIoY","famous":false,"verified":false,"drop":null}]'::jsonb)::text
where genre_id = 'dark' and not tracks::jsonb @> '[{"youtube":"5z9Ei33EIoY"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist":"Rezonant","title":"Time Code","year":2019,"youtube":"EKP6m478eew","famous":false,"verified":false,"drop":null},{"artist":"Render & Oxyflux","title":"S-Ex Machina","year":null,"youtube":"i6Yw2Ut1EsY","famous":false,"verified":false,"drop":null}]'::jsonb)::text
where genre_id = 'twilight' and not tracks::jsonb @> '[{"youtube":"EKP6m478eew"}]'::jsonb and not tracks::jsonb @> '[{"youtube":"i6Yw2Ut1EsY"}]'::jsonb;
update map_genre_content
set tracks = (select coalesce(jsonb_agg(e), '[]'::jsonb) from jsonb_array_elements(tracks::jsonb) e
              where e ->> 'youtube' not in ('uvbRMoLHImo', 'Eg-Qd9k2pSw'))::text
where genre_id in ('twilight', 'dark');
update map_genre_content
set tracks = (select coalesce(jsonb_agg(e), '[]'::jsonb) from jsonb_array_elements(tracks::jsonb) e
              where e ->> 'youtube' <> '5z9Ei33EIoY')::text
where genre_id = 'hitech';
