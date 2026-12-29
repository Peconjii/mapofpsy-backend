-- Ten more releases by other artists of the same name (a Spanish Domestic, rock bands called Electric Universe and
-- Hux Flux, a reggae and a New York techno Ital, a pop Symphonix and a rapper Tipper).
delete from artist_albums where (artist_slug, title) in (values
  ('domestic', 'Domestic'),
  ('domestic', 'Microscopical'),
  ('electric-universe', 'Electric Universe'),
  ('hux-flux', 'Banana Brain'),
  ('ital', 'Toxic Work Environment'),
  ('ital', 'Jah Warrior: The Remixes'),
  ('ital', 'Collaborations 2014-2019'),
  ('ital', 'Archives 2012-2018'),
  ('symphonix', 'Bound By Love (Standard)'),
  ('tipper', 'BetterNsh1t')
);
update artist_discography set since = 2002 where artist_slug = 'domestic' and since = 2001;

-- Tristan at Jungle Island on 21 June 2025: the set and the line-up entry were the same gig
update artist_festivals set year = 2025
where artist_slug = 'tristan' and year is null and url = 'https://www.youtube.com/watch?v=GAOehIFzIGs'
  and artist_slug not in (select artist_slug from artist_owners);
delete from artist_festivals where artist_slug = 'tristan' and name = 'Jungle Festival' and year = 2025 and url is null
  and artist_slug not in (select artist_slug from artist_owners);
