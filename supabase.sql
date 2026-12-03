-- JOURNEX: jalankan sekali di Supabase > SQL Editor > New query > Run
-- Satu baris per akun; seluruh isi jurnal disimpan di kolom data (JSON).

create table if not exists public.journex_state (
  user_id uuid primary key default auth.uid()
    references auth.users(id) on delete cascade,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

create or replace function public.set_updated_at()
returns trigger language plpgsql as $$
begin
  new.updated_at = now();
  return new;
end $$;

drop trigger if exists trg_journex_updated_at on public.journex_state;
create trigger trg_journex_updated_at
  before update on public.journex_state
  for each row execute function public.set_updated_at();

alter table public.journex_state enable row level security;

drop policy if exists "baca data sendiri" on public.journex_state;
drop policy if exists "tambah data sendiri" on public.journex_state;
drop policy if exists "ubah data sendiri" on public.journex_state;
drop policy if exists "hapus data sendiri" on public.journex_state;

create policy "baca data sendiri" on public.journex_state
  for select to authenticated using ((select auth.uid()) = user_id);
create policy "tambah data sendiri" on public.journex_state
  for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "ubah data sendiri" on public.journex_state
  for update to authenticated
  using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "hapus data sendiri" on public.journex_state
  for delete to authenticated using ((select auth.uid()) = user_id);
