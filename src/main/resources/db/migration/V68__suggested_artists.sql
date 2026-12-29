-- Hinkstep (Jonas Tegenfeldt, Sweden) on Psybient / Psychill, suggested on Reddit, with three key tracks and his releases
-- from Deezer and iTunes; the key tracks' videos are his own official uploads. Only on a running site (a new one is filled from the
-- files), and nothing that is already there is touched.
insert into map_artist_genres (artist_name, genre_id, main)
select 'Hinkstep', 'psybient', true
where exists (select 1 from map_artist_genres)
  and not exists (select 1 from map_artist_genres where lower(artist_name) = 'hinkstep');

update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Hinkstep", "title": "Aldrig Mer", "year": 2011, "youtube": "AENlUv7pWVw", "famous": false, "verified": false}]'::jsonb)::text
where genre_id = 'psybient' and not tracks::jsonb @> '[{"youtube":"AENlUv7pWVw"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Hinkstep", "title": "Naranja", "year": 2015, "youtube": "1ebzF9B0a-E", "famous": false, "verified": false}]'::jsonb)::text
where genre_id = 'psybient' and not tracks::jsonb @> '[{"youtube":"1ebzF9B0a-E"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Hinkstep", "title": "Lost I", "year": 2016, "youtube": "X1x0jtY2DCM", "famous": false, "verified": false}]'::jsonb)::text
where genre_id = 'psybient' and not tracks::jsonb @> '[{"youtube":"X1x0jtY2DCM"}]'::jsonb;

