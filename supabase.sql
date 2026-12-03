-- Campus Event Hub: Supabase starter schema
-- Run this in Supabase Dashboard > SQL Editor.
-- This schema is a starting point. Review access policies before using with real student data.

create table if not exists public.events (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  category text not null,
  event_date date not null,
  event_time time not null,
  venue text not null,
  capacity integer not null default 100 check (capacity > 0),
  description text not null,
  organizer text not null,
  created_at timestamptz not null default now()
);

create table if not exists public.registrations (
  id uuid primary key default gen_random_uuid(),
  event_id uuid not null references public.events(id) on delete cascade,
  student_id uuid not null references auth.users(id) on delete cascade,
  student_name text not null,
  student_email text not null,
  department text not null,
  created_at timestamptz not null default now(),
  unique(event_id, student_id)
);

alter table public.events enable row level security;
alter table public.registrations enable row level security;

-- Anyone can view published event listings.
create policy "Events are viewable by everyone"
on public.events for select using (true);

-- Signed-in users can register only as themselves.
create policy "Students can view their own registrations"
on public.registrations for select
to authenticated
using (auth.uid() = student_id);

create policy "Students can create their own registrations"
on public.registrations for insert
to authenticated
with check (auth.uid() = student_id);

-- For admin event creation/editing, add an admin role system before deployment.
-- Do not expose a service-role key in browser JavaScript.
