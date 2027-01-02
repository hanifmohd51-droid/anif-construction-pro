create table if not exists public.erp_records(id uuid primary key default gen_random_uuid(), owner uuid not null default auth.uid() references auth.users(id) on delete cascade, category text not null, payload jsonb not null, created_at timestamptz not null default now());
alter table public.erp_records enable row level security;
revoke all on public.erp_records from anon, authenticated;
grant select,insert,update,delete on public.erp_records to authenticated;
drop policy if exists erp_own on public.erp_records;
create policy erp_own on public.erp_records for all to authenticated using(owner=auth.uid()) with check(owner=auth.uid());
