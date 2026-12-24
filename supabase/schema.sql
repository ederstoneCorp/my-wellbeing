-- LIFEOS private per-user data store.
-- Run this file in Supabase SQL Editor before enabling cloud sync.

create table if not exists public.lifeos_user_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  payload jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.lifeos_user_data enable row level security;

drop policy if exists "Users can read their own LIFEOS data" on public.lifeos_user_data;
create policy "Users can read their own LIFEOS data"
  on public.lifeos_user_data for select
  using (auth.uid() = user_id);

drop policy if exists "Users can insert their own LIFEOS data" on public.lifeos_user_data;
create policy "Users can insert their own LIFEOS data"
  on public.lifeos_user_data for insert
  with check (auth.uid() = user_id);

drop policy if exists "Users can update their own LIFEOS data" on public.lifeos_user_data;
create policy "Users can update their own LIFEOS data"
  on public.lifeos_user_data for update
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

grant select, insert, update on public.lifeos_user_data to authenticated;