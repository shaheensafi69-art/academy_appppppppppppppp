-- Required persistence for private chat, chat reactions, blog bookmarks, and remote update config.

create table if not exists public.direct_messages (
  id uuid primary key default gen_random_uuid(),
  sender_id uuid not null references public.profiles(id) on delete cascade,
  receiver_id uuid not null references public.profiles(id) on delete cascade,
  message_text text not null default '',
  attachment_url text,
  attachment_type text,
  is_read boolean not null default false,
  is_delivered boolean not null default false,
  read_at timestamptz,
  created_at timestamptz not null default now(),
  constraint direct_messages_distinct_participants check (sender_id <> receiver_id)
);

create index if not exists direct_messages_sender_created_idx
  on public.direct_messages (sender_id, created_at desc);
create index if not exists direct_messages_receiver_created_idx
  on public.direct_messages (receiver_id, created_at desc);

alter table public.direct_messages enable row level security;
drop policy if exists "Chat participants can read direct messages" on public.direct_messages;
create policy "Chat participants can read direct messages"
  on public.direct_messages for select to authenticated
  using (auth.uid() = sender_id or auth.uid() = receiver_id);
drop policy if exists "Users can send direct messages as themselves" on public.direct_messages;
create policy "Users can send direct messages as themselves"
  on public.direct_messages for insert to authenticated
  with check (auth.uid() = sender_id and auth.uid() <> receiver_id);
drop policy if exists "Recipients can update direct message delivery state" on public.direct_messages;
create policy "Recipients can update direct message delivery state"
  on public.direct_messages for update to authenticated
  using (auth.uid() = receiver_id)
  with check (auth.uid() = receiver_id);
drop policy if exists "Chat participants can delete direct messages" on public.direct_messages;
create policy "Chat participants can delete direct messages"
  on public.direct_messages for delete to authenticated
  using (auth.uid() = sender_id or auth.uid() = receiver_id);

create table if not exists public.message_reactions (
  id uuid primary key default gen_random_uuid(),
  message_id uuid not null references public.direct_messages(id) on delete cascade,
  user_id uuid not null references public.profiles(id) on delete cascade,
  emoji text not null,
  created_at timestamptz not null default now(),
  constraint message_reactions_unique unique (message_id, user_id, emoji),
  constraint message_reactions_emoji_not_empty check (length(trim(emoji)) > 0)
);

create index if not exists message_reactions_message_idx
  on public.message_reactions (message_id);
alter table public.message_reactions enable row level security;
drop policy if exists "Chat participants can read reactions" on public.message_reactions;
create policy "Chat participants can read reactions"
  on public.message_reactions for select to authenticated
  using (exists (
    select 1 from public.direct_messages dm
    where dm.id = message_reactions.message_id
      and (dm.sender_id = auth.uid() or dm.receiver_id = auth.uid())
  ));
drop policy if exists "Users can react as themselves in their chats" on public.message_reactions;
create policy "Users can react as themselves in their chats"
  on public.message_reactions for insert to authenticated
  with check (user_id = auth.uid() and exists (
    select 1 from public.direct_messages dm
    where dm.id = message_reactions.message_id
      and (dm.sender_id = auth.uid() or dm.receiver_id = auth.uid())
  ));
drop policy if exists "Users can remove their own chat reactions" on public.message_reactions;
create policy "Users can remove their own chat reactions"
  on public.message_reactions for delete to authenticated
  using (user_id = auth.uid());

create table if not exists public.blog_bookmarks (
  id uuid primary key default gen_random_uuid(),
  blog_id uuid not null references public.blogs(id) on delete cascade,
  user_id uuid not null references public.profiles(id) on delete cascade,
  created_at timestamptz not null default now(),
  constraint blog_bookmarks_unique unique (blog_id, user_id)
);

create index if not exists blog_bookmarks_user_created_idx
  on public.blog_bookmarks (user_id, created_at desc);
alter table public.blog_bookmarks enable row level security;
drop policy if exists "Users can read their own blog bookmarks" on public.blog_bookmarks;
create policy "Users can read their own blog bookmarks"
  on public.blog_bookmarks for select to authenticated
  using (user_id = auth.uid());
drop policy if exists "Users can bookmark blogs as themselves" on public.blog_bookmarks;
create policy "Users can bookmark blogs as themselves"
  on public.blog_bookmarks for insert to authenticated
  with check (user_id = auth.uid());
drop policy if exists "Users can remove their own blog bookmarks" on public.blog_bookmarks;
create policy "Users can remove their own blog bookmarks"
  on public.blog_bookmarks for delete to authenticated
  using (user_id = auth.uid());

create table if not exists public.app_settings (
  key text primary key,
  value jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);
alter table public.app_settings enable row level security;
drop policy if exists "Clients can read public update configuration" on public.app_settings;
create policy "Clients can read public update configuration"
  on public.app_settings for select to anon, authenticated
  using (key = 'force_update_config');

-- Keep chat realtime updates working after the table is created.
do $$
begin
  if exists (select 1 from pg_publication where pubname = 'supabase_realtime')
     and not exists (
       select 1 from pg_publication_tables
       where pubname = 'supabase_realtime'
         and schemaname = 'public'
         and tablename = 'direct_messages'
     ) then
    alter publication supabase_realtime add table public.direct_messages;
  end if;
end
$$;
