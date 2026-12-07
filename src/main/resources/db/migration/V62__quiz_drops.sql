-- Drops for the quiz: the drop scraper's sure suggestions (2026-12-07), only where a track has no drop yet,
-- so drops set in Admin -> Galaxy stay. Two Symphonix videos that were removed get the official ones.

-- Symphonix SzPveVcumJo -> BRtmJQQpYWg
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'SzPveVcumJo' then e || '{"youtube": "BRtmJQQpYWg", "drop": 241}'::jsonb else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'psytechno';
-- Symphonix vfu1HxSe19Y -> cSpAHFC6-MI
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'vfu1HxSe19Y' then e || '{"youtube": "cSpAHFC6-MI", "drop": 115}'::jsonb else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'psytechno';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'UE-7wg05Pfs' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '310') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'acidhouse';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'yhawLCivQnw' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '323') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'acidhouse';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = '0LarcGPgc_Y' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '256') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'dark';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = '1sn7Uh8qqlI' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '158') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'dark';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'ROXmDzKmBwA' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '299') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'dark';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'c6ooyxngyhk' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '204') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'dark';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'cdvD9oiJ1C4' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '381') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'dark';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'j0Dz5D5I-AU' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '292') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'dark';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'pkDl5tIogYs' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '251') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'dark';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'RkhGpazWd-c' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '267') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'darkprog';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'OeDypvYE5SM' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '351') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'detroit';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'nB_l9HMzHpM' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '353') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'detroit';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'r40vMG7TlG0' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '258') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'ebm';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = '2wKfcszagY4' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '163') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'experimental';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'EGwjcAruy0c' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '380') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'experimental';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'EkYrC-7BwFA' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '473') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'experimental';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'GGPjLrgdz84' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '327') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'experimental';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'Hx8p2bAeN3Q' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '359') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'experimental';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'JDyOyC4X76A' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '346') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'experimental';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'PhNYCfC5eZU' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '152') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'experimental';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'bbMnaQEL-_4' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '579') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'experimental';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'cDPJHy5_o_4' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '249') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'experimental';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'lza9Tdy4Mb4' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '758') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'experimental';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'qfkRJFKqCdo' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '212') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'experimental';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'wVHFjV2ZLm0' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '369') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'experimental';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = '-2mqSjm-lJw' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '332') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'forest';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = '11hxsfZZkMM' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '209') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'forest';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'BPmsojuRcTs' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '250') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'forest';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'PFbdf1DdKug' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '276') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'forest';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'QXtpe0RmZ9g' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '252') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'forest';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'Rr21tsGqb2A' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '298') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'forest';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'VNgKdfbpMBg' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '277') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'forest';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'VaHpHEntY1I' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '243') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'forest';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'nurjqy-vbYQ' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '248') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'forest';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'tau2KUSnFWM' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '278') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'forest';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'yIDR21kQ60c' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '226') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'forest';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = '4eQCoQwUMho' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '318') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'frankfurt';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'UuSZGke8fYI' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '157') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'frankfurt';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'aPhUF7s4YIs' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '319') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'frankfurt';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = '8SJRcXXGRp8' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '365') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'fullon';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'DdRziw-LnP4' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '378') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'fullon';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'Ng317420V3k' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '300') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'fullon';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'VsPLkWFNIWs' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '376') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'fullon';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'aucFJbVNzvc' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '282') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'fullon';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'cSoS-2zLmtY' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '280') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'fullon';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'eJhhNo_VSs4' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '339') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'fullon';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'fGw-YHflKKI' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '398') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'fullon';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'nssByqNiKGQ' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '294') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'fullon';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'qr4QuTp3DYo' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '318') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'fullon';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'teQ4NAPHc3w' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '341') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'fullon';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'uBWwPy8Xm-Q' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '260') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'fullon';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = '1YT1Ib0iR8E' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '335') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'goa';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = '1oIjor_abc4' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '265') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'goa';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'L_xp19Vy6Fs' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '386') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'goa';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'OFeenJz5Wl0' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '306') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'goa';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'XUO3aRzkUPQ' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '368') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'goa';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'Y4FQIub5nfs' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '315') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'goa';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'Z2-XeKSaKtU' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '302') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'goa';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = '_Dazjxb0Q7c' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '358') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'goa';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'hJk6d7WCSS0' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '256') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'goa';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'qHS0LAvCVZs' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '337') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'goa';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = '62x8W1wjO20' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '86') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'hitech';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = '93cjUCR7N8Q' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '127') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'hitech';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = '9J1D3xJWPtI' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '318') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'hitech';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'HnB7MjBJF5Q' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '259') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'hitech';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'K55s0uv16WQ' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '115') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'hitech';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'NLXOBbN8uiA' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '169') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'hitech';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'TG20xWeBKTo' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '260') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'hitech';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'rDSQdzHPXfU' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '277') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'hitech';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 's9NclSGR5mA' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '263') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'hitech';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'joX9fJMCzAo' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '81') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'mainstream';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'mrUP6QG3Ymg' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '213') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'mainstream';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = '1TYoK_SovT0' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '441') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'morning';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = '7Rvin2Rvl78' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '252') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'morning';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'CQ8WNrkSTWE' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '217') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'morning';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'DBtQfsw_0Sc' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '325') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'morning';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'eGrp-Yv9Zi0' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '335') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'morning';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'edwn782fYYo' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '299') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'morning';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'fRI74MzpUtk' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '198') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'morning';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'hyhTJ-XBTHc' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '336') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'morning';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'iqIv0b-vm1c' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '293') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'morning';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = '6Dbo7o0MRsM' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '332') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'neogoa';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = '6bCQpf_HHHs' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '450') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'neogoa';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'COyFCsV0KFQ' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '486') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'neogoa';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'Ym9es8hLaQQ' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '195') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'neogoa';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'Zk6I7zkY-iI' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '338') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'neogoa';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'cGBK2NHprek' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '374') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'neogoa';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'ub7AqdF4fDo' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '325') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'neogoa';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'Ru3LWCq8-A4' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '223') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'newbeat';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'mI8TmJz6nzI' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '234') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'newbeat';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'C8qnzHCsXpI' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '213') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'night';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'SOqtfjAYyrA' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '392') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'night';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = '44ldOumF2wQ' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '292') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'oldschool';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'gs5FV7XAvZY' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '234') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'oldschool';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = '0WVlKqgR3sM' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '321') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'prog';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'ADmoGojHfuo' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '156') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'prog';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'DnAV5Dlb_6k' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '362') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'prog';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'E98hEss7owA' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '224') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'prog';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'GVfiMy0hN70' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '306') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'prog';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'ItD3Mzhv4Ho' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '280') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'prog';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'KH3_iE3DvYE' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '431') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'prog';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'KZYgjfwAylU' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '251') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'prog';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'PFctHucIQGI' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '173') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'prog';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'Qex-6joqrUI' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '355') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'prog';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'SIbXRFVXgYQ' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '258') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'prog';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'UtmnvV6U2H8' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '1257') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'prog';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = '_pvoji-jrOg' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '294') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'prog';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'gPEoMqhnJPc' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '175') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'prog';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'i-pH38Qqm64' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '290') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'prog';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'oQOBWASeFLw' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '356') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'prog';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'v-07RKw77IQ' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '357') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'prog';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = '-o-gCOSrJnI' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '396') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'psy';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = '4HChZX-j6_k' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '216') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'psy';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = '5rXVRpWhuhk' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '497') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'psy';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'KYRGHBd__CI' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '160') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'psy';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'TKQDiJLLa1w' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '411') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'psy';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'v6ydjYjii00' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '434') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'psy';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'yQaVvu1QlYI' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '271') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'psy';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'yS256e8aZcI' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '3867') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'psy';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'ybv6neDBUh0' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '140') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'psybass';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = '5HzZ3zMLQHI' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '193') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'psybient';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'GzEYBHmfQjU' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '348') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'psybient';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'H6gBP05Ia0Y' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '471') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'psybient';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'anIHBN8VGNc' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '129') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'psybient';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'wnf-aFAzuWs' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '254') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'psybient';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'hharBE3u8Us' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '284') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'psybreaks';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = '0WexJ2srCtw' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '533') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'psycore';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'IKva6UuGjQ0' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '278') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'psycore';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'u_YQXquDrPA' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '217') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'psycore';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'xJICjc65unQ' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '146') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'psycore';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'Is5C09D6Xa4' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '213') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'psydub';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'XmyyB2oObo0' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '381') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'psydub';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = '4K6cvc27_CE' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '192') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'psyrock';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'adV8-_hgL4g' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '122') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'psyrock';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'gyjBBUZ5cwE' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '711') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'psyrock';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'tmGpr-BMDt8' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '245') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'psystep';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'LeWIUWBLs84' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '305') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'psytechno';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'qXnIXrKMNww' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '336') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'psytechno';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = '3kJbksABxvc' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '466') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'psyworld';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'eMrxX3rqmVo' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '300') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'psyworld';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'DMjs7mxl5wk' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '345') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'sapsy';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'iCpvaB_EqMs' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '43') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'sapsy';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'gYVAUK4UE6Y' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '107') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'swedish';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'uhY4-6nAZ2k' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '402') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'swedish';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'vEyzKoMTyts' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '115') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'swedish';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = '8z8BKKZUHG8' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '196') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'twilight';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'PzKrKYclNLE' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '273') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'twilight';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'llSabs8aZxc' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '286') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'twilight';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'J3pU5Xc2jMY' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '294') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'zenon';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'ZLu0RTr18oU' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '347') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'zenon';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'x4P7J6LXyBg' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '347') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'zenon';
update map_genre_content set tracks = (select jsonb_agg(case when e->>'youtube' = 'zOUfOnhNcRU' and coalesce(e->>'drop', '') = '' then jsonb_set(e, '{drop}', '340') else e end order by i)
  from jsonb_array_elements(tracks::jsonb) with ordinality t(e, i))::text
where genre_id = 'zenon';