insert into artist_albums (artist_slug, position, title, year, type, label, cover, link, tracks)
select 'hinkstep', v.* from (values
  (0, 'Sunrise From The Treetops', 2011, 'album', 'Omnitropic', 'https://cdn-images.dzcdn.net/images/cover/be33d46ef5eb7758f7e4945f3eb5bf85/250x250-000000-80-0-0.jpg', 'https://www.deezer.com/album/562827982', '[{"n":1,"title":"Sunrise From The Treetops","length":488,"artists":["Hinkstep"],"youtube":"ZueQ9k7wq34","deezer":"https://www.deezer.com/track/2714301372"},{"n":2,"title":"Moonwalk On Mushroom Street","length":390,"artists":["Hinkstep"],"youtube":"WCAPUNvmlig","deezer":"https://www.deezer.com/track/2714301382"},{"n":3,"title":"Dreamland Dub","length":522,"artists":["Hinkstep"],"youtube":"TqfaHw6txRk","deezer":"https://www.deezer.com/track/2714301392"},{"n":4,"title":"Medusa","length":464,"artists":["Hinkstep"],"youtube":"OOZmoNBFhmI","deezer":"https://www.deezer.com/track/2714301402"},{"n":5,"title":"Aldrig Mer","length":686,"artists":["Hinkstep"],"youtube":"AENlUv7pWVw","deezer":"https://www.deezer.com/track/2714301412"},{"n":6,"title":"So Beautiful So Strange","length":453,"artists":["Hinkstep"],"youtube":"QPU5YNXUopc","deezer":"https://www.deezer.com/track/2714301422"},{"n":7,"title":"Sleep Again","length":531,"artists":["Hinkstep"],"youtube":"6D3jyjEPlls","deezer":"https://www.deezer.com/track/2714301432"}]'),
  (1, 'Out Inner Space', 2013, 'album', 'Ovnimoon Records', 'https://is1-ssl.mzstatic.com/image/thumb/Music221/v4/c1/53/98/c1539873-e3e2-1a40-1dd9-c4ebaf6e1cd9/887158569234_cover.jpg/250x250bb.jpg', 'https://music.apple.com/us/album/out-inner-space/1737055767', '[{"n":1,"title":"They Come At Night","length":670,"artists":["Hinkstep"],"youtube":"UPfqnjOHtHs"},{"n":2,"title":"Nelumbo''s Dance","length":524,"artists":["Hinkstep"],"youtube":"zWeBK5H5p5A"},{"n":3,"title":"Alone Autumn","length":470,"artists":["Hinkstep"],"youtube":"fg35xPwT_t4"},{"n":4,"title":"...And a Song For You","length":472,"artists":["Hinkstep"],"youtube":"baZ6NPP4iFc"},{"n":5,"title":"Second Sight","length":506,"artists":["Hinkstep"],"youtube":"2GQX7DphG_c"},{"n":6,"title":"Out Inner Space","length":540,"artists":["Hinkstep"],"youtube":"EjU4PP26alk"},{"n":7,"title":"Beyond This","length":522,"artists":["Hinkstep"],"youtube":"52tPBHmhe6o"}]'),
  (2, 'The First Steps', 2015, 'album', null, 'https://is1-ssl.mzstatic.com/image/thumb/Music123/v4/57/e8/f5/57e8f501-cea2-de44-863a-cc511d96efc5/859739617580_cover.jpg/250x250bb.jpg', 'https://music.apple.com/us/album/the-first-steps/1515110181', '[{"n":1,"title":"Dance of the Semilanceata","length":525,"artists":["Hinkstep"]},{"n":2,"title":"Beautiful Afterglow","length":661,"artists":["Hinkstep"]},{"n":3,"title":"Three Islands","length":436,"artists":["Hinkstep"]},{"n":4,"title":"Lucid Sky Drops","length":554,"artists":["Hinkstep"],"youtube":"5g4DP61dpxw"},{"n":5,"title":"Field Trip","length":599,"artists":["Hinkstep"]},{"n":6,"title":"Dr Hinkstep","length":446,"artists":["Hinkstep"],"youtube":"7Fha8dI4Jjg"},{"n":7,"title":"Under the Surface","length":604,"artists":["Hinkstep"]},{"n":8,"title":"Divinorum","length":602,"artists":["Hinkstep"]},{"n":9,"title":"Siddih Mysticism","length":646,"artists":["Hinkstep"]},{"n":10,"title":"DjungelTv","length":384,"artists":["Hinkstep"]},{"n":11,"title":"Amanita","length":327,"artists":["Hinkstep"]},{"n":12,"title":"Afghani Gold","length":356,"artists":["Hinkstep"]},{"n":13,"title":"Alice in Spliffyland","length":194,"artists":["Hinkstep"],"youtube":"CSFKnkhFZHo"},{"n":14,"title":"And Then We Took Hands","length":444,"artists":["Hinkstep"]},{"n":15,"title":"Butterfly High","length":802,"artists":["Hinkstep"]},{"n":16,"title":"Dark Cosmic Journey","length":372,"artists":["Hinkstep"],"youtube":"t_fO8LHzTVE"},{"n":17,"title":"Far Away from Me","length":550,"artists":["Hinkstep"]},{"n":18,"title":"Imans Visa","length":612,"artists":["Hinkstep"]},{"n":19,"title":"Jungle Bong","length":411,"artists":["Hinkstep"]},{"n":20,"title":"No Name","length":260,"artists":["Hinkstep"]},{"n":21,"title":"Picture This","length":269,"artists":["Hinkstep"]},{"n":22,"title":"Spaced out Soul","length":512,"artists":["Hinkstep"]},{"n":23,"title":"Deep Jam With Peter","length":270,"artists":["Hinkstep"]},{"n":24,"title":"The Green Valley by the Waterfall","length":522,"artists":["Hinkstep"]},{"n":25,"title":"Two","length":554,"artists":["Hinkstep"]},{"n":26,"title":"Visa Från Flipskogen","length":390,"artists":["Hinkstep"]}]'),
  (3, 'My Forest Queen', 2015, 'album', null, 'https://cdn-images.dzcdn.net/images/cover/2b1204e382079e6a26fa0f71f0f523c0/250x250-000000-80-0-0.jpg', 'https://www.deezer.com/album/10020864', '[{"n":1,"title":"Naranja","length":488,"artists":["Hinkstep"],"youtube":"1ebzF9B0a-E","deezer":"https://www.deezer.com/track/98118078"},{"n":2,"title":"All of You","length":589,"artists":["Hinkstep"],"youtube":"JB75AsCUd6s","deezer":"https://www.deezer.com/track/98118080"},{"n":3,"title":"Dream Again","length":552,"artists":["Hinkstep"],"youtube":"EFCZJ_Too6U","deezer":"https://www.deezer.com/track/98118082"},{"n":4,"title":"Feeling Like a Sunset","length":606,"artists":["Hinkstep"],"youtube":"BDBuyL0meoM","deezer":"https://www.deezer.com/track/98118084"},{"n":5,"title":"Drifting Away","length":371,"artists":["Hinkstep"],"youtube":"IezpcqHjgFI","deezer":"https://www.deezer.com/track/98118086"},{"n":6,"title":"Not Dead Just Forgotten","length":681,"artists":["Hinkstep"],"youtube":"gfGX8AWWBi8","deezer":"https://www.deezer.com/track/98118088"},{"n":7,"title":"Snö","length":367,"artists":["Hinkstep"],"youtube":"Fv5XUSSxb8M","deezer":"https://www.deezer.com/track/98118090"},{"n":8,"title":"My Forest Queen","length":641,"artists":["Hinkstep"],"youtube":"M2oa51lw_aw","deezer":"https://www.deezer.com/track/98118092"},{"n":9,"title":"Serotonin Storm","length":443,"artists":["Hinkstep"],"youtube":"EH-TdLbNUP8","deezer":"https://www.deezer.com/track/98118094"}]'),
  (4, 'Earth In Sky', 2015, 'single', 'Bloodsugar plusquam', 'https://cdn-images.dzcdn.net/images/cover/d3a897fdc3b640abbb57a3bacfc8eed3/250x250-000000-80-0-0.jpg', 'https://www.deezer.com/album/132965892', '[{"n":1,"title":"The Ketamine Blues","length":473,"artists":["Hinkstep"],"youtube":"6_RxdZYyIRU","deezer":"https://www.deezer.com/track/884705252"},{"n":2,"title":"We Come from the Sky","length":539,"artists":["Hinkstep"],"youtube":"ArNttJm3KkQ","deezer":"https://www.deezer.com/track/884705262"}]'),
  (5, 'You and the Sea EP', 2016, 'ep', null, 'https://cdn-images.dzcdn.net/images/cover/39790504f20f2c8f906995c8e1980b54/250x250-000000-80-0-0.jpg', 'https://www.deezer.com/album/12229128', '[{"n":1,"title":"The Hypnotic Aldrig Mer Dub","length":628,"artists":["Hinkstep"],"youtube":"6VkpZOC3teI","deezer":"https://www.deezer.com/track/117777970"},{"n":2,"title":"You and the Sea","length":564,"artists":["Hinkstep"],"youtube":"V-HI0sNbUIs","deezer":"https://www.deezer.com/track/117777972"},{"n":3,"title":"Imans Song","length":440,"artists":["Hinkstep"],"youtube":"QfpYxOCq2Pw","deezer":"https://www.deezer.com/track/117777974"}]'),
  (6, 'A Generation Lost in Space', 2016, 'album', 'Utopic Vision', 'https://is1-ssl.mzstatic.com/image/thumb/Music124/v4/3a/b2/e3/3ab2e3ba-b06a-f0bf-ad17-580bdc84d619/859717988916_cover.jpg/250x250bb.jpg', 'https://music.apple.com/us/album/a-generation-lost-in-space/1141992365', '[{"n":1,"title":"Like a Mirror","length":669,"artists":["Hinkstep"],"youtube":"Zve9Fh7xAr4"},{"n":2,"title":"Within Your Echoes","length":512,"artists":["Hinkstep"],"youtube":"h8_-9n4i1Xc"},{"n":3,"title":"A Little Tree","length":468,"artists":["Hinkstep"],"youtube":"RTnMbWuFuSs"},{"n":4,"title":"Blend in With the Crowd","length":524,"artists":["Hinkstep"],"youtube":"ZcDGKe3LQvs"},{"n":5,"title":"A Generation","length":159,"artists":["Hinkstep"],"youtube":"kAfa7OTMYkg"},{"n":6,"title":"Lost I (feat. Saimiri)","length":391,"artists":["Hinkstep"],"youtube":"X1x0jtY2DCM"},{"n":7,"title":"N Space","length":669,"artists":["Hinkstep"],"youtube":"KF7pLd4IBRY"},{"n":8,"title":"Easily Distracted","length":729,"artists":["Hinkstep"],"youtube":"2IMw0DVyRSU"}]'),
  (7, 'Follow Me Down', 2017, 'ep', 'Utopic Vision', 'https://is1-ssl.mzstatic.com/image/thumb/Music91/v4/16/71/c6/1671c68e-35fb-b227-2edc-a5222b00362b/859720619227_cover.jpg/250x250bb.jpg', 'https://music.apple.com/us/album/follow-me-down-ep/1226177154', '[{"n":1,"title":"Follow Me Down","length":498,"artists":["Hinkstep"],"youtube":"fCoZvfH1yzc"},{"n":2,"title":"Watch It Burn","length":440,"artists":["Hinkstep"],"youtube":"-U1Fesm6UJY"},{"n":3,"title":"Drips","length":656,"artists":["Hinkstep"],"youtube":"Uj95US2Osjk"}]'),
  (8, 'Elven Forest', 2018, 'ep', 'Mystic Sound Records', 'https://cdn-images.dzcdn.net/images/cover/49395acdf22632f4f73457986131dd88/250x250-000000-80-0-0.jpg', 'https://www.deezer.com/album/60127452', '[{"n":1,"title":"Whispering Pines","length":467,"artists":["Hinkstep"],"youtube":"g-QKdf3yj1s","deezer":"https://www.deezer.com/track/479684422"},{"n":2,"title":"Opium (Forest Mix)","length":654,"artists":["Hinkstep"],"youtube":"U9P7Yjz1U38","deezer":"https://www.deezer.com/track/479684432"},{"n":3,"title":"Restless (Forest Mix)","length":455,"artists":["Hinkstep"],"youtube":"p7-O-aItlVQ","deezer":"https://www.deezer.com/track/479684442"},{"n":4,"title":"September Song (Forest Mix)","length":473,"artists":["Hinkstep"],"youtube":"trgy7upTYYE","deezer":"https://www.deezer.com/track/479684452"},{"n":5,"title":"Whispering Pines (Maiia Remix)","length":503,"artists":["Hinkstep"],"youtube":"7bSzZcS3ZRk","deezer":"https://www.deezer.com/track/479684462"},{"n":6,"title":"Opium (Be Jam Remix)","length":547,"artists":["Hinkstep"],"youtube":"3rjBUSUwk6c","deezer":"https://www.deezer.com/track/479684472"}]'),
  (9, 'I Guess My Heart Got Carried Away', 2018, 'ep', null, 'https://is1-ssl.mzstatic.com/image/thumb/Music118/v4/65/76/bf/6576bfe5-c934-52d4-0779-d201e8bed7bd/859729809155_cover.jpg/250x250bb.jpg', 'https://music.apple.com/us/album/i-guess-my-heart-got-carried-away/1445226043', '[{"n":1,"title":"Whispering Pines 2.0","length":469,"artists":["Hinkstep"],"youtube":"gczPUerYoSQ"},{"n":2,"title":"And Then You Smiled","length":592,"artists":["Hinkstep"],"youtube":"25Bm2ztCzRc"},{"n":3,"title":"I Guess My Heart Got Carried Away","length":554,"artists":["Hinkstep"],"youtube":"jTTEKD-BGmY"},{"n":4,"title":"Beacon","length":551,"artists":["Hinkstep"],"youtube":"mHkziEKMHuE"}]'),
  (10, 'And Every Once in a While I''d Sing a Song for You', 2020, 'album', null, 'https://is1-ssl.mzstatic.com/image/thumb/Music113/v4/8a/1e/63/8a1e6336-ba74-ca99-3757-658d0014401f/859739300222_cover.jpg/250x250bb.jpg', 'https://music.apple.com/us/album/and-every-once-in-a-while-id-sing-a-song-for-you/1513806104', '[{"n":1,"title":"Pandeima","length":656,"artists":["Hinkstep"]},{"n":2,"title":"Fade Out","length":564,"artists":["Hinkstep"]},{"n":3,"title":"The Faithful Companion (Hinkstep''s Version)","length":374,"artists":["Hinkstep & Zoungla"]},{"n":4,"title":"Taking off the Days","length":615,"artists":["Hinkstep"],"youtube":"vI_TcpeMHMo"},{"n":5,"title":"And Every Once in a While I''d Sing a Song for You","length":841,"artists":["Hinkstep"]},{"n":6,"title":"Escape","length":445,"artists":["Hinkstep"]},{"n":7,"title":"Calling out Your Name","length":622,"artists":["Hinkstep"],"youtube":"1bZd8Dptf3o"}]'),
  (11, 'B-Sides and Remasters', 2020, 'compilation', null, 'https://is1-ssl.mzstatic.com/image/thumb/Music113/v4/9f/34/d1/9f34d1a4-296e-b104-6985-6311751b996f/859739616965_cover.jpg/250x250bb.jpg', 'https://music.apple.com/us/album/b-sides-and-remasters/1515092792', '[{"n":1,"title":"Naranja (Remastered)","length":487,"artists":["Hinkstep"],"youtube":"1ebzF9B0a-E"},{"n":2,"title":"Sunrise from the Treetops (Alternative Mix)","length":459,"artists":["Hinkstep"]},{"n":3,"title":"Feeling Like a Sunset (Remastered)","length":589,"artists":["Hinkstep"]},{"n":4,"title":"Follow Me Down (Remastered)","length":498,"artists":["Hinkstep"],"youtube":"fCoZvfH1yzc"},{"n":5,"title":"A Little Tree (Remastered)","length":469,"artists":["Hinkstep"],"youtube":"RTnMbWuFuSs"},{"n":6,"title":"My Forest Queen (Remastered)","length":640,"artists":["Hinkstep"],"youtube":"M2oa51lw_aw"},{"n":7,"title":"Dream Again (Remastered)","length":542,"artists":["Hinkstep"],"youtube":"EFCZJ_Too6U"},{"n":8,"title":"Aldrig Mer (Alternative Mix)","length":725,"artists":["Hinkstep"]},{"n":9,"title":"Easily Distracted (Remastered)","length":711,"artists":["Hinkstep"]},{"n":10,"title":"Like a Mirror (Remastered)","length":666,"artists":["Hinkstep"],"youtube":"Zve9Fh7xAr4"},{"n":11,"title":"Not Dead, Just Forgotten (Remastered)","length":701,"artists":["Hinkstep"]},{"n":12,"title":"Serotonin Storm (Remastered)","length":463,"artists":["Hinkstep"]},{"n":13,"title":"Second Sight (Remix)","length":420,"artists":["Hinkstep"]},{"n":14,"title":"So Beautiful so Strange (Remastered)","length":453,"artists":["Hinkstep"],"youtube":"QPU5YNXUopc"},{"n":15,"title":"The Depth","length":261,"artists":["Hinkstep"]},{"n":16,"title":"Under Ytan (Remastered)","length":606,"artists":["Hinkstep"]},{"n":17,"title":"Sleep Again (Remastered)","length":534,"artists":["Hinkstep"],"youtube":"6D3jyjEPlls"},{"n":18,"title":"A Generation Lost in Space (Remastered)","length":1217,"artists":["Hinkstep"]}]'),
  (12, 'A Little Bit of Eternity', 2021, 'ep', null, 'https://cdn-images.dzcdn.net/images/cover/0b715b5801666bb10da95df72449242c/250x250-000000-80-0-0.jpg', 'https://www.deezer.com/album/268212472', '[{"n":1,"title":"A Little Bit of Eternity","length":588,"artists":["Hinkstep"],"youtube":"M1KN7KSv-Xw","deezer":"https://www.deezer.com/track/1532855442"},{"n":2,"title":"Bohemica","length":420,"artists":["Hinkstep"],"youtube":"6wuYg5U36_g","deezer":"https://www.deezer.com/track/1532855452"},{"n":3,"title":"Thunder (Hinkstep Remix)","length":593,"artists":["Hinkstep"],"deezer":"https://www.deezer.com/track/1532855462","youtube":"7lUfV9F-0qU"},{"n":4,"title":"All What We Are","length":592,"artists":["Hinkstep"],"youtube":"ry3vq5p36Io","deezer":"https://www.deezer.com/track/1532855472"}]'),
  (13, 'A Little Tree', 2022, 'single', 'Sunexplosion', 'https://cdn-images.dzcdn.net/images/cover/d7c88dbea0b9294778f2315ecfaf1967/250x250-000000-80-0-0.jpg', 'https://www.deezer.com/album/334741947', '[{"n":1,"title":"A Little Tree (Visual Impact Remix)","length":430,"artists":["Hinkstep"],"youtube":"bkqg137FuEI","deezer":"https://www.deezer.com/track/1820956797"}]'),
  (14, 'Open Heart', 2023, 'album', 'Mystic Sound Records', 'https://cdn-images.dzcdn.net/images/cover/3764c1b7e218a89d0ec8f515fa7e5015/250x250-000000-80-0-0.jpg', 'https://www.deezer.com/album/398035777', '[{"n":1,"title":"Open Heart","length":542,"artists":["Hinkstep"],"youtube":"ujskoYBF2Ms","deezer":"https://www.deezer.com/track/2113787127"},{"n":2,"title":"Chasing The Dragon","length":583,"artists":["Hinkstep"],"youtube":"6UYovrsiKBo","deezer":"https://www.deezer.com/track/2113787137"},{"n":3,"title":"Lucky","length":446,"artists":["Hinkstep"],"youtube":"4LgPkELjR5U","deezer":"https://www.deezer.com/track/2113787147"},{"n":4,"title":"Eyes Goodbye","length":629,"artists":["Hinkstep"],"youtube":"l69lh1Vy3qw","deezer":"https://www.deezer.com/track/2113787157"},{"n":5,"title":"Lucky (Maiia Remix)","length":494,"artists":["Hinkstep"],"youtube":"j_0N-NimM4U","deezer":"https://www.deezer.com/track/2113787167"},{"n":6,"title":"Chasing The Dragon (Chronos Remix)","length":500,"artists":["Hinkstep"],"youtube":"1nz3ROt9t9Q","deezer":"https://www.deezer.com/track/2113787177"},{"n":7,"title":"Eyes Goodbye (Airform Remix)","length":513,"artists":["Hinkstep"],"youtube":"leAB0agub1k","deezer":"https://www.deezer.com/track/2113787187"},{"n":8,"title":"Lucky (Dreaming Cooper Remix)","length":493,"artists":["Hinkstep"],"youtube":"yXlhTDnugiQ","deezer":"https://www.deezer.com/track/2113787197"},{"n":9,"title":"Open Heart (Jeremy''s Aura Remix)","length":672,"artists":["Hinkstep"],"youtube":"7D3zYEmFTFc","deezer":"https://www.deezer.com/track/2113787207"}]')
) as v (position, title, year, type, label, cover, link, tracks)
where exists (select 1 from artist_discography)
  and not exists (select 1 from artist_albums where artist_slug = 'hinkstep');
