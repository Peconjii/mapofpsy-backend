-- Genres fixed by ear (2026-12-06): Amras to Forest (+ Dark psy, off Hi-tech); Arcek stays Hi-tech with Psycore and
-- Experimental; Technossomy to Old-school UK psy (+ Goa), Etnica to Goa (+ Old-school UK),
-- Human Blue on Swedish minimal prog (+ Goa). Then more tracks for artists
-- who had fewer than three: their most played tracks on YouTube, from their own albums, checked by sound and by
-- hand (track-picks.py). Like V54/V58: only on a running site, nothing already there is touched.

delete from map_artist_genres where artist_name = 'Amras' and genre_id = 'hitech';
insert into map_artist_genres (artist_name, genre_id, main)
select 'Amras', 'forest', false
where exists (select 1 from map_artist_genres)
  and not exists (select 1 from map_artist_genres x where x.artist_name = 'Amras' and x.genre_id = 'forest');
insert into map_artist_genres (artist_name, genre_id, main)
select 'Amras', 'dark', false
where exists (select 1 from map_artist_genres)
  and not exists (select 1 from map_artist_genres x where x.artist_name = 'Amras' and x.genre_id = 'dark');
update map_artist_genres set main = (genre_id = 'forest') where artist_name = 'Amras';
insert into map_artist_genres (artist_name, genre_id, main)
select 'Arcek', 'hitech', false
where exists (select 1 from map_artist_genres)
  and not exists (select 1 from map_artist_genres x where x.artist_name = 'Arcek' and x.genre_id = 'hitech');
insert into map_artist_genres (artist_name, genre_id, main)
select 'Arcek', 'psycore', false
where exists (select 1 from map_artist_genres)
  and not exists (select 1 from map_artist_genres x where x.artist_name = 'Arcek' and x.genre_id = 'psycore');
insert into map_artist_genres (artist_name, genre_id, main)
select 'Arcek', 'experimental', false
where exists (select 1 from map_artist_genres)
  and not exists (select 1 from map_artist_genres x where x.artist_name = 'Arcek' and x.genre_id = 'experimental');
update map_artist_genres set main = (genre_id = 'hitech') where artist_name = 'Arcek';

delete from map_artist_genres where artist_name = 'Technossomy' and genre_id not in ('oldschool', 'goa');
insert into map_artist_genres (artist_name, genre_id, main)
select 'Technossomy', 'oldschool', false
where exists (select 1 from map_artist_genres)
  and not exists (select 1 from map_artist_genres x where x.artist_name = 'Technossomy' and x.genre_id = 'oldschool');
insert into map_artist_genres (artist_name, genre_id, main)
select 'Technossomy', 'goa', false
where exists (select 1 from map_artist_genres)
  and not exists (select 1 from map_artist_genres x where x.artist_name = 'Technossomy' and x.genre_id = 'goa');
update map_artist_genres set main = (genre_id = 'oldschool') where artist_name = 'Technossomy';
delete from map_artist_genres where artist_name = 'Etnica' and genre_id not in ('goa', 'oldschool');
insert into map_artist_genres (artist_name, genre_id, main)
select 'Etnica', 'goa', false
where exists (select 1 from map_artist_genres)
  and not exists (select 1 from map_artist_genres x where x.artist_name = 'Etnica' and x.genre_id = 'goa');
insert into map_artist_genres (artist_name, genre_id, main)
select 'Etnica', 'oldschool', false
where exists (select 1 from map_artist_genres)
  and not exists (select 1 from map_artist_genres x where x.artist_name = 'Etnica' and x.genre_id = 'oldschool');
update map_artist_genres set main = (genre_id = 'goa') where artist_name = 'Etnica';
delete from map_artist_genres where artist_name = 'Human Blue' and genre_id not in ('swedish', 'goa');
insert into map_artist_genres (artist_name, genre_id, main)
select 'Human Blue', 'swedish', false
where exists (select 1 from map_artist_genres)
  and not exists (select 1 from map_artist_genres x where x.artist_name = 'Human Blue' and x.genre_id = 'swedish');
insert into map_artist_genres (artist_name, genre_id, main)
select 'Human Blue', 'goa', false
where exists (select 1 from map_artist_genres)
  and not exists (select 1 from map_artist_genres x where x.artist_name = 'Human Blue' and x.genre_id = 'goa');
update map_artist_genres set main = (genre_id = 'swedish') where artist_name = 'Human Blue';

