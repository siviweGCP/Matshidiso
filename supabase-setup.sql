-- CCA Matshidiso Portal: run in Supabase SQL Editor.
-- Create an Auth user for each approved administrator in Supabase Dashboard > Authentication.
create extension if not exists pgcrypto;

create table if not exists public.regions (
 id text primary key,
 name text not null,
 status text not null default 'planning',
 onboarding_date date,
 training_date date,
 launch_date date,
 venue text default '',
 coordinator text default '',
 trainer text default '',
 launch_lead text default '',
 progress integer not null default 0 check (progress between 0 and 100),
 target_congregations integer not null default 0,
 onboarded_congregations integer not null default 0,
 people_trained integer not null default 0,
 notes text default '',
 created_at timestamptz default now()
);
create table if not exists public.tasks (
 id uuid primary key default gen_random_uuid(),
 title text not null,
 region text default 'All regions',
 owner text default '',
 start_date date,
 due_date date,
 priority text default 'Medium',
 status text default 'Not Started',
 progress integer default 0 check (progress between 0 and 100),
 notes text default '',
 created_at timestamptz default now()
);
create table if not exists public.announcements (
 id uuid primary key default gen_random_uuid(),
 title text not null,
 date date,
 region text default 'National',
 author text default '',
 category text default 'Project update',
 message text not null,
 published boolean default true,
 created_at timestamptz default now()
);
create table if not exists public.milestones (
 id uuid primary key default gen_random_uuid(),
 title text not null,
 region text default 'All regions',
 date date,
 status text default 'Not Started',
 created_at timestamptz default now()
);
create table if not exists public.admin_users (
 user_id uuid primary key references auth.users(id) on delete cascade,
 email text not null unique,
 created_at timestamptz default now()
);

create table if not exists public.documents (
 id uuid primary key default gen_random_uuid(),
 title text not null,
 category text default '',
 description text default '',
 file text not null,
 date date,
 created_at timestamptz default now()
);

alter table public.regions enable row level security;
alter table public.tasks enable row level security;
alter table public.announcements enable row level security;
alter table public.milestones enable row level security;
alter table public.documents enable row level security;
alter table public.admin_users enable row level security;

-- This helper checks the signed-in user's explicit administrator allow-list entry.
create or replace function public.is_portal_admin()
returns boolean
language sql
security definer
set search_path = public
stable
as $$
  select exists (select 1 from public.admin_users where user_id = auth.uid());
$$;

-- Public read access only. No anonymous writes.
create policy "public read regions" on public.regions for select using (true);
create policy "public read tasks" on public.tasks for select using (true);
create policy "public read published announcements" on public.announcements for select using (published = true);
create policy "public read milestones" on public.milestones for select using (true);
create policy "public read documents" on public.documents for select using (true);

-- Authenticated administrator access. Keep administrator accounts tightly controlled.
create policy "authenticated manage regions" on public.regions for all to authenticated using (auth.uid() is not null) with check (auth.uid() is not null);
create policy "authenticated manage tasks" on public.tasks for all to authenticated using (auth.uid() is not null) with check (auth.uid() is not null);
create policy "authenticated manage announcements" on public.announcements for all to authenticated using (auth.uid() is not null) with check (auth.uid() is not null);
create policy "authenticated manage milestones" on public.milestones for all to authenticated using (auth.uid() is not null) with check (auth.uid() is not null);
create policy "authenticated manage documents" on public.documents for all to authenticated using (auth.uid() is not null) with check (auth.uid() is not null);

insert into public.regions (id,name,status,onboarding_date,progress,notes) values
('free-state','Free State','in-progress','2026-11-06',0,'Initial onboarding exercise successfully conducted on 6 November 2026.'),
('bojanala','Bojanala','planning',null,0,'Ledig Men's Conference is the next planned engagement; date to be confirmed.'),
('tshwane','Tshwane','planning',null,0,''),
('gauteng','Gauteng','planning',null,0,''),
('limpopo','Limpopo','planning',null,0,''),
('bophirima','Bophirima','planning',null,0,'')
on conflict (id) do nothing;

insert into public.tasks (title,region,priority,status,progress,notes) values
('Confirm Ledig Men''s Conference engagement date','Bojanala','High','In Progress',25,'Confirm date, venue and programme with conference organisers.'),
('Prepare regional onboarding and training materials','All regions','High','Not Started',0,''),
('Appoint regional coordinators and trainers','All regions','High','Not Started',0,'');

insert into public.announcements (date,region,author,category,title,message,published) values
('2026-11-06','Free State','IDC / PMO','Onboarding update','First regional onboarding completed','The first onboarding exercise took place in the Free State on 6 November 2026.',true),
(null,'Bojanala','IDC / PMO','Upcoming engagement','Ledig Men''s Conference','The next planned engagement is at the Men''s Conference in Ledig. The date and programme are to be confirmed.',true);
insert into public.milestones (title,region,date,status) values
('First regional onboarding','Free State','2026-11-06','Completed'),
('Ledig Men''s Conference onboarding','Bojanala',null,'Upcoming'),
('Complete remaining regional onboarding','All regions',null,'Not Started'),
('Regional training and launch programme','All regions',null,'Not Started'),
('Monitoring, evaluation and close-out','All regions',null,'Not Started');
