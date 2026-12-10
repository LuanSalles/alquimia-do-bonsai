begin;

-- Preserve the canonical policy: active videos are public and admins can see all.
set local lock_timeout = '3s';

do $$
begin
  if not exists (
    select 1 from pg_policies
    where schemaname = 'public' and tablename = 'youtube_videos'
      and policyname = 'youtube public read active' and cmd = 'SELECT'
  ) then
    raise exception 'Missing canonical video read policy';
  end if;
end
$$;

drop policy if exists "Public can read youtube videos" on public.youtube_videos;

commit;
