-- Esport Club Tycoon : sauvegardes cloud (une ligne par compte)
-- À exécuter une fois dans Supabase → SQL Editor.

create table if not exists public.saves (
  user_id    uuid primary key references auth.users(id) on delete cascade,
  pseudo     text,
  data       jsonb not null,
  game_day   int not null default 0,
  revision   int not null default 1,   -- empêche d'écraser une partie jouée en parallèle sur un autre appareil
  updated_at timestamptz not null default now()
);

alter table public.saves enable row level security;

-- Chaque joueur ne peut lire et modifier que SA sauvegarde.
drop policy if exists "lecture de sa sauvegarde" on public.saves;
drop policy if exists "création de sa sauvegarde" on public.saves;
drop policy if exists "mise à jour de sa sauvegarde" on public.saves;
drop policy if exists "suppression de sa sauvegarde" on public.saves;
create policy "lecture de sa sauvegarde"     on public.saves for select using (auth.uid() = user_id);
create policy "création de sa sauvegarde"    on public.saves for insert with check (auth.uid() = user_id);
create policy "mise à jour de sa sauvegarde" on public.saves for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "suppression de sa sauvegarde" on public.saves for delete using (auth.uid() = user_id);
