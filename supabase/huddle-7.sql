-- Huddle build 7: My Days (each person's own schedule, private to them)
-- weekly: {"0": ["am","pm","eve"], ...} = parts of each weekday (0 = Sunday) they're usually busy
-- days:   {"2026-12-19": "free" | "busy"} = days they set by hand (override the usual week)
create table if not exists huddle_schedules (
  person_id text primary key references huddle_people(id) on delete cascade,
  weekly jsonb not null default '{}'::jsonb,
  days jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);
alter table huddle_schedules enable row level security;