insert into artist_discography (artist_slug, country, since)
select 'hinkstep', 'Sweden', 2011
where exists (select 1 from artist_discography)
on conflict (artist_slug) do nothing;

-- Silo (Cape Town) and Illusive tuna (Bristol): suggested through the site and added from the panel without tracks.
-- Three key tracks each, from the label's channel or their official YouTube releases.
insert into map_artist_genres (artist_name, genre_id, main)
select 'Silo', 'sapsy', true
where exists (select 1 from map_artist_genres)
  and not exists (select 1 from map_artist_genres where lower(artist_name) = 'silo');
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Silo", "title": "Psilocybe Objective", "year": 2016, "youtube": "MI2kWsqlNFg", "famous": false, "verified": false}]'::jsonb)::text
where genre_id = 'sapsy' and not tracks::jsonb @> '[{"youtube":"MI2kWsqlNFg"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Silo", "title": "Extraction", "year": 2016, "youtube": "aKkITEvNbqY", "famous": false, "verified": false}]'::jsonb)::text
where genre_id = 'sapsy' and not tracks::jsonb @> '[{"youtube":"aKkITEvNbqY"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Silo & Humerous", "title": "Strange Creatures", "year": 2015, "youtube": "ZdrOvkxfHZI", "famous": false, "verified": false}]'::jsonb)::text
where genre_id = 'sapsy' and not tracks::jsonb @> '[{"youtube":"ZdrOvkxfHZI"}]'::jsonb;
insert into artist_albums (artist_slug, position, title, year, type, label, cover, link, tracks)
select 'silo', v.* from (values
  (0, 'New Path', 2014, 'ep', 'IONO MUSIC', 'https://cdn-images.dzcdn.net/images/cover/f3e3d33d2808c0efe8997dbfae394988/250x250-000000-80-0-0.jpg', 'https://www.deezer.com/album/7767522', '[{"n":1,"title":"New Path","length":497,"artists":["Silo","Humerous"],"deezer":"https://www.deezer.com/track/78112066","youtube":"pPpi02rYMl4"},{"n":2,"title":"The Ward","length":442,"artists":["Silo","Humerous"],"deezer":"https://www.deezer.com/track/78112067","youtube":"2AU9FjYFyEI"},{"n":3,"title":"Great Life","length":506,"artists":["Silo","Humerous"],"deezer":"https://www.deezer.com/track/78112068","youtube":"B8qqqBpNph0"}]'),
  (1, 'Strange Creatures', 2015, 'single', 'Nano Records', 'https://cdn-images.dzcdn.net/images/cover/af16f8ad7d2a1f054c0e6a1108faf208/250x250-000000-80-0-0.jpg', 'https://www.deezer.com/album/10625828', '[{"n":1,"title":"Power Cut","length":562,"artists":["Silo","Humerous"],"deezer":"https://www.deezer.com/track/102303058","youtube":"MRNY1ldgwpE"},{"n":2,"title":"Strange Creatures","length":489,"artists":["Silo","Humerous"],"deezer":"https://www.deezer.com/track/102303060","youtube":"ZdrOvkxfHZI"}]'),
  (2, 'Extraction', 2016, 'ep', 'Nano Records', 'https://cdn-images.dzcdn.net/images/cover/ac214e651d0bbda7d97844221775ca34/250x250-000000-80-0-0.jpg', 'https://www.deezer.com/album/13969652', '[{"n":1,"title":"Psilocybe Objective","length":455,"artists":["Silo"],"deezer":"https://www.deezer.com/track/131514312","youtube":"MI2kWsqlNFg"},{"n":2,"title":"Extraction","length":473,"artists":["Silo"],"deezer":"https://www.deezer.com/track/131514314","youtube":"aKkITEvNbqY"}]')
) as v (position, title, year, type, label, cover, link, tracks)
where exists (select 1 from artist_discography)
  and not exists (select 1 from artist_albums where artist_slug = 'silo');
