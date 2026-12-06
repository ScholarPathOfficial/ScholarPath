-- Run this in the Supabase SQL Editor.
create extension if not exists pgcrypto;

create table if not exists public.applications (
 id uuid primary key default gen_random_uuid(),
 reference text unique not null,
 full_name text not null,
 email text not null,
 phone text not null,
 country text not null,
 nationality text,
 qualification text not null,
 study_level text not null,
 course text not null,
 motivation text not null,
 goals text,
 consent text not null check (consent = 'yes'),
 status text not null default 'Application Submitted'
   check (status in ('Application Submitted','Payment Pending','Payment Verified','Under Review','Shortlisted','Interview Stage','Approved','Unsuccessful')),
 created_at timestamptz not null default now()
);

create index if not exists applications_created_at_idx on public.applications(created_at desc);
create index if not exists applications_status_idx on public.applications(status);

-- The service-role key is server-only. Never put it in NEXT_PUBLIC_* variables.
-- Disable direct anonymous access; all inserts/reads in this starter run through server routes.
alter table public.applications enable row level security;
revoke all on public.applications from anon, authenticated;

-- Admin-managed opportunities, payment ledger and status audit tables can be added
-- once the program's legal entity, admin identities and payment providers are confirmed.
