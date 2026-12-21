-- The part of the day each guest will join for, picked with the time slider (8am to 6pm).
-- Empty when the answer is "no".
alter table public.rsvps
  add column join_from time check (join_from between '08:00' and '18:00'),
  add column join_until time check (join_until between '08:00' and '18:00'),
  add constraint rsvps_join_order check (join_from is null or join_until is null or join_from < join_until);