insert into artist_discography (artist_slug, country, since)
select 'silo', 'South Africa', 2014
where exists (select 1 from artist_discography)
on conflict (artist_slug) do nothing;
insert into map_artist_genres (artist_name, genre_id, main)
select 'Illusive tuna', 'psydub', true
where exists (select 1 from map_artist_genres)
  and not exists (select 1 from map_artist_genres where lower(artist_name) = 'illusive tuna');
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Illusive tuna", "title": "Where''s My Moresbi?", "year": 2021, "youtube": "lWLL7CLbuW8", "famous": false, "verified": false}]'::jsonb)::text
where genre_id = 'psydub' and not tracks::jsonb @> '[{"youtube":"lWLL7CLbuW8"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Illusive tuna", "title": "Fermi Paradox", "year": 2021, "youtube": "TFkjywVtQXI", "famous": false, "verified": false}]'::jsonb)::text
where genre_id = 'psydub' and not tracks::jsonb @> '[{"youtube":"TFkjywVtQXI"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Illusive tuna", "title": "Obvious Haddock", "year": 2022, "youtube": "ZtR0xQrdPLk", "famous": false, "verified": false}]'::jsonb)::text
where genre_id = 'psydub' and not tracks::jsonb @> '[{"youtube":"ZtR0xQrdPLk"}]'::jsonb;
insert into artist_albums (artist_slug, position, title, year, type, label, cover, link, tracks)
select 'illusive-tuna', v.* from (values
  (0, 'Dubmarine', 2018, 'ep', 'Triple Drop Productions', 'https://cdn-images.dzcdn.net/images/cover/447e789ef085ae4a550630a06bb3773d/250x250-000000-80-0-0.jpg', 'https://www.deezer.com/album/346165357', '[{"n":1,"title":"Low Frequency Ocelot","length":502,"artists":["Illusive Tuna"],"deezer":"https://www.deezer.com/track/1865482977","youtube":"S6T1UyNObko"},{"n":2,"title":"Extraharmonium","length":494,"artists":["Illusive Tuna"],"deezer":"https://www.deezer.com/track/1865482987","youtube":"WMdcdsc98mE"},{"n":3,"title":"Major Dub","length":276,"artists":["Illusive Tuna"],"deezer":"https://www.deezer.com/track/1865482997","youtube":"oEQLJyAMkqY"},{"n":4,"title":"Tutti Shanti","length":394,"artists":["Illusive Tuna"],"deezer":"https://www.deezer.com/track/1865483007","youtube":"swQ2WyTsifA"},{"n":5,"title":"Quantum Dot","length":464,"artists":["Illusive Tuna"],"deezer":"https://www.deezer.com/track/1865483017","youtube":"l4wWKqAxWz4"}]'),
  (1, 'Stelliferous Era', 2021, 'album', 'Shanti Planti', 'https://cdn-images.dzcdn.net/images/cover/86a1992ab2f969670b9f636e6afa5f34/250x250-000000-80-0-0.jpg', 'https://www.deezer.com/album/240162402', '[{"n":1,"title":"Where’s My Moresbi?","length":513,"artists":["Illusive Tuna"],"deezer":"https://www.deezer.com/track/1416378252","youtube":"lWLL7CLbuW8"},{"n":2,"title":"Shepherd of Random","length":400,"artists":["Illusive Tuna"],"deezer":"https://www.deezer.com/track/1416378262","youtube":"LrTBPSZPd6E"},{"n":3,"title":"Rhythmic Excursion","length":453,"artists":["Illusive Tuna"],"deezer":"https://www.deezer.com/track/1416378272","youtube":"JN_O5yAbDGc"},{"n":4,"title":"Return to Your Machines","length":362,"artists":["Illusive Tuna"],"deezer":"https://www.deezer.com/track/1416378282","youtube":"twj58fDvX64"},{"n":5,"title":"Fermi Paradox","length":455,"artists":["Illusive Tuna"],"deezer":"https://www.deezer.com/track/1416378292","youtube":"TFkjywVtQXI"},{"n":6,"title":"Flowstate Bounce","length":519,"artists":["Illusive Tuna"],"deezer":"https://www.deezer.com/track/1416378302","youtube":"TWjehvTkgeg"}]')
) as v (position, title, year, type, label, cover, link, tracks)
where exists (select 1 from artist_discography)
  and not exists (select 1 from artist_albums where artist_slug = 'illusive-tuna');
