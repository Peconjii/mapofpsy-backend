-- Where a festival keeps its pictures: its page links there
alter table festival_profiles add column gallery_url varchar(300);
update festival_profiles set gallery_url = 'https://jungleisland.rs/en/gallery' where festival_id = 'jungle';

-- DAF on the map is Deutsch Amerikanische Freundschaft ("Der Mussolini"), not the Italian trance project of that name
delete from artist_albums where artist_slug = 'daf' and title = 'Alter Ego'
  and artist_slug not in (select artist_slug from artist_owners);
update artist_discography set since = 1978, country = 'Germany' where artist_slug = 'daf'
  and artist_slug not in (select artist_slug from artist_owners);
