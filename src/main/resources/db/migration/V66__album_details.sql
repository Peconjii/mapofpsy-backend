-- Albums get what the encyclopedia shows: release type, label, cover, a link to listen (YouTube playlist or Deezer),
-- the genres the artist gives the album (any star of the map, also ones the artist isn't on) and the track list
-- (JSON: [{"title", "length", "artists", "youtube"}]). Filled once from the bundled files (ArtistDiscography), then
-- edited by the artist (or an admin).
alter table artist_albums add column type   varchar(20);
alter table artist_albums add column label  varchar(200);
alter table artist_albums add column cover  varchar(500);
alter table artist_albums add column link   varchar(500);
alter table artist_albums add column genres varchar(200);
alter table artist_albums add column tracks text;
