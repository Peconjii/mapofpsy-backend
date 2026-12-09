-- One favorite and one review per user and event. The code checked first and saved after, so a quick double click
-- could save two rows, and removing the favorite then failed. Keep the first favorite and the newest review.
delete from favorites f
using favorites older
where older.user_id = f.user_id and older.event_id = f.event_id and older.id < f.id;

delete from reviews r
using reviews newer
where newer.user_id = r.user_id and newer.event_id = r.event_id
  and (coalesce(newer.updated_at, newer.created_at), newer.id) > (coalesce(r.updated_at, r.created_at), r.id);

create unique index if not exists uk_favorites_user_event on favorites (user_id, event_id);
create unique index if not exists uk_reviews_user_event on reviews (user_id, event_id);
