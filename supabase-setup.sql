-- Run this once: Supabase, SQL Editor, New query, paste, Run.
create table if not exists public.ect_state (
  id text primary key,
  v bigint not null default 1,
  t timestamptz not null default now(),
  updated_by text not null default '',
  d text not null default ''
);
alter table public.ect_state enable row level security;
drop policy if exists "ect read" on public.ect_state;
drop policy if exists "ect insert" on public.ect_state;
drop policy if exists "ect update" on public.ect_state;
create policy "ect read" on public.ect_state for select to anon using (true);
create policy "ect insert" on public.ect_state for insert to anon with check (true);
create policy "ect update" on public.ect_state for update to anon using (true) with check (true);
grant usage on schema public to anon;
grant select, insert, update on public.ect_state to anon;
