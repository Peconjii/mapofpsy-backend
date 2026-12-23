-- Asura vs. Aes Dana "Elie" is goa (released on Suntrip Records), not psybient: move it from the psybient key tracks to neo-goa.
update map_genre_content set tracks = (
    select coalesce(jsonb_agg(t), '[]'::jsonb) from jsonb_array_elements(tracks::jsonb) t where t->>'youtube' <> 'jkVC7p_3DGw'
)::text
where genre_id = 'psybient' and tracks::jsonb @> '[{"youtube":"jkVC7p_3DGw"}]'::jsonb;
update map_genre_content set tracks = (tracks::jsonb || '[{"artist": "Asura vs. Aes Dana", "title": "Elie", "youtube": "jkVC7p_3DGw", "famous": false, "verified": false, "drop": 313}]'::jsonb)::text
where genre_id = 'neogoa' and not tracks::jsonb @> '[{"youtube":"jkVC7p_3DGw"}]'::jsonb;
