-- RSVPs for the birthday walk page.
-- Guests (anon) can add an RSVP and read the list; nobody can edit or delete from the site.
create table public.rsvps (
  id bigint generated always as identity primary key,
  name text not null check (char_length(btrim(name)) between 1 and 60),
  -- yes = "Let's walk", maybe = "Maybe", no = "No"
  going text not null check (going in ('yes', 'maybe', 'no')),
  created_at timestamptz not null default now()
);

alter table public.rsvps enable row level security;

create policy "Anyone can read RSVPs"
  on public.rsvps for select
  to anon, authenticated
  using (true);

create policy "Anyone can add an RSVP"
  on public.rsvps for insert
  to anon, authenticated
  with check (true);

grant select, insert on public.rsvps to anon, authenticated;
