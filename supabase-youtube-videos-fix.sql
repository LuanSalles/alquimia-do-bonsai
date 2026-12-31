-- Correção isolada para a área de vídeos do YouTube.
-- Rode este arquivo no SQL Editor do Supabase se o admin mostrar
-- "Erro ao salvar vídeo: ..." ao cadastrar ou editar vídeos.

create table if not exists public.youtube_videos (
  id uuid primary key default gen_random_uuid(),
  active boolean not null default true,
  locale text not null default 'pt' check (locale in ('pt','en','both')),
  title_pt text not null,
  title_en text,
  description_pt text,
  description_en text,
  youtube_url text not null,
  sort_order integer not null default 100,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.youtube_videos enable row level security;

grant select on public.youtube_videos to anon, authenticated;
grant insert, update, delete on public.youtube_videos to authenticated;
revoke execute on function public.is_admin() from public, anon;
grant execute on function public.is_admin() to authenticated;

drop policy if exists "youtube public read active" on public.youtube_videos;
create policy "youtube public read active"
on public.youtube_videos
for select
to anon
using (active = true);

drop policy if exists "youtube authenticated read active or admin" on public.youtube_videos;
create policy "youtube authenticated read active or admin"
on public.youtube_videos
for select
to authenticated
using (active = true or (select public.is_admin()));

drop policy if exists "Admins can delete youtube videos" on public.youtube_videos;
drop policy if exists "Admins can insert youtube videos" on public.youtube_videos;
drop policy if exists "Admins can update youtube videos" on public.youtube_videos;

drop policy if exists "youtube admin insert" on public.youtube_videos;
create policy "youtube admin insert"
on public.youtube_videos
for insert
to authenticated
with check (public.is_admin());

drop policy if exists "youtube admin update" on public.youtube_videos;
create policy "youtube admin update"
on public.youtube_videos
for update
to authenticated
using (public.is_admin())
with check (public.is_admin());

drop policy if exists "youtube admin delete" on public.youtube_videos;
create policy "youtube admin delete"
on public.youtube_videos
for delete
to authenticated
using (public.is_admin());
