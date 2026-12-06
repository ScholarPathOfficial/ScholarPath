-- Run after schema.sql in Supabase SQL Editor.
create table if not exists public.scholarships (
 id uuid primary key default gen_random_uuid(),
 title text not null,
 provider text not null,
 country text not null,
 study_level text not null default 'Undergraduate',
 deadline date,
 official_url text,
 is_open boolean not null default true,
 created_at timestamptz not null default now()
);
create table if not exists public.payments (
 id uuid primary key default gen_random_uuid(),
 application_id uuid not null references public.applications(id) on delete cascade,
 reference text not null,
 amount numeric(10,2) not null check(amount > 0),
 currency text not null default 'USD',
 method text not null,
 transaction_reference text,
 status text not null default 'Pending' check(status in ('Pending','Verified','Rejected')),
 verified_by uuid,
 verified_at timestamptz,
 created_at timestamptz not null default now()
);
alter table public.scholarships enable row level security;
alter table public.payments enable row level security;
revoke all on public.scholarships from anon, authenticated;
revoke all on public.payments from anon, authenticated;

-- Create your sole admin user in Supabase Authentication > Users.
-- Set ADMIN_EMAIL to that exact email in your deployment environment.
-- In Supabase Auth settings, require MFA. Sign in as the admin and enroll
-- an authenticator app (TOTP). Dashboard API checks the user's email and AAL2.
-- Keep SUPABASE_SERVICE_ROLE_KEY server-only. Never expose it to the browser.
