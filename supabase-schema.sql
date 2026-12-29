-- Starter schema. Apply in Supabase SQL Editor before connecting live data.
create extension if not exists pgcrypto;
create table if not exists public.army_records (
 id uuid primary key default gen_random_uuid(),
 section text not null check (section in ('collection','paints','wishlist','battles','gallery','recipes')),
 name text not null, category text, status text, notes text, photo_url text,
 created_at timestamptz not null default now(), updated_at timestamptz not null default now()
);
alter table public.army_records enable row level security;
create policy "Public can view army records" on public.army_records for select using (true);
-- Add owner-only INSERT/UPDATE/DELETE policies using your verified Supabase Auth email before enabling editing.
