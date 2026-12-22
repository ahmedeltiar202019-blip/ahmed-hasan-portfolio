-- Run this in Supabase SQL Editor after creating your project.
create extension if not exists pgcrypto;
create table if not exists public.projects (
  id uuid primary key default gen_random_uuid(),
  title_en text not null,
  title_ar text not null,
  category text not null default 'Company Profiles',
  description_en text,
  description_ar text,
  cover_url text,
  file_url text,
  published boolean not null default true,
  created_at timestamptz not null default now()
);
alter table public.projects enable row level security;
drop policy if exists "Public can view published projects" on public.projects;
create policy "Public can view published projects" on public.projects for select using (published = true or auth.uid() = 'REPLACE_WITH_ADMIN_USER_UUID'::uuid);
drop policy if exists "Admin can insert projects" on public.projects;
create policy "Admin can insert projects" on public.projects for insert with check (auth.uid() = 'REPLACE_WITH_ADMIN_USER_UUID'::uuid);
drop policy if exists "Admin can update projects" on public.projects;
create policy "Admin can update projects" on public.projects for update using (auth.uid() = 'REPLACE_WITH_ADMIN_USER_UUID'::uuid) with check (auth.uid() = 'REPLACE_WITH_ADMIN_USER_UUID'::uuid);
drop policy if exists "Admin can delete projects" on public.projects;
create policy "Admin can delete projects" on public.projects for delete using (auth.uid() = 'REPLACE_WITH_ADMIN_USER_UUID'::uuid);

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('portfolio', 'portfolio', true, 52428800, array['image/jpeg','image/png','image/webp','application/pdf'])
on conflict (id) do update set public = true, file_size_limit = 52428800;
-- Public visitors can view portfolio files. Only the admin UUID can upload/update/delete.
drop policy if exists "Public can view portfolio files" on storage.objects;
create policy "Public can view portfolio files" on storage.objects for select using (bucket_id = 'portfolio');
drop policy if exists "Admin can upload portfolio files" on storage.objects;
create policy "Admin can upload portfolio files" on storage.objects for insert with check (bucket_id = 'portfolio' and auth.uid() = 'REPLACE_WITH_ADMIN_USER_UUID'::uuid);
drop policy if exists "Admin can update portfolio files" on storage.objects;
create policy "Admin can update portfolio files" on storage.objects for update using (bucket_id = 'portfolio' and auth.uid() = 'REPLACE_WITH_ADMIN_USER_UUID'::uuid);
drop policy if exists "Admin can delete portfolio files" on storage.objects;
create policy "Admin can delete portfolio files" on storage.objects for delete using (bucket_id = 'portfolio' and auth.uid() = 'REPLACE_WITH_ADMIN_USER_UUID'::uuid);
