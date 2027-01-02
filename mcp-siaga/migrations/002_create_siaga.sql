create table if not exists siaga (
  id text primary key,
  payload jsonb not null,
  updated_at timestamptz not null default now()
);
