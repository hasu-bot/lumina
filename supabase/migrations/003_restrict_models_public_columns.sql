-- 表全体の select 権限が残っていると列単位の revoke は効かないため、
-- 表の権限を外してから公開してよい列だけを許可し直す
-- （service role の権限は変更しない）
revoke select on public.models from public, anon, authenticated;
grant select (id, name, agency, instagram, genre, profile, photo_url, fee,
  available_start, available_end, status, is_active, creator_type, created_at)
  on public.models to anon, authenticated;