insert into artist_discography (artist_slug, country, since)
select 'illusive-tuna', 'UK', 2018
where exists (select 1 from artist_discography)
on conflict (artist_slug) do nothing;

-- Imba (Nikola Petrovic, Serbia, neo-goa): the releases of other artists called Imba, whom Deezer keeps on one page, go
-- away, and his own smaller releases (Discogs, artist 1509721) come in. He has been producing since 2008.
delete from artist_albums where artist_slug = 'imba' and title in ('Team Play', 'Versatile', 'Brought Into Focus EP',
  'Supernova', 'Entrance', 'The Other Side', 'The Other Side (Instrumental)', 'Algo nuevo', 'Impossible Astronaut');
update artist_albums set position = 1 where artist_slug = 'imba' and title = 'First Encounter';
update artist_albums set position = 4 where artist_slug = 'imba' and title = 'Liberation';
insert into artist_albums (artist_slug, position, title, year, type, label, cover, link, tracks)
select 'imba', v.* from (values
  (0, 'Impossible Astronaut', 2016, 'ep', 'Neogoa Records', 'https://mapofpsy.com/album-covers/imba-impossible-astronaut.webp', 'https://neogoarecords.bandcamp.com/album/impossible-astronaut', '[{"n":1,"title":"Klaki On Acid","length":632,"artists":["Imba"],"youtube":"xg2NECpc3oA"},{"n":2,"title":"Impossible Astronaut","length":589,"artists":["Imba"],"youtube":"EdGZ9y5smSc"},{"n":3,"title":"Chloë''s Thing","length":565,"artists":["Imba"],"youtube":"YoUOD3KzBDE"},{"n":4,"title":"Unknown Vibrations","length":583,"artists":["Imba","Phargua"],"youtube":"tPjWnhK9Itc"},{"n":5,"title":"Omega Centaurus (Imba Remix)","length":761,"artists":["Dimension 5"],"youtube":"KlYIR3Q7CdA"}]'),
  (2, 'Chloë''s Thing (2017 Live Mix)', 2017, 'single', null, null, 'https://www.youtube.com/watch?v=Piq75wQpnHI', '[{"n":1,"title":"Chloë''s Thing (2017 Live Mix)","length":564,"artists":["Imba"],"youtube":"Piq75wQpnHI"}]'),
  (3, 'Golden Times EP', 2017, 'ep', 'Spacedock Records', null, 'https://www.youtube.com/watch?v=A2bQwLd2a2s', '[{"n":1,"title":"Golden Times","length":577,"artists":["Imba","Proxeeus"],"youtube":"uWQWiugXhSo"},{"n":2,"title":"Festival Season","length":501,"artists":["Imba"],"youtube":"6tuCFw-ROzY"}]')
) as v (position, title, year, type, label, cover, link, tracks)
where exists (select 1 from artist_discography)
  and not exists (select 1 from artist_albums a where a.artist_slug = 'imba' and a.title = v.title);
