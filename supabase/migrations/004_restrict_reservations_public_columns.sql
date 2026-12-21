-- 公開ロールには空き状況の表示に必要な列だけを許可する
-- 公開用の取得項目を絞ったコードの公開後に適用する
revoke select on public.reservations from public, anon, authenticated;
grant select (id, model_id, date, start_time, created_at)
  on public.reservations to anon, authenticated;
