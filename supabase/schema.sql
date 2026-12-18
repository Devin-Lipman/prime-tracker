-- Prime Scorecard Tracker: shared roster + results, readable and writable only by emails on prime_access.
create table if not exists public.prime_access (
  email text primary key check (email = lower(email))
);

create table if not exists public.prime_roster (
  agency        text primary key,
  upn           text,
  name          text not null,
  tenure        int,
  band          text not null,
  last_pct      numeric,
  last_possible numeric,
  lr_applies    boolean,
  updated_at    timestamptz not null default now()
);

create table if not exists public.prime_results (
  month      smallint not null check (month between 1 and 12),
  agency     text not null references public.prime_roster(agency) on delete cascade,
  auto_home  numeric not null default 0,
  specialty  numeric not null default 0,
  business   numeric not null default 0,
  life       numeric not null default 0,
  loss_ratio numeric,
  staff      numeric not null default 0,
  updated_at timestamptz not null default now(),
  updated_by text default (auth.jwt() ->> 'email'),
  primary key (month, agency)
);

create or replace function public.prime_has_access() returns boolean
language sql stable security definer set search_path = '' as $$
  select exists (select 1 from public.prime_access where email = lower(auth.jwt() ->> 'email'));
$$;
revoke all on function public.prime_has_access() from public, anon;
grant execute on function public.prime_has_access() to authenticated;

create or replace function public.prime_touch() returns trigger
language plpgsql set search_path = '' as $$
begin new.updated_at := now(); new.updated_by := coalesce(auth.jwt() ->> 'email', new.updated_by); return new; end $$;
drop trigger if exists prime_results_touch on public.prime_results;
create trigger prime_results_touch before insert or update on public.prime_results for each row execute function public.prime_touch();

alter table public.prime_access  enable row level security;
alter table public.prime_roster  enable row level security;
alter table public.prime_results enable row level security;

revoke all on public.prime_access, public.prime_roster, public.prime_results from anon;
revoke all on public.prime_access from authenticated;
grant select, insert, update, delete on public.prime_roster, public.prime_results to authenticated;

drop policy if exists prime_roster_rw on public.prime_roster;
create policy prime_roster_rw on public.prime_roster for all to authenticated
  using ((select public.prime_has_access())) with check ((select public.prime_has_access()));
drop policy if exists prime_results_rw on public.prime_results;
create policy prime_results_rw on public.prime_results for all to authenticated
  using ((select public.prime_has_access())) with check ((select public.prime_has_access()));

-- Daily new-business counts pulled from the Power BI Daily page (one row per day, agency and Prime KPI).
create table if not exists public.prime_daily (
  day        date not null,
  agency     text not null references public.prime_roster(agency) on delete cascade,
  kpi        text not null check (kpi in ('auto_home','specialty','business','life')),
  count      int  not null default 0,
  pulled_at  timestamptz not null default now(),
  primary key (day, agency, kpi)
);
alter table public.prime_daily enable row level security;
revoke all on public.prime_daily from anon;
grant select, insert, update, delete on public.prime_daily to authenticated;
drop policy if exists prime_daily_rw on public.prime_daily;
create policy prime_daily_rw on public.prime_daily for all to authenticated
  using ((select public.prime_has_access())) with check ((select public.prime_has_access()));