update artist_discography set since = 2008 where artist_slug = 'imba' and since in (2011, 2016);

-- The same mix-up on other artists' pages: rap, metal, rock and pop releases by other artists of the same name.
delete from artist_albums where (artist_slug, title) in (values
  ('archaic', 'How Much Blood Would You Shed to Stay Alive?'),
  ('archaic', 'Singles'),
  ('archaic', 'Immanuel'),
  ('archaic', 'Twilight'),
  ('archaic', 'The Endgame Protocol'),
  ('archaic', 'Time has Come to Envy the Dead'),
  ('archaic', 'YN2K'),
  ('archaic', 'Move It'),
  ('arjuna', 'Rocket Fuel To Sing Me To Sleep'),
  ('cosmosis', 'ENSANGRENTANDO EL MUNDO'),
  ('eskimo', 'Felicidade Interna Bruta'),
  ('eskimo', 'Utica'),
  ('eskimo', 'F.I.B. (Instrumental)'),
  ('eskimo', 'In Grams We Trust'),
  ('eskimo', 'Hans'),
  ('eskimo', 'Threads of Being'),
  ('eskimo', 'Roads'),
  ('eskimo', 'SUPEREROI'),
  ('eskimo', 'Danke'),
  ('etnica', 'Etnica'),
  ('etnica', 'Redencion'),
  ('etnica', 'Medieval Celtic'),
  ('grouch', 'Headman of the Desert'),
  ('grouch', 'A CONSTANT WAR ON YOUR MIND'),
  ('liquid-stranger', 'Hypnotische Ambientmusik - 50 Wellness Musik, Meditationsmusik und Entspannungsmusik für Zen, Spa, Yoga und Chill'),
  ('nibiru', 'Panspermia'),
  ('nibiru', 'Rajando Histórias'),
  ('nibiru', 'Anamorphosis'),
  ('nibiru', 'H Y P Ó S T A S I S'),
  ('phuture', 'Past, Present, Future'),
  ('plankton', 'MEANWHILE, DOWNSTAIRS'),
  ('plankton', 'Helga Plankensteiner & Plankton'),
  ('plankton', 'IN BALIA DELLE ONDE'),
  ('plankton', 'Earth in Flames'),
  ('render', 'Lo Mejor'),
  ('render', 'Render'),
  ('render', 'Castles'),
  ('render', 'Babel'),
  ('render', 'FAST EXP'),
  ('render', 'Gecenin Yankıları'),
  ('render', 'StreetWalker'),
  ('render', 'HEATLINE'),
  ('total-eclipse', 'Spellcaster'),
  ('total-eclipse', 'Ashes of Eden'),
  ('total-eclipse', 'Guardians of Metal'),
  ('total-eclipse', 'Total E-P'),
  ('total-eclipse', 'Total Eclipse'),
  ('vibrasphere', 'Dembow Perreo')
);
-- Their first years came from those releases too
update artist_discography set since = 2023 where artist_slug = 'nibiru' and since = 2020;
update artist_discography set since = 2016 where artist_slug = 'render' and since = 2013;

