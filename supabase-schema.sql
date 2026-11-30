-- Focus90 AI: esquema de backup pessoal no Supabase.
-- Execute uma vez no SQL Editor do seu projeto.
create table if not exists public.focus90_snapshots (
  user_id uuid primary key references auth.users(id) on delete cascade,
  payload jsonb not null check (jsonb_typeof(payload) = 'object'),
  updated_at timestamptz not null default now()
);
alter table public.focus90_snapshots enable row level security;
revoke all on public.focus90_snapshots from anon;
grant select, insert, update on public.focus90_snapshots to authenticated;
drop policy if exists focus90_read_own on public.focus90_snapshots;
create policy focus90_read_own on public.focus90_snapshots for select to authenticated
  using ((select auth.uid()) = user_id);
drop policy if exists focus90_insert_own on public.focus90_snapshots;
create policy focus90_insert_own on public.focus90_snapshots for insert to authenticated
  with check ((select auth.uid()) = user_id);
drop policy if exists focus90_update_own on public.focus90_snapshots;
create policy focus90_update_own on public.focus90_snapshots for update to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);