update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "1200 Micrograms", "title": "Acid For Nothing", "year": 2003, "youtube": "bEDkSkIb-kI", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'psy' and not tracks::jsonb @> '[{"youtube":"bEDkSkIb-kI"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "1200 Micrograms", "title": "Shiva''s India", "year": 2004, "youtube": "1xAHtOLQDxA", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'psy' and not tracks::jsonb @> '[{"youtube":"1xAHtOLQDxA"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "808 State", "title": "Pacific 202", "year": 1989, "youtube": "QkOAiyLHXM8", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'acidhouse' and not tracks::jsonb @> '[{"youtube":"QkOAiyLHXM8"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "808 State", "title": "In Yer Face", "year": 1991, "youtube": "Zz4xJFLxOeQ", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'acidhouse' and not tracks::jsonb @> '[{"youtube":"Zz4xJFLxOeQ"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Ace Ventura", "title": "Come with Us", "year": 2015, "youtube": "KH3_iE3DvYE", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'prog' and not tracks::jsonb @> '[{"youtube":"KH3_iE3DvYE"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Aes Dana", "title": "Opalin", "year": 2004, "youtube": "LW87dLaCSP0", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'psybient' and not tracks::jsonb @> '[{"youtube":"LW87dLaCSP0"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Aes Dana", "title": "Iris Rotation", "year": 2004, "youtube": "anIHBN8VGNc", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'psybient' and not tracks::jsonb @> '[{"youtube":"anIHBN8VGNc"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Alien Project", "title": "Aztechno Dream", "year": 2002, "youtube": "TKQDiJLLa1w", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'psy' and not tracks::jsonb @> '[{"youtube":"TKQDiJLLa1w"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Alien Project", "title": "Crystal Skulls", "year": 2002, "youtube": "v6ydjYjii00", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'psy' and not tracks::jsonb @> '[{"youtube":"v6ydjYjii00"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Amras", "title": "Mahna Mahna", "year": 2019, "youtube": "11hxsfZZkMM", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'forest' and not tracks::jsonb @> '[{"youtube":"11hxsfZZkMM"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Amras", "title": "From Ash with Love", "year": 2019, "youtube": "-2mqSjm-lJw", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'forest' and not tracks::jsonb @> '[{"youtube":"-2mqSjm-lJw"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Amras", "title": "Do It", "year": 2019, "youtube": "yIDR21kQ60c", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'forest' and not tracks::jsonb @> '[{"youtube":"yIDR21kQ60c"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Arcek", "title": "Inframundo", "year": 2019, "youtube": "NLXOBbN8uiA", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'hitech' and not tracks::jsonb @> '[{"youtube":"NLXOBbN8uiA"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Arcek", "title": "The Creation", "year": 2019, "youtube": "62x8W1wjO20", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'hitech' and not tracks::jsonb @> '[{"youtube":"62x8W1wjO20"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Archaic", "title": "Tuvan Sky", "year": 2018, "youtube": "Z-rOkwIH58Y", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'dark' and not tracks::jsonb @> '[{"youtube":"Z-rOkwIH58Y"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Archaic", "title": "Mountain Powers", "year": 2018, "youtube": "j0Dz5D5I-AU", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'dark' and not tracks::jsonb @> '[{"youtube":"j0Dz5D5I-AU"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Artifact303", "title": "Magnetic Fields", "year": 2011, "youtube": "COyFCsV0KFQ", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'neogoa' and not tracks::jsonb @> '[{"youtube":"COyFCsV0KFQ"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Artifact303", "title": "For A Better World", "year": 2011, "youtube": "Ym9es8hLaQQ", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'neogoa' and not tracks::jsonb @> '[{"youtube":"Ym9es8hLaQQ"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Astroalien", "title": "HippieDriller", "year": 2026, "youtube": "gdI_Ws_m19c", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'hitech' and not tracks::jsonb @> '[{"youtube":"gdI_Ws_m19c"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Astroalien", "title": "Reckless Outlaw", "year": 2026, "youtube": "0SEPDkjQ5Hk", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'hitech' and not tracks::jsonb @> '[{"youtube":"0SEPDkjQ5Hk"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Astroalien", "title": "From Valhalla", "year": 2026, "youtube": "So26Tx-wfts", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'hitech' and not tracks::jsonb @> '[{"youtube":"So26Tx-wfts"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Asura", "title": "Atlantis Child", "year": 2010, "youtube": "H6gBP05Ia0Y", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'psybient' and not tracks::jsonb @> '[{"youtube":"H6gBP05Ia0Y"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Atim", "title": "Pixel Patterns", "year": 2020, "youtube": "13pejruh2Lk", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'hitech' and not tracks::jsonb @> '[{"youtube":"13pejruh2Lk"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Atim", "title": "BioMech", "year": 2020, "youtube": "9J1D3xJWPtI", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'hitech' and not tracks::jsonb @> '[{"youtube":"9J1D3xJWPtI"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Atim", "title": "Rebel Forces", "year": 2020, "youtube": "HnB7MjBJF5Q", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'hitech' and not tracks::jsonb @> '[{"youtube":"HnB7MjBJF5Q"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Atmos", "title": "Sonic Kipper", "year": 2000, "youtube": "qHTmgSDu-fI", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'prog' and not tracks::jsonb @> '[{"youtube":"qHTmgSDu-fI"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Atriohm", "title": "Ukalen", "year": 2009, "youtube": "0cdh20BA_3I", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'forest' and not tracks::jsonb @> '[{"youtube":"0cdh20BA_3I"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Atriohm", "title": "Shesharka", "year": 2023, "youtube": "VaHpHEntY1I", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'forest' and not tracks::jsonb @> '[{"youtube":"VaHpHEntY1I"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Audiopathik", "title": "Message from Above", "year": 2023, "youtube": "GGgz8m8OyYQ", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'experimental' and not tracks::jsonb @> '[{"youtube":"GGgz8m8OyYQ"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Audiopathik", "title": "Interdimensional", "year": 2019, "youtube": "PhNYCfC5eZU", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'experimental' and not tracks::jsonb @> '[{"youtube":"PhNYCfC5eZU"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Avalon", "title": "Rave to the Grave", "year": 2025, "youtube": "m8HsPaLyd5o", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'morning' and not tracks::jsonb @> '[{"youtube":"m8HsPaLyd5o"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Banco de Gaia", "title": "Acquiescence", "year": 2013, "youtube": "fju9R-uFiO4", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'psyworld' and not tracks::jsonb @> '[{"youtube":"fju9R-uFiO4"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Bizzare Contact", "title": "Run Away", "year": 2004, "youtube": "DdRziw-LnP4", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'fullon' and not tracks::jsonb @> '[{"youtube":"DdRziw-LnP4"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Bizzare Contact", "title": "Plastic Fantastic", "year": 2004, "youtube": "8SJRcXXGRp8", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'fullon' and not tracks::jsonb @> '[{"youtube":"8SJRcXXGRp8"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Blastoyz", "title": "Zoom", "year": 2016, "youtube": "mrUP6QG3Ymg", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'mainstream' and not tracks::jsonb @> '[{"youtube":"mrUP6QG3Ymg"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Broken Toy", "title": "Whatever", "year": 2007, "youtube": "iCpvaB_EqMs", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'sapsy' and not tracks::jsonb @> '[{"youtube":"iCpvaB_EqMs"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Chi-A.D.", "title": "Biocandy", "year": 2020, "youtube": "ub7AqdF4fDo", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'neogoa' and not tracks::jsonb @> '[{"youtube":"ub7AqdF4fDo"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Cosinus", "title": "Parallel Worlds", "year": 2020, "youtube": "4gqhu2gDzB0", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'forest' and not tracks::jsonb @> '[{"youtube":"4gqhu2gDzB0"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Cosinus", "title": "Through the Looking Glass", "year": 2023, "youtube": "tau2KUSnFWM", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'forest' and not tracks::jsonb @> '[{"youtube":"tau2KUSnFWM"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Cosmic Dimension", "title": "Time Beyond The Universe", "year": 2013, "youtube": "4HChZX-j6_k", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'psy' and not tracks::jsonb @> '[{"youtube":"4HChZX-j6_k"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Cosmic Dimension", "title": "Acid From Above", "year": 2013, "youtube": "r3L5jYSXjic", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'psy' and not tracks::jsonb @> '[{"youtube":"r3L5jYSXjic"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Cosmosis", "title": "Dance of The Cosmic Serpent", "year": 2007, "youtube": "Y4FQIub5nfs", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'goa' and not tracks::jsonb @> '[{"youtube":"Y4FQIub5nfs"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Cosmosis", "title": "Spanish Gypsy", "year": 2007, "youtube": "bm3wKr8OMiU", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'goa' and not tracks::jsonb @> '[{"youtube":"bm3wKr8OMiU"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Daksinamurti", "title": "Hippietalamus", "year": 2022, "youtube": "nurjqy-vbYQ", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'forest' and not tracks::jsonb @> '[{"youtube":"nurjqy-vbYQ"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Daksinamurti", "title": "Gorrest Fump", "year": 2022, "youtube": "VNgKdfbpMBg", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'forest' and not tracks::jsonb @> '[{"youtube":"VNgKdfbpMBg"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Dark Nebula", "title": "Mary Poppin Pills", "year": 2006, "youtube": "nLpS24i7Bhs", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'dark' and not tracks::jsonb @> '[{"youtube":"nLpS24i7Bhs"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Dark Whisper", "title": "Idir", "year": 2016, "youtube": "xJICjc65unQ", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'psycore' and not tracks::jsonb @> '[{"youtube":"xJICjc65unQ"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Derango", "title": "Deranged", "year": 2005, "youtube": "4R3lAiTMpJU", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'forest' and not tracks::jsonb @> '[{"youtube":"4R3lAiTMpJU"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Desert Dwellers", "title": "Wandering Sadhu", "year": 2012, "youtube": "eMrxX3rqmVo", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'psyworld' and not tracks::jsonb @> '[{"youtube":"eMrxX3rqmVo"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Desert Dwellers", "title": "Dreams Within a Dream", "year": 2019, "youtube": "3kJbksABxvc", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'psyworld' and not tracks::jsonb @> '[{"youtube":"3kJbksABxvc"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Dickster", "title": "Hack A Haka", "year": 2015, "youtube": "SAP-cj3cFKc", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'fullon' and not tracks::jsonb @> '[{"youtube":"SAP-cj3cFKc"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Digicult", "title": "The Optimist", "year": 2012, "youtube": "hyhTJ-XBTHc", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'morning' and not tracks::jsonb @> '[{"youtube":"hyhTJ-XBTHc"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Digicult", "title": "Rite Of Passage", "year": 2012, "youtube": "iqIv0b-vm1c", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'morning' and not tracks::jsonb @> '[{"youtube":"iqIv0b-vm1c"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Domestic", "title": "Non Human", "year": 2006, "youtube": "eJhhNo_VSs4", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'fullon' and not tracks::jsonb @> '[{"youtube":"eJhhNo_VSs4"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Domestic", "title": "Bloom on Day", "year": 2006, "youtube": "cSoS-2zLmtY", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'fullon' and not tracks::jsonb @> '[{"youtube":"cSoS-2zLmtY"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Eat Static", "title": "Pharaoh", "year": 2008, "youtube": "gs5FV7XAvZY", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'oldschool' and not tracks::jsonb @> '[{"youtube":"gs5FV7XAvZY"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Electric Universe", "title": "The Prayer", "year": 2004, "youtube": "XUO3aRzkUPQ", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'goa' and not tracks::jsonb @> '[{"youtube":"XUO3aRzkUPQ"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Electro Sun", "title": "Double Trouble", "year": 2007, "youtube": "VsPLkWFNIWs", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'fullon' and not tracks::jsonb @> '[{"youtube":"VsPLkWFNIWs"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Electro Sun", "title": "Floating Point", "year": 2007, "youtube": "0dQLwoX10oI", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'fullon' and not tracks::jsonb @> '[{"youtube":"0dQLwoX10oI"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Entheogenic", "title": "Light Ocean Blue", "year": 2002, "youtube": "SICn0Wmptp0", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'psybient' and not tracks::jsonb @> '[{"youtube":"SICn0Wmptp0"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Entheogenic", "title": "Oak Seers", "year": 2015, "youtube": "mOf1JyctRwg", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'psybient' and not tracks::jsonb @> '[{"youtube":"mOf1JyctRwg"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Etnica", "title": "Starship 101", "year": 1996, "youtube": "OFeenJz5Wl0", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'goa' and not tracks::jsonb @> '[{"youtube":"OFeenJz5Wl0"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Etnica", "title": "Trip Tonite", "year": 1996, "youtube": "Z2-XeKSaKtU", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'goa' and not tracks::jsonb @> '[{"youtube":"Z2-XeKSaKtU"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Eyal Barkan", "title": "Voyage (Magikal Remake)", "year": 2003, "youtube": "mwRanXKuaSk", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'nitzhonot' and not tracks::jsonb @> '[{"youtube":"mwRanXKuaSk"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Farebi Jalebi", "title": "King Of The Trees", "year": 2022, "youtube": "zibm-etkb4E", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'forest' and not tracks::jsonb @> '[{"youtube":"zibm-etkb4E"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Farebi Jalebi", "title": "Giga Dizzy", "year": 2022, "youtube": "PFbdf1DdKug", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'forest' and not tracks::jsonb @> '[{"youtube":"PFbdf1DdKug"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Filteria", "title": "Made Out Of Trance", "year": 2022, "youtube": "FoihKTZyIOk", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'neogoa' and not tracks::jsonb @> '[{"youtube":"FoihKTZyIOk"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Filteria", "title": "Life Never Sleeps", "year": 2013, "youtube": "qyvweF7qbl8", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'neogoa' and not tracks::jsonb @> '[{"youtube":"qyvweF7qbl8"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Freedom Fighters", "title": "Million Little Pieces", "year": 2015, "youtube": "Ng317420V3k", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'fullon' and not tracks::jsonb @> '[{"youtube":"Ng317420V3k"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Front 242", "title": "Headhunter (V1.0)", "year": 1988, "youtube": "r40vMG7TlG0", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'ebm' and not tracks::jsonb @> '[{"youtube":"r40vMG7TlG0"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Front 242", "title": "Masterhit, Pt. 1 & 2", "year": 1987, "youtube": "GS3NldiNVk4", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'ebm' and not tracks::jsonb @> '[{"youtube":"GS3NldiNVk4"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Fungus Funk", "title": "Fractal Funk", "year": 2020, "youtube": "NnX-ZEKchVE", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'forest' and not tracks::jsonb @> '[{"youtube":"NnX-ZEKchVE"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Fungus Funk", "title": "The History of Imagination", "year": 2024, "youtube": "BPmsojuRcTs", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'forest' and not tracks::jsonb @> '[{"youtube":"BPmsojuRcTs"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Gataka", "title": "Dreaming Mode - Dreaming Mode (original)", "year": 2007, "youtube": "DMjs7mxl5wk", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'sapsy' and not tracks::jsonb @> '[{"youtube":"DMjs7mxl5wk"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Globular", "title": "The Observatory", "year": 2020, "youtube": "XmyyB2oObo0", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'psydub' and not tracks::jsonb @> '[{"youtube":"XmyyB2oObo0"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Globular", "title": "Take Down Everything", "year": 2020, "youtube": "S9UIX0AEPY0", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'psydub' and not tracks::jsonb @> '[{"youtube":"S9UIX0AEPY0"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Gojja", "title": "Snot Rocket", "year": 2014, "youtube": "BqllYP9I7ZU", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'darkprog' and not tracks::jsonb @> '[{"youtube":"BqllYP9I7ZU"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Gong", "title": "Forever Reoccurring", "year": 2019, "youtube": "gyjBBUZ5cwE", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'psyrock' and not tracks::jsonb @> '[{"youtube":"gyjBBUZ5cwE"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Gong", "title": "A Wingful Of Eyes", "year": 1975, "youtube": "Htp61jJ-nQ8", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'psyrock' and not tracks::jsonb @> '[{"youtube":"Htp61jJ-nQ8"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Grouch", "title": "Minimila", "year": 2010, "youtube": "J3pU5Xc2jMY", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'zenon' and not tracks::jsonb @> '[{"youtube":"J3pU5Xc2jMY"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Grouch", "title": "Octophlange", "year": 2010, "youtube": "zOUfOnhNcRU", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'zenon' and not tracks::jsonb @> '[{"youtube":"zOUfOnhNcRU"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Haltya", "title": "1979 Flashdance", "year": 2001, "youtube": "QB4hkEIHNLI", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'suomi' and not tracks::jsonb @> '[{"youtube":"QB4hkEIHNLI"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Hardfloor", "title": "The Art of Acid", "year": 2014, "youtube": "yhawLCivQnw", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'acidhouse' and not tracks::jsonb @> '[{"youtube":"yhawLCivQnw"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Hardfloor", "title": "Mahogany Roots", "year": 1994, "youtube": "UE-7wg05Pfs", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'acidhouse' and not tracks::jsonb @> '[{"youtube":"UE-7wg05Pfs"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Hawkwind", "title": "Silver Machine (Live at the Roundhouse London; 1996 Remaster)", "year": 1971, "youtube": "JqCmsZ25Pkw", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'psyrock' and not tracks::jsonb @> '[{"youtube":"JqCmsZ25Pkw"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Hawkwind", "title": "Hurry on Sundown (1996 Remaster)", "year": 1970, "youtube": "vobAKWK-hWc", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'psyrock' and not tracks::jsonb @> '[{"youtube":"vobAKWK-hWc"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Hedflux", "title": "Lumination", "year": 2015, "youtube": "hharBE3u8Us", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'psybreaks' and not tracks::jsonb @> '[{"youtube":"hharBE3u8Us"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Highko", "title": "Who Has Won", "year": 2008, "youtube": "sjOZ91GyFjI", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'hitech' and not tracks::jsonb @> '[{"youtube":"sjOZ91GyFjI"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Hilight Tribe", "title": "Shankara", "year": 2014, "youtube": "joX9fJMCzAo", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'mainstream' and not tracks::jsonb @> '[{"youtube":"joX9fJMCzAo"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Hujaboy", "title": "Little Monsters", "year": 2019, "youtube": "SOqtfjAYyrA", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'night' and not tracks::jsonb @> '[{"youtube":"SOqtfjAYyrA"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Hujaboy", "title": "Fly High Angels", "year": 2024, "youtube": "Uw8UpJJeFo4", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'night' and not tracks::jsonb @> '[{"youtube":"Uw8UpJJeFo4"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Human Blue", "title": "Breaking Limits", "year": 1999, "youtube": "L_xp19Vy6Fs", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'goa' and not tracks::jsonb @> '[{"youtube":"L_xp19Vy6Fs"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Human Blue", "title": "Travelling", "year": 1999, "youtube": "S0uPrOrgZyk", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'goa' and not tracks::jsonb @> '[{"youtube":"S0uPrOrgZyk"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Hypnoise", "title": "Om Tryambakam", "year": 2014, "youtube": "fGw-YHflKKI", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'fullon' and not tracks::jsonb @> '[{"youtube":"fGw-YHflKKI"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Hypnoxock", "title": "Gravitational Isolation", "year": 2020, "youtube": "Zk6I7zkY-iI", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'neogoa' and not tracks::jsonb @> '[{"youtube":"Zk6I7zkY-iI"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Hypnoxock", "title": "Big Crunch", "year": 2020, "youtube": "6bCQpf_HHHs", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'neogoa' and not tracks::jsonb @> '[{"youtube":"6bCQpf_HHHs"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Igor Swamp", "title": "Hafen Hertz", "year": 2020, "youtube": "Uwadrk80x1k", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'suomi' and not tracks::jsonb @> '[{"youtube":"Uwadrk80x1k"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Igor Swamp", "title": "Akrabadabra", "year": 2018, "youtube": "9ZtpjO6tEjA", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'suomi' and not tracks::jsonb @> '[{"youtube":"9ZtpjO6tEjA"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Imba", "title": "Cosmos In Her Eyes", "year": 2016, "youtube": "6Dbo7o0MRsM", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'neogoa' and not tracks::jsonb @> '[{"youtube":"6Dbo7o0MRsM"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Interactive Noise", "title": "The Punisher feat. Lil Jorck", "year": 2023, "youtube": "gPEoMqhnJPc", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'prog' and not tracks::jsonb @> '[{"youtube":"gPEoMqhnJPc"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Interactive Noise", "title": "Voodoo", "year": 2016, "youtube": "PFctHucIQGI", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'prog' and not tracks::jsonb @> '[{"youtube":"PFctHucIQGI"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Ishq", "title": "Bhakti", "year": 2000, "youtube": "quQSVykAD5o", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'psybient' and not tracks::jsonb @> '[{"youtube":"quQSVykAD5o"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Ishq", "title": "Opal", "year": 2000, "youtube": "GzEYBHmfQjU", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'psybient' and not tracks::jsonb @> '[{"youtube":"GzEYBHmfQjU"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Jam & Spoon", "title": "Set Me Free (Empty Rooms) (Video Version)", "year": 2003, "youtube": "yhLwR4sxUm0", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'frankfurt' and not tracks::jsonb @> '[{"youtube":"yhLwR4sxUm0"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Jam & Spoon", "title": "Stella", "year": 1992, "youtube": "TwCaohZVlZw", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'frankfurt' and not tracks::jsonb @> '[{"youtube":"TwCaohZVlZw"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Jumpstreet", "title": "Habanero Hero", "year": 2022, "youtube": "llSabs8aZxc", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'twilight' and not tracks::jsonb @> '[{"youtube":"llSabs8aZxc"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Kalilaskov AS", "title": "Radiation Defloration", "year": 2009, "youtube": "TZLDAAjs50I", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'forest' and not tracks::jsonb @> '[{"youtube":"TZLDAAjs50I"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Kalilaskov AS", "title": "Bad Girls Go To Hell", "year": 2009, "youtube": "Ld9MLdlYIn8", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'forest' and not tracks::jsonb @> '[{"youtube":"Ld9MLdlYIn8"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Kalya Scintilla", "title": "The Calling", "year": 2014, "youtube": "Is5C09D6Xa4", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'psydub' and not tracks::jsonb @> '[{"youtube":"Is5C09D6Xa4"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Kaminanda", "title": "Euphoric Stillness", "year": 2014, "youtube": "tmGpr-BMDt8", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'psystep' and not tracks::jsonb @> '[{"youtube":"tmGpr-BMDt8"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Kindzadza", "title": "Quantime", "year": 2012, "youtube": "ROXmDzKmBwA", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'dark' and not tracks::jsonb @> '[{"youtube":"ROXmDzKmBwA"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Kindzadza", "title": "Multi U", "year": 2016, "youtube": "IPL8oN7mwak", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'dark' and not tracks::jsonb @> '[{"youtube":"IPL8oN7mwak"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Kneether", "title": "Odanata", "year": 2025, "youtube": "_t_RWoelVBw", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'hitech' and not tracks::jsonb @> '[{"youtube":"_t_RWoelVBw"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Kneether", "title": "Heyoka", "year": 2025, "youtube": "HKn9xnu0tyY", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'hitech' and not tracks::jsonb @> '[{"youtube":"HKn9xnu0tyY"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Koxbox", "title": "Fuel On", "year": 1996, "youtube": "vhpYHfpN6I4", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'goa' and not tracks::jsonb @> '[{"youtube":"vhpYHfpN6I4"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Koxbox", "title": "The Lost Frequency", "year": 2025, "youtube": "1oIjor_abc4", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'goa' and not tracks::jsonb @> '[{"youtube":"1oIjor_abc4"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Krapul", "title": "Immersion", "year": 2021, "youtube": "bL5eqkMS-Ss", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'forest' and not tracks::jsonb @> '[{"youtube":"bL5eqkMS-Ss"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Krapul", "title": "Forest Spokesperson", "year": 2021, "youtube": "GZFIqzriO0M", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'forest' and not tracks::jsonb @> '[{"youtube":"GZFIqzriO0M"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Liquid Soul", "title": "Unannounced Portal", "year": 2006, "youtube": "DnAV5Dlb_6k", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'prog' and not tracks::jsonb @> '[{"youtube":"DnAV5Dlb_6k"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Liquid Soul", "title": "Crazy People", "year": 2006, "youtube": "Vble33_HDR4", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'prog' and not tracks::jsonb @> '[{"youtube":"Vble33_HDR4"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Liquid Stranger", "title": "Stop", "year": 2015, "youtube": "waLegr4tozA", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'psystep' and not tracks::jsonb @> '[{"youtube":"waLegr4tozA"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Lords of Acid", "title": "Rough Sex", "year": 2017, "youtube": "y1JIefSt4bc", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'newbeat' and not tracks::jsonb @> '[{"youtube":"y1JIefSt4bc"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Lords of Acid", "title": "Let''s Get High", "year": 2017, "youtube": "Ru3LWCq8-A4", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'newbeat' and not tracks::jsonb @> '[{"youtube":"Ru3LWCq8-A4"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Man With No Name", "title": "Possessed", "year": 1998, "youtube": "hJk6d7WCSS0", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'goa' and not tracks::jsonb @> '[{"youtube":"hJk6d7WCSS0"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Man With No Name", "title": "Own the World", "year": 1998, "youtube": "kkBZ8gj6MX4", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'goa' and not tracks::jsonb @> '[{"youtube":"kkBZ8gj6MX4"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Mandragora", "title": "Codeine", "year": 2018, "youtube": "gJvgv6mdGVs", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'brazil' and not tracks::jsonb @> '[{"youtube":"gJvgv6mdGVs"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Mubali", "title": "Rest for the Wicked", "year": 2017, "youtube": "Exy1fKnT8NQ", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'forest' and not tracks::jsonb @> '[{"youtube":"Exy1fKnT8NQ"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Mubali", "title": "Assfaced", "year": 2008, "youtube": "VOfPIhVQ8Pw", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'forest' and not tracks::jsonb @> '[{"youtube":"VOfPIhVQ8Pw"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Necropsycho", "title": "Mantravadi", "year": 2025, "youtube": "IKva6UuGjQ0", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'psycore' and not tracks::jsonb @> '[{"youtube":"IKva6UuGjQ0"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Neelix", "title": "Let''s Just Leave", "year": 2020, "youtube": "UtmnvV6U2H8", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'prog' and not tracks::jsonb @> '[{"youtube":"UtmnvV6U2H8"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Neelix", "title": "Shadows", "year": 2020, "youtube": "ADmoGojHfuo", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'prog' and not tracks::jsonb @> '[{"youtube":"ADmoGojHfuo"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Nitzer Ebb", "title": "Murderous", "year": 1987, "youtube": "cmouRAg1OXA", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'ebm' and not tracks::jsonb @> '[{"youtube":"cmouRAg1OXA"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Nitzer Ebb", "title": "Join in the Chant", "year": 1987, "youtube": "qejGd3sQJko", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'ebm' and not tracks::jsonb @> '[{"youtube":"qejGd3sQJko"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Noma", "title": "Böse", "year": 2000, "youtube": "hJnfoFXZAPY", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'swedish' and not tracks::jsonb @> '[{"youtube":"hJnfoFXZAPY"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Noma", "title": "No More", "year": 2000, "youtube": "gYVAUK4UE6Y", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'swedish' and not tracks::jsonb @> '[{"youtube":"gYVAUK4UE6Y"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Ocelot", "title": "Oxymoron", "year": 2013, "youtube": "1sn7Uh8qqlI", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'dark' and not tracks::jsonb @> '[{"youtube":"1sn7Uh8qqlI"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Onkel Dunkel", "title": "Seven Sisters Of Sleep", "year": 2011, "youtube": "LlSllVcB0Rs", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'forest' and not tracks::jsonb @> '[{"youtube":"LlSllVcB0Rs"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Onkel Dunkel", "title": "Total Viking Power", "year": 2011, "youtube": "I4g0r6KD2YY", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'forest' and not tracks::jsonb @> '[{"youtube":"I4g0r6KD2YY"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Paralocks", "title": "Universal Collective", "year": 2024, "youtube": "TG20xWeBKTo", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'hitech' and not tracks::jsonb @> '[{"youtube":"TG20xWeBKTo"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Paralocks", "title": "Cyanescens", "year": 2024, "youtube": "rDSQdzHPXfU", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'hitech' and not tracks::jsonb @> '[{"youtube":"rDSQdzHPXfU"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Paralocks", "title": "It''s Chasing You", "year": 2023, "youtube": "s9NclSGR5mA", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'hitech' and not tracks::jsonb @> '[{"youtube":"s9NclSGR5mA"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Parasense", "title": "Noodle Doodle", "year": 2004, "youtube": "kHToIoLkIbA", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'dark' and not tracks::jsonb @> '[{"youtube":"kHToIoLkIbA"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Phaxe", "title": "Disturbed", "year": 2013, "youtube": "i-pH38Qqm64", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'prog' and not tracks::jsonb @> '[{"youtube":"i-pH38Qqm64"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Phutureprimitive", "title": "Cryogenic Dreams", "year": 2011, "youtube": "Zy7V5DXUhCM", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'psybass' and not tracks::jsonb @> '[{"youtube":"Zy7V5DXUhCM"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Pink Floyd", "title": "Wish You Were Here", "year": 1975, "youtube": "4K6cvc27_CE", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'psyrock' and not tracks::jsonb @> '[{"youtube":"4K6cvc27_CE"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Pink Floyd", "title": "Another Brick in the Wall, Pt. 2", "year": 1979, "youtube": "Ey8gm1W-e1Y", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'psyrock' and not tracks::jsonb @> '[{"youtube":"Ey8gm1W-e1Y"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Plankton", "title": "Melomaniac -250-", "year": 2018, "youtube": "LN6lVf9jm0c", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'experimental' and not tracks::jsonb @> '[{"youtube":"LN6lVf9jm0c"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Pleiadians", "title": "Vimana pt. 2", "year": 2006, "youtube": "1YT1Ib0iR8E", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'goa' and not tracks::jsonb @> '[{"youtube":"1YT1Ib0iR8E"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Pleiadians", "title": "I Believe", "year": 2006, "youtube": "_Dazjxb0Q7c", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'goa' and not tracks::jsonb @> '[{"youtube":"_Dazjxb0Q7c"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Polyphonia", "title": "Distorted Reality", "year": 2008, "youtube": "erJSGCKggng", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'dark' and not tracks::jsonb @> '[{"youtube":"erJSGCKggng"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Polyphonia", "title": "Voodoo Style", "year": 2008, "youtube": "DT1cV_zhfho", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'dark' and not tracks::jsonb @> '[{"youtube":"DT1cV_zhfho"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Procs", "title": "Mr Bängrot Rides Again", "year": 2005, "youtube": "udIPQdWt5Hg", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'forest' and not tracks::jsonb @> '[{"youtube":"udIPQdWt5Hg"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Protoculture", "title": "Out of Reality", "year": 2006, "youtube": "aZbHFAx3aIg", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'sapsy' and not tracks::jsonb @> '[{"youtube":"aZbHFAx3aIg"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Psysex", "title": "2020", "year": 2019, "youtube": "5rXVRpWhuhk", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'psy' and not tracks::jsonb @> '[{"youtube":"5rXVRpWhuhk"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Psysex", "title": "Light Code", "year": 2019, "youtube": "yQaVvu1QlYI", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'psy' and not tracks::jsonb @> '[{"youtube":"yQaVvu1QlYI"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Radioactive.Cake", "title": "What the Hell We Fighting for", "year": 2013, "youtube": "RkhGpazWd-c", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'darkprog' and not tracks::jsonb @> '[{"youtube":"RkhGpazWd-c"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Radioactive.Cake", "title": "Rampant Insanity", "year": 2013, "youtube": "Ixzfok9eN5c", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'darkprog' and not tracks::jsonb @> '[{"youtube":"Ixzfok9eN5c"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Resistance D", "title": "Throm 03", "year": 1994, "youtube": "4eQCoQwUMho", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'frankfurt' and not tracks::jsonb @> '[{"youtube":"4eQCoQwUMho"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Resistance D", "title": "Dark Side", "year": 1994, "youtube": "h29cdqM2OKw", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'frankfurt' and not tracks::jsonb @> '[{"youtube":"h29cdqM2OKw"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Rezonant", "title": "Time Code", "year": 2019, "youtube": "1214rcoCl5s", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'twilight' and not tracks::jsonb @> '[{"youtube":"1214rcoCl5s"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Rhythim Is Rhythim", "title": "Strings Of Life", "year": 2026, "youtube": "nB_l9HMzHpM", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'detroit' and not tracks::jsonb @> '[{"youtube":"nB_l9HMzHpM"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Rhythim Is Rhythim", "title": "The Dance", "year": 2026, "youtube": "OeDypvYE5SM", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'detroit' and not tracks::jsonb @> '[{"youtube":"OeDypvYE5SM"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Rinkadink", "title": "Bahamut", "year": 2024, "youtube": "C8qnzHCsXpI", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'night' and not tracks::jsonb @> '[{"youtube":"C8qnzHCsXpI"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Ritmo", "title": "Organic Rhythm", "year": 2023, "youtube": "v-07RKw77IQ", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'prog' and not tracks::jsonb @> '[{"youtube":"v-07RKw77IQ"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Ritmo", "title": "Adventures", "year": 2016, "youtube": "0WVlKqgR3sM", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'prog' and not tracks::jsonb @> '[{"youtube":"0WVlKqgR3sM"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Salakavala", "title": "Formula 6000", "year": 2006, "youtube": "27nP7JppyDY", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'suomi' and not tracks::jsonb @> '[{"youtube":"27nP7JppyDY"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Salakavala", "title": "Rubber Bum", "year": 2006, "youtube": "adMwve7PE-M", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'suomi' and not tracks::jsonb @> '[{"youtube":"adMwve7PE-M"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Sensient", "title": "Galaxians", "year": 2013, "youtube": "x4P7J6LXyBg", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'zenon' and not tracks::jsonb @> '[{"youtube":"x4P7J6LXyBg"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Sensient", "title": "Galaxians (Boris Violin Edit)", "year": 2013, "youtube": "ZLu0RTr18oU", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'zenon' and not tracks::jsonb @> '[{"youtube":"ZLu0RTr18oU"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Sesto Sento", "title": "Happy People Happy Music", "year": 2012, "youtube": "7Rvin2Rvl78", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'morning' and not tracks::jsonb @> '[{"youtube":"7Rvin2Rvl78"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Shakta", "title": "Lepton Head Part III", "year": 1997, "youtube": "44ldOumF2wQ", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'oldschool' and not tracks::jsonb @> '[{"youtube":"44ldOumF2wQ"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Shpongle", "title": "Dorset Perception", "year": 2001, "youtube": "a83Z1d1_ERo", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'psybient' and not tracks::jsonb @> '[{"youtube":"a83Z1d1_ERo"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Shpongle", "title": "Around The World In A Tea Daze", "year": 2001, "youtube": "tNUukaU4LJ8", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'psybient' and not tracks::jsonb @> '[{"youtube":"tNUukaU4LJ8"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Skazi", "title": "Acelera", "year": 2017, "youtube": "teQ4NAPHc3w", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'fullon' and not tracks::jsonb @> '[{"youtube":"teQ4NAPHc3w"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Solar Fields", "title": "Phase 09 - Sombrero", "year": 2011, "youtube": "5HzZ3zMLQHI", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'psybient' and not tracks::jsonb @> '[{"youtube":"5HzZ3zMLQHI"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Solar Fields", "title": "Leaving Home", "year": 2005, "youtube": "fgllZzmyDVo", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'psybient' and not tracks::jsonb @> '[{"youtube":"fgllZzmyDVo"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Son Kite", "title": "On Air", "year": 2004, "youtube": "uhY4-6nAZ2k", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'swedish' and not tracks::jsonb @> '[{"youtube":"uhY4-6nAZ2k"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Space Cat", "title": "Tranceformer", "year": 2004, "youtube": "aucFJbVNzvc", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'fullon' and not tracks::jsonb @> '[{"youtube":"aucFJbVNzvc"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Space Cat", "title": "Daybreaks", "year": 2004, "youtube": "nssByqNiKGQ", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'fullon' and not tracks::jsonb @> '[{"youtube":"nssByqNiKGQ"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Sven Väth", "title": "Dein Schweiss", "year": 2000, "youtube": "UuSZGke8fYI", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'frankfurt' and not tracks::jsonb @> '[{"youtube":"UuSZGke8fYI"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Sven Väth", "title": "Harlequin - the Beauty and the Beast", "year": 1994, "youtube": "aPhUF7s4YIs", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'frankfurt' and not tracks::jsonb @> '[{"youtube":"aPhUF7s4YIs"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Symphonix", "title": "Moonlight (Mix Cut)", "year": 2021, "youtube": "SzPveVcumJo", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'psytechno' and not tracks::jsonb @> '[{"youtube":"SzPveVcumJo"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Symphonix", "title": "Dreams We Have (Mix Cut)", "year": 2021, "youtube": "vfu1HxSe19Y", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'psytechno' and not tracks::jsonb @> '[{"youtube":"vfu1HxSe19Y"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Talamasca", "title": "A Frenchman In Mumbai", "year": 2015, "youtube": "qr4QuTp3DYo", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'fullon' and not tracks::jsonb @> '[{"youtube":"qr4QuTp3DYo"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Talpa", "title": "Perfect Psychopath", "year": 2014, "youtube": "_pvoji-jrOg", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'prog' and not tracks::jsonb @> '[{"youtube":"_pvoji-jrOg"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Talpa", "title": "The End", "year": 2020, "youtube": "E98hEss7owA", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'prog' and not tracks::jsonb @> '[{"youtube":"E98hEss7owA"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Technossomy", "title": "V T O L", "year": 1997, "youtube": "V0L3TTdjNvU", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'goa' and not tracks::jsonb @> '[{"youtube":"V0L3TTdjNvU"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Technossomy", "title": "Electron Bender", "year": 1997, "youtube": "qHS0LAvCVZs", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'goa' and not tracks::jsonb @> '[{"youtube":"qHS0LAvCVZs"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Tegma", "title": "A Night in Cairo", "year": 2006, "youtube": "oQOBWASeFLw", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'prog' and not tracks::jsonb @> '[{"youtube":"oQOBWASeFLw"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Tegma", "title": "Tribal Dancer", "year": 2006, "youtube": "GVfiMy0hN70", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'prog' and not tracks::jsonb @> '[{"youtube":"GVfiMy0hN70"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Tetrameth", "title": "Psychological Pyrotechnics", "year": 2006, "youtube": "oQSSpfyMLmU", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'zenon' and not tracks::jsonb @> '[{"youtube":"oQSSpfyMLmU"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Tetrameth", "title": "Awakened", "year": 2014, "youtube": "BVPlW9VMEIo", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'zenon' and not tracks::jsonb @> '[{"youtube":"BVPlW9VMEIo"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Texas Faggott", "title": "Early Cry", "year": 2004, "youtube": "367m66xk04A", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'suomi' and not tracks::jsonb @> '[{"youtube":"367m66xk04A"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "The Neon Judgement", "title": "Chinese Black", "year": 2007, "youtube": "o7ArfnkiMAI", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'newbeat' and not tracks::jsonb @> '[{"youtube":"o7ArfnkiMAI"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "The Neon Judgement", "title": "Tomorrow in the Papers", "year": 1986, "youtube": "mI8TmJz6nzI", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'newbeat' and not tracks::jsonb @> '[{"youtube":"mI8TmJz6nzI"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Ticon", "title": "Models on Cocaine", "year": 2008, "youtube": "vEyzKoMTyts", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'swedish' and not tracks::jsonb @> '[{"youtube":"vEyzKoMTyts"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Tipper", "title": "No Dice", "year": 2003, "youtube": "ybv6neDBUh0", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'psybass' and not tracks::jsonb @> '[{"youtube":"ybv6neDBUh0"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Torog", "title": "Olenekian", "year": 2016, "youtube": "93cjUCR7N8Q", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'hitech' and not tracks::jsonb @> '[{"youtube":"93cjUCR7N8Q"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Torog", "title": "Turonian", "year": 2016, "youtube": "K55s0uv16WQ", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'hitech' and not tracks::jsonb @> '[{"youtube":"K55s0uv16WQ"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Total Eclipse", "title": "The Quiz", "year": 2009, "youtube": "aXLDox3ic0o", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'goa' and not tracks::jsonb @> '[{"youtube":"aXLDox3ic0o"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Total Eclipse", "title": "Electro Gismo (Live)", "year": 2019, "youtube": "7wYiBwB-vAs", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'goa' and not tracks::jsonb @> '[{"youtube":"7wYiBwB-vAs"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Varazslo", "title": "Vis Vitalis -215-", "year": 2018, "youtube": "cOWqPbF01YY", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'dark' and not tracks::jsonb @> '[{"youtube":"cOWqPbF01YY"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Varazslo", "title": "Vis Vitalis", "year": 2022, "youtube": "VQsUgG0Dyak", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'dark' and not tracks::jsonb @> '[{"youtube":"VQsUgG0Dyak"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Vertical Mode", "title": "Inside Your Head", "year": 2020, "youtube": "qXnIXrKMNww", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'psytechno' and not tracks::jsonb @> '[{"youtube":"qXnIXrKMNww"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Vertical Mode", "title": "The Age of Giants", "year": 2020, "youtube": "LeWIUWBLs84", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'psytechno' and not tracks::jsonb @> '[{"youtube":"LeWIUWBLs84"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Vibe Tribe", "title": "Rearranged", "year": 2004, "youtube": "JS1naOX556U", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'morning' and not tracks::jsonb @> '[{"youtube":"JS1naOX556U"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Vibrasphere", "title": "Breathing place", "year": 2008, "youtube": "WyVhv5TiDaQ", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'swedish' and not tracks::jsonb @> '[{"youtube":"WyVhv5TiDaQ"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Vox Fabri", "title": "The Seed", "year": 2023, "youtube": "5sTu5Frceco", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'dark' and not tracks::jsonb @> '[{"youtube":"5sTu5Frceco"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Vox Fabri", "title": "It is Time to Listen", "year": 2023, "youtube": "wf6exmL-bqo", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'dark' and not tracks::jsonb @> '[{"youtube":"wf6exmL-bqo"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Wrecked Machines", "title": "Rubberneck", "year": 2005, "youtube": "uBWwPy8Xm-Q", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'fullon' and not tracks::jsonb @> '[{"youtube":"uBWwPy8Xm-Q"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Wrecked Machines", "title": "Trancespoting", "year": 2005, "youtube": "gsBeEUdUDEk", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'fullon' and not tracks::jsonb @> '[{"youtube":"gsBeEUdUDEk"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "X-Dream", "title": "Radio", "year": 1998, "youtube": "yS256e8aZcI", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'psy' and not tracks::jsonb @> '[{"youtube":"yS256e8aZcI"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "X-Dream", "title": "Our Own Happiness", "year": 2020, "youtube": "xq1gZCQ3OFw", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'psy' and not tracks::jsonb @> '[{"youtube":"xq1gZCQ3OFw"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Xenomorph", "title": "Torrent Of Insanity", "year": 1998, "youtube": "0LarcGPgc_Y", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'dark' and not tracks::jsonb @> '[{"youtube":"0LarcGPgc_Y"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Xenomorph", "title": "Shaari Avadon", "year": 2003, "youtube": "cdvD9oiJ1C4", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'dark' and not tracks::jsonb @> '[{"youtube":"cdvD9oiJ1C4"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Xikwri Neyrra", "title": "We Are: Mushrooms (Genesis)", "year": 2023, "youtube": "TCYjF_-Y0Go", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'psycore' and not tracks::jsonb @> '[{"youtube":"TCYjF_-Y0Go"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Zyce", "title": "Shiva", "year": 2016, "youtube": "KZYgjfwAylU", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'prog' and not tracks::jsonb @> '[{"youtube":"KZYgjfwAylU"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Zyce", "title": "Star Dust", "year": 2016, "youtube": "ItD3Mzhv4Ho", "famous": false, "verified": false, "drop": null}]'::jsonb)::text
where genre_id = 'prog' and not tracks::jsonb @> '[{"youtube":"ItD3Mzhv4Ho"}]'::jsonb;