-- Plankton (psycore, Anomalistic / Voodoo Hoodoo) and Nibiru (hi-tech, Speeding Records): four more releases by a minimal
-- techno act and a Swiss band called Plankton, and two by another Nibiru.
delete from artist_albums where (artist_slug, title) in (values
  ('plankton', 'Geek ep'), ('plankton', 'Edding'), ('plankton', 'Wharton ep'), ('plankton', 'Boule'),
  ('nibiru', 'The Alley of Angels'), ('nibiru', 'The Great Cosmic Initiation')
);
update artist_discography set since = 2018 where artist_slug = 'plankton' and since = 2011;

-- Jungle Festival, from jungleisland.rs: links and logo, unless its page was already filled in; Kindzadza played in 2026
insert into festival_profiles (festival_id, website_url, ticket_url, instagram_url, logo_url, updated_at)
select 'jungle', 'https://jungleisland.rs/en', 'https://jungleisland.rs/en/tickets', 'https://www.instagram.com/jungle.island/',
  'https://mapofpsy.com/festival-logos/jungle.webp', now()
where exists (select 1 from map_artist_genres)
on conflict (festival_id) do nothing;
insert into artist_festivals (artist_slug, position, name, year)
select 'kindzadza', max(position) + 1, 'Jungle Festival', 2026 from artist_festivals where artist_slug = 'kindzadza'
having count(*) > 0 and count(*) filter (where name = 'Jungle Festival' and year = 2026) = 0;
