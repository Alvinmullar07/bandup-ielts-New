-- Enable UUID extension
create extension if not exists "uuid-ossp";

-- 1. PROFILES TABLE (Extends auth.users)
create table public.profiles (
  id uuid references auth.users on delete cascade not null primary key,
  email text,
  full_name text,
  avatar_url text,
  tier text default 'free', -- 'free' or 'premium'
  xp integer default 0,
  level integer default 1,
  streak integer default 0,
  created_at timestamp with time zone default timezone('utc'::text, now()) not null,
  updated_at timestamp with time zone default timezone('utc'::text, now()) not null
);

-- Enable Row Level Security (RLS)
alter table public.profiles enable row level security;

-- Policies for Profiles
create policy "Public profiles are viewable by everyone."
  on profiles for select
  using ( true );

create policy "Users can insert their own profile."
  on profiles for insert
  with check ( auth.uid() = id );

create policy "Users can update own profile."
  on profiles for update
  using ( auth.uid() = id );

-- Trigger to create profile on signup
create or replace function public.handle_new_user()
returns trigger as $$
begin
  insert into public.profiles (id, email, full_name, avatar_url)
  values (new.id, new.email, new.raw_user_meta_data->>'full_name', new.raw_user_meta_data->>'avatar_url');
  return new;
end;
$$ language plpgsql security definer;

create trigger on_auth_user_created
  after insert on auth.users
  for each row execute procedure public.handle_new_user();


-- 2. WRITING SUBMISSIONS TABLE
create table public.writing_submissions (
  id uuid default uuid_generate_v4() primary key,
  user_id uuid references public.profiles(id) on delete cascade not null,
  task_type text not null, -- 'task1' or 'task2'
  prompt text not null,
  essay_text text not null,
  word_count integer,
  band_score numeric(3,1),
  task_achievement numeric(3,1),
  coherence_cohesion numeric(3,1),
  lexical_resource numeric(3,1),
  grammatical_range numeric(3,1),
  feedback jsonb, -- Stores full AI feedback JSON
  created_at timestamp with time zone default timezone('utc'::text, now()) not null
);

alter table public.writing_submissions enable row level security;

create policy "Users can view own writing submissions."
  on writing_submissions for select
  using ( auth.uid() = user_id );

create policy "Users can insert own writing submissions."
  on writing_submissions for insert
  with check ( auth.uid() = user_id );


-- 3. SPEAKING SUBMISSIONS TABLE
create table public.speaking_submissions (
  id uuid default uuid_generate_v4() primary key,
  user_id uuid references public.profiles(id) on delete cascade not null,
  question_id text,
  question_text text,
  transcript text,
  audio_url text,
  duration_seconds integer,
  band_score numeric(3,1),
  fluency_score numeric(3,1),
  coherence_score numeric(3,1),
  vocabulary_score numeric(3,1),
  grammar_score numeric(3,1),
  feedback jsonb, -- Stores full AI feedback JSON
  created_at timestamp with time zone default timezone('utc'::text, now()) not null
);

alter table public.speaking_submissions enable row level security;

create policy "Users can view own speaking submissions."
  on speaking_submissions for select
  using ( auth.uid() = user_id );

create policy "Users can insert own speaking submissions."
  on speaking_submissions for insert
  with check ( auth.uid() = user_id );


-- 4. COMMUNITY POSTS TABLE
create table public.posts (
  id uuid default uuid_generate_v4() primary key,
  user_id uuid references public.profiles(id) on delete cascade not null,
  title text not null,
  content text not null,
  category text not null, -- 'Question', 'Success Story', etc.
  likes integer default 0,
  replies_count integer default 0,
  is_trending boolean default false,
  created_at timestamp with time zone default timezone('utc'::text, now()) not null
);

alter table public.posts enable row level security;

create policy "Posts are viewable by everyone."
  on posts for select
  using ( true );

create policy "Authenticated users can create posts."
  on posts for insert
  with check ( auth.role() = 'authenticated' );

create policy "Users can update own posts."
  on posts for update
  using ( auth.uid() = user_id );


-- 5. BADGES TABLE (For Gamification)
create table public.user_badges (
  id uuid default uuid_generate_v4() primary key,
  user_id uuid references public.profiles(id) on delete cascade not null,
  badge_id text not null, -- 'first_essay', 'streak_3', etc.
  awarded_at timestamp with time zone default timezone('utc'::text, now()) not null,
  unique(user_id, badge_id)
);

alter table public.user_badges enable row level security;

create policy "User badges are viewable by everyone."
  on user_badges for select
  using ( true );

-- Only system/triggers should insert badges, but for simplicity:
create policy "Authenticated users can insert badges (for now)."
  on user_badges for insert
  with check ( auth.uid() = user_id );
