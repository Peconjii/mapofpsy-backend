-- The genres whose artists genres.json has put on the map once. A genre missing here is new in the file and gets its
-- artists on the next start; one listed here is the admins' alone, even if they took every artist off it.
create table map_seeded_genres (genre_id varchar(30) primary key);

-- A running site: every genre of the file so far (Experimental's artists came with V50). A new install fills it
-- when it seeds the placements.
insert into map_seeded_genres (genre_id)
select v.id from (values ('goa'),('oldschool'),('psy'),('fullon'),('morning'),('night'),('brazil'),('neogoa'),('mainstream'),('prog'),('offbeat'),('zenon'),('psytechno'),('twilight'),('dark'),('suomi'),('forest'),('hitech'),('psycore'),('psybient'),('psyworld'),('psydub'),('psystep'),('psybass'),('nitzhonot'),('sapsy'),('swedish'),('darkprog'),('psybreaks'),('psyrock'),('ebm'),('newbeat'),('acidhouse'),('detroit'),('frankfurt'),('experimental')) as v(id)
where exists (select 1 from map_artist_genres);
