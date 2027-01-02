create table if not exists public.me_projects(owner uuid not null references auth.users(id) on delete cascade,name text not null,payload jsonb not null,updated_at timestamptz not null default now(),primary key(owner,name));
alter table public.me_projects enable row level security;
revoke all on public.me_projects from anon,authenticated;
grant select,insert,update on public.me_projects to authenticated;
drop policy if exists own_me on public.me_projects;
create policy own_me on public.me_projects for all to authenticated using(owner=auth.uid()) with check(owner=auth.uid());
