create table if not exists public.records (id uuid primary key default gen_random_uuid(), owner uuid not null references auth.users(id) on delete cascade, kind text not null check(kind in ('project','bq','bbs','earth','rate')), project text not null default '', name text not null, category text not null, unit text not null, quantity numeric not null check(quantity>=0), rate numeric not null check(rate>=0), details jsonb not null default '{}', created_at timestamptz not null default now());
alter table public.records enable row level security;
revoke all on public.records from anon, authenticated;
grant select,insert,delete on public.records to authenticated;
create policy own_select on public.records for select to authenticated using (owner=auth.uid());
create policy own_insert on public.records for insert to authenticated with check (owner=auth.uid());
create policy own_delete on public.records for delete to authenticated using (owner=auth.uid());
create schema if not exists private;
create table if not exists private.ai_quota (owner uuid references auth.users(id) on delete cascade, day date not null, calls integer not null default 0, primary key(owner,day));
create or replace function public.claim_ai_request() returns void language plpgsql security definer set search_path='' as $$
declare n integer;
begin
if auth.uid() is null then raise exception 'Unauthorized'; end if;
insert into private.ai_quota(owner,day,calls) values(auth.uid(),current_date,1) on conflict(owner,day) do update set calls=private.ai_quota.calls+1 where private.ai_quota.calls<3 returning calls into n;
if n is null then raise exception 'Quota exceeded'; end if;
end; $$;
revoke all on function public.claim_ai_request() from public,anon;
grant execute on function public.claim_ai_request() to authenticated;
