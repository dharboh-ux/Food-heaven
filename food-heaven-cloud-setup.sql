-- Food Heaven v4.0: run once in the Supabase SQL Editor.
-- Separate from Athlete OS; no changes to its tables or existing accounts.
begin;
create table if not exists public.food_heaven_cookbooks (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null check (jsonb_typeof(data) = 'object'),
  revision integer not null default 1 check (revision > 0)
);
alter table public.food_heaven_cookbooks enable row level security;
revoke all on public.food_heaven_cookbooks from public, anon, authenticated;
grant select, insert, update on public.food_heaven_cookbooks to authenticated;
drop policy if exists food_heaven_select_own on public.food_heaven_cookbooks;
create policy food_heaven_select_own on public.food_heaven_cookbooks for select to authenticated using ((select auth.uid()) = user_id);
drop policy if exists food_heaven_insert_own on public.food_heaven_cookbooks;
create policy food_heaven_insert_own on public.food_heaven_cookbooks for insert to authenticated with check ((select auth.uid()) = user_id);
drop policy if exists food_heaven_update_own on public.food_heaven_cookbooks;
create policy food_heaven_update_own on public.food_heaven_cookbooks for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
commit;
