-- Huddle build 5: pick-from-a-range dates, generated event pictures, uploaded cover photos
alter table huddle_events add column if not exists range_start date;
alter table huddle_events add column if not exists range_end date;
alter table huddle_events add column if not exists art_key text;

create table if not exists huddle_event_covers (
  event_id uuid primary key references huddle_events(id) on delete cascade,
  data text not null,
  updated_at timestamptz not null default now()
);
alter table huddle_event_covers enable row level security;

-- Register Huddle in the brain's app catalog
insert into brain_apps (slug, name, sector, url, status, owns, tables, feed, note, updated_at) values
  ('huddle', 'Huddle', 'sec-personal', 'https://huddle.zerogee.dev', 'live',
   array['Family events','RSVPs','Date and time votes','Event chat','Bring lists','Family roster and PINs'],
   array['huddle_people','huddle_name_overrides','huddle_dependents','huddle_sessions','huddle_events','huddle_invites','huddle_rsvps','huddle_date_options','huddle_votes','huddle_messages','huddle_settings','huddle_avatars','huddle_proposals','huddle_proposal_votes','huddle_bring_items','huddle_event_covers'],
   '/cal/<token>.ics (per-person calendar feed)',
   'Family get-together planner for Dad''s side (huddle-5). Roster stays in Huddle: logins with PINs, not brain people.', now())
on conflict (slug) do update set name = excluded.name, sector = excluded.sector, url = excluded.url, status = excluded.status,
  owns = excluded.owns, tables = excluded.tables, feed = excluded.feed, note = excluded.note, updated_at = now();
