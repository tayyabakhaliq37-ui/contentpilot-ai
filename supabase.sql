-- Run once in Supabase: SQL Editor > New query > paste > Run
create table if not exists posts (date text primary key, data jsonb not null, created_at timestamptz default now());
create table if not exists state (id int primary key, data jsonb not null, updated_at timestamptz default now());
alter table posts enable row level security;
alter table state enable row level security;
-- No public policies: only the server (service key) can read or write.
