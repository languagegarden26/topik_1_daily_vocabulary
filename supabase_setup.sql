-- Run this once in Supabase: SQL Editor > New query > Run

create table if not exists progress (
  user_id uuid references auth.users(id) on delete cascade,
  word_id int not null,
  correct int default 0,
  wrong int default 0,
  last_seen timestamptz default now(),
  primary key (user_id, word_id)
);

create table if not exists daily_activity (
  user_id uuid references auth.users(id) on delete cascade,
  day date not null,
  done int default 0,
  correct int default 0,
  primary key (user_id, day)
);

create table if not exists mistakes (
  user_id uuid references auth.users(id) on delete cascade,
  word_id int not null,
  wrong_answer text,
  created_at timestamptz default now(),
  primary key (user_id, word_id)
);

alter table progress enable row level security;
alter table daily_activity enable row level security;
alter table mistakes enable row level security;

create policy "own rows" on progress for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "own rows" on daily_activity for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "own rows" on mistakes for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
