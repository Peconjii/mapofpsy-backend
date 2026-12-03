-- Twilight: RENDER, Braincell & Siloka – Kill Bills (Sangoma Records, 2024), drop at 2:43
update map_genre_content
set tracks = (tracks::jsonb || '[{"artist":"RENDER, Braincell & Siloka","title":"Kill Bills","year":2024,"youtube":"UiO5703oitY","famous":false,"verified":false,"drop":163}]'::jsonb)::text
where genre_id = 'twilight' and not tracks::jsonb @> '[{"youtube":"UiO5703oitY"}]'::jsonb;
