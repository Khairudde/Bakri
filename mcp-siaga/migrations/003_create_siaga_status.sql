create table if not exists siaga_status (
  id text primary key,
  putaran integer not null default 0,
  galat text,
  updated_at timestamptz not null default now()
);
