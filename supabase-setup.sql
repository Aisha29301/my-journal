-- My Journal: private per-user cloud storage.
-- Run this ONCE in Supabase: SQL Editor -> New query -> paste -> Run.

create table if not exists public.entries (
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  date    text   not null,
  updated bigint not null default 0,
  data    jsonb  not null,
  primary key (user_id, date)
);

create table if not exists public.journal_meta (
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  key     text   not null,
  value   jsonb,
  updated bigint not null default 0,
  primary key (user_id, key)
);

-- Row Level Security: each signed-in person can only see and change their own rows.
alter table public.entries      enable row level security;
alter table public.journal_meta enable row level security;
revoke all on public.entries      from anon;
revoke all on public.journal_meta from anon;

-- Signed-in users may use the tables, but only through the row rules below.
grant select, insert, update, delete on public.entries      to authenticated;
grant select, insert, update, delete on public.journal_meta to authenticated;

create policy "entries: own rows" on public.entries
  for all to authenticated
  using (auth.uid() = user_id) with check (auth.uid() = user_id);

create policy "meta: own rows" on public.journal_meta
  for all to authenticated
  using (auth.uid() = user_id) with check (auth.uid() = user_id);

-- Private photo bucket. Each person's files live in a folder named after their user id.
insert into storage.buckets (id, name, public)
values ('photos', 'photos', false)
on conflict (id) do nothing;

create policy "photos: read own"   on storage.objects for select to authenticated
  using (bucket_id = 'photos' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "photos: upload own" on storage.objects for insert to authenticated
  with check (bucket_id = 'photos' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "photos: update own" on storage.objects for update to authenticated
  using (bucket_id = 'photos' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "photos: delete own" on storage.objects for delete to authenticated
  using (bucket_id = 'photos' and (storage.foldername(name))[1] = auth.uid()::text);
