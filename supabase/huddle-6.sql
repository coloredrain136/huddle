-- Huddle build 6: When2Meet-style time grid on Date Range events
alter table huddle_events add column if not exists grid_start smallint;
alter table huddle_events add column if not exists grid_end smallint;

-- One row per person per event: the hour slots they're free, as ["2026-12-19@18", ...]
create table if not exists huddle_avail (
  event_id uuid not null references huddle_events(id) on delete cascade,
  person_id text not null references huddle_people(id) on delete cascade,
  slots jsonb not null default '[]'::jsonb,
  updated_at timestamptz not null default now(),
  primary key (event_id, person_id)
);
alter table huddle_avail enable row level security;
