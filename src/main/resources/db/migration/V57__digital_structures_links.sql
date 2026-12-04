-- Digital Structures (Swedish progressive label, 2000-2008; now digital-only under Perfect Stranger, per Discogs):
-- its Bandcamp and its PsyDB archive on the label page. Only empty fields are filled, so an owner's own links stay.
insert into label_profiles (label_name, bandcamp_url, website_url, updated_at)
values ('Digital Structures', 'https://digitalstructures.bandcamp.com/',
        'https://www.psydb.net/label/digital-structures-records/57', now())
on conflict (label_name) do update
set bandcamp_url = coalesce(label_profiles.bandcamp_url, excluded.bandcamp_url),
    website_url  = coalesce(label_profiles.website_url, excluded.website_url);
