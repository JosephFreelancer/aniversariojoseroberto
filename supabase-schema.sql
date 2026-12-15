-- Execute este arquivo no SQL Editor do seu projeto Supabase.
-- 1) Crie primeiro o usuário administrador em Authentication > Users.
-- 2) Copie o UUID desse usuário e substitua COLE_O_UUID_DO_ADMIN abaixo.

create table if not exists public.rsvps (
  id uuid primary key default gen_random_uuid(),
  nome text not null check (char_length(trim(nome)) between 3 and 80),
  resp text not null check (resp in ('sim', 'nao')),
  created_at timestamptz not null default now()
);

create table if not exists public.app_admins (
  user_id uuid primary key references auth.users(id) on delete cascade
);

insert into public.app_admins (user_id)
values ('COLE_O_UUID_DO_ADMIN'::uuid)
on conflict (user_id) do nothing;

create or replace function public.is_rsvp_admin()
returns boolean
language sql
stable
security definer
set search_path = public
as $$
  select exists (select 1 from public.app_admins where user_id = auth.uid());
$$;

revoke all on function public.is_rsvp_admin() from public;
grant execute on function public.is_rsvp_admin() to authenticated;

alter table public.rsvps enable row level security;
alter table public.app_admins enable row level security;

drop policy if exists "Anyone can submit an RSVP" on public.rsvps;
create policy "Anyone can submit an RSVP"
on public.rsvps for insert to anon, authenticated
with check (char_length(trim(nome)) between 3 and 80 and resp in ('sim','nao'));

drop policy if exists "Admins can read RSVPs" on public.rsvps;
create policy "Admins can read RSVPs"
on public.rsvps for select to authenticated
using (public.is_rsvp_admin());

drop policy if exists "Admins can delete RSVPs" on public.rsvps;
create policy "Admins can delete RSVPs"
on public.rsvps for delete to authenticated
using (public.is_rsvp_admin());

grant insert on public.rsvps to anon, authenticated;
grant select, delete on public.rsvps to authenticated;

-- Habilite Realtime para a tabela rsvps em Database > Publications,
-- se ela ainda não estiver na publicação supabase_realtime.
