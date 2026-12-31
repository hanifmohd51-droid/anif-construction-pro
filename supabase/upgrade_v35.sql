create table if not exists public.workspace_snapshots (owner uuid primary key references auth.users(id) on delete cascade, payload jsonb not null, updated_at timestamptz not null default now());
alter table public.workspace_snapshots enable row level security;
revoke all on public.workspace_snapshots from anon, authenticated;
grant select, insert, update on public.workspace_snapshots to authenticated;
drop policy if exists own_snapshot on public.workspace_snapshots;
create policy own_snapshot on public.workspace_snapshots for all to authenticated using (owner=auth.uid()) with check (owner=auth.uid());
