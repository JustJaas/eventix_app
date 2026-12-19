create table public.profiles (
  id          uuid primary key references auth.users (id) on delete cascade,
  full_name   text not null default '',
  created_at  timestamptz not null default now()
);

create table public.events (
  id               uuid primary key default gen_random_uuid(),
  title            text not null,
  description      text not null default '',
  category         text not null check (category in ('music', 'tech', 'sports', 'art', 'food')),
  city             text not null,
  venue            text not null,
  starts_at        timestamptz not null,
  price            numeric(10, 2) not null default 0 check (price >= 0),
  capacity         integer not null check (capacity > 0),
  available_seats  integer not null check (available_seats >= 0 and available_seats <= capacity),
  created_at       timestamptz not null default now()
);
create index events_starts_at_idx on public.events (starts_at);

create table public.reservations (
  id            uuid primary key default gen_random_uuid(),
  user_id       uuid not null references auth.users (id) on delete cascade,
  event_id      uuid not null references public.events (id) on delete cascade,
  quantity      integer not null check (quantity between 1 and 6),
  total_price   numeric(10, 2) not null,
  status        text not null default 'pending' check (status in ('pending', 'confirmed', 'cancelled')),
  created_at    timestamptz not null default now(),
  confirmed_at  timestamptz
);
-- Regla: una sola reserva activa (no cancelada) por usuario y evento.
create unique index reservations_one_active_per_event
  on public.reservations (user_id, event_id) where status <> 'cancelled';
create index reservations_user_idx on public.reservations (user_id, created_at desc);

create table public.tickets (
  id              uuid primary key default gen_random_uuid(),
  reservation_id  uuid not null references public.reservations (id) on delete cascade,
  code            text not null unique,
  created_at      timestamptz not null default now()
);

-- ---------- Perfil automático al registrarse --------------------------

create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
begin
  insert into public.profiles (id, full_name)
  values (new.id, coalesce(new.raw_user_meta_data ->> 'full_name', ''));
  return new;
end;
$$;

create trigger on_auth_user_created
  after insert on auth.users
  for each row execute function public.handle_new_user();

-- ---------- Seguridad (RLS) -------------------------------------------
-- Solo lectura desde la app. Todas las escrituras pasan por las funciones.

alter table public.profiles     enable row level security;
alter table public.events       enable row level security;
alter table public.reservations enable row level security;
alter table public.tickets      enable row level security;

create policy "profiles_select_own" on public.profiles
  for select to authenticated using (id = auth.uid());

create policy "profiles_update_own" on public.profiles
  for update to authenticated using (id = auth.uid());

create policy "events_select_authenticated" on public.events
  for select to authenticated using (true);

create policy "reservations_select_own" on public.reservations
  for select to authenticated using (user_id = auth.uid());

create policy "tickets_select_own" on public.tickets
  for select to authenticated using (
    exists (
      select 1 from public.reservations r
      where r.id = tickets.reservation_id and r.user_id = auth.uid()
    )
  );

-- ---------- Funciones de negocio (atómicas) ---------------------------

-- Reserva cupos: crea una reserva 'pending' y descuenta cupos.
create or replace function public.reserve_event(p_event_id uuid, p_quantity integer)
returns uuid
language plpgsql
security definer
set search_path = public
as $$
declare
  v_user  uuid := auth.uid();
  v_event public.events%rowtype;
  v_id    uuid;
begin
  if v_user is null then raise exception 'not_authenticated'; end if;
  if p_quantity < 1 or p_quantity > 6 then raise exception 'invalid_quantity'; end if;

  select * into v_event from public.events where id = p_event_id for update;
  if not found then raise exception 'event_not_found'; end if;
  if v_event.starts_at <= now() then raise exception 'event_started'; end if;
  if v_event.available_seats < p_quantity then raise exception 'not_enough_seats'; end if;
  if exists (
    select 1 from public.reservations
    where user_id = v_user and event_id = p_event_id and status <> 'cancelled'
  ) then
    raise exception 'already_reserved';
  end if;

  update public.events
    set available_seats = available_seats - p_quantity
    where id = p_event_id;

  insert into public.reservations (user_id, event_id, quantity, total_price, status)
  values (v_user, p_event_id, p_quantity, v_event.price * p_quantity, 'pending')
  returning id into v_id;

  return v_id;
end;
$$;

-- Compra simulada: confirma la reserva y genera un ticket por cupo.
create or replace function public.confirm_reservation(p_reservation_id uuid)
returns uuid
language plpgsql
security definer
set search_path = public
as $$
declare
  v_user uuid := auth.uid();
  v_res  public.reservations%rowtype;
begin
  if v_user is null then raise exception 'not_authenticated'; end if;

  select * into v_res from public.reservations
    where id = p_reservation_id and user_id = v_user for update;
  if not found then raise exception 'reservation_not_found'; end if;
  if v_res.status <> 'pending' then raise exception 'invalid_status'; end if;

  update public.reservations
    set status = 'confirmed', confirmed_at = now()
    where id = p_reservation_id;

  insert into public.tickets (reservation_id, code)
  select p_reservation_id,
         upper(substr(md5(random()::text || clock_timestamp()::text || g::text), 1, 10))
  from generate_series(1, v_res.quantity) as g;

  return p_reservation_id;
end;
$$;

-- Cancela la reserva: libera cupos y elimina los tickets.
create or replace function public.cancel_reservation(p_reservation_id uuid)
returns uuid
language plpgsql
security definer
set search_path = public
as $$
declare
  v_user uuid := auth.uid();
  v_res  public.reservations%rowtype;
begin
  if v_user is null then raise exception 'not_authenticated'; end if;

  select * into v_res from public.reservations
    where id = p_reservation_id and user_id = v_user for update;
  if not found then raise exception 'reservation_not_found'; end if;
  if v_res.status = 'cancelled' then raise exception 'invalid_status'; end if;

  update public.reservations set status = 'cancelled' where id = p_reservation_id;
  update public.events
    set available_seats = available_seats + v_res.quantity
    where id = v_res.event_id;
  delete from public.tickets where reservation_id = p_reservation_id;

  return p_reservation_id;
end;
$$;

-- Solo usuarios autenticados pueden ejecutar las funciones.
revoke all on function public.reserve_event(uuid, integer)  from public, anon;
revoke all on function public.confirm_reservation(uuid)     from public, anon;
revoke all on function public.cancel_reservation(uuid)      from public, anon;
grant execute on function public.reserve_event(uuid, integer) to authenticated;
grant execute on function public.confirm_reservation(uuid)    to authenticated;
grant execute on function public.cancel_reservation(uuid)     to authenticated;
