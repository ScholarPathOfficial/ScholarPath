# ScholarPath — website starter

A Next.js + Supabase starter for the ScholarPath scholarship application portal.

## Included
- Responsive international-style homepage and contact details.
- Scholarship directory placeholder (no invented scholarship listings).
- Application form and server-side validation.
- Unique application reference generation.
- Private application-status lookup.
- Supabase PostgreSQL schema.
- Clear notice that the $30 fee is not yet being collected.

## Not yet enabled (requires real account details and policy decisions)
- PayPal/Zelle/Grey/Mobile Money collection or verification.
- Secure document uploads.
- Admin dashboard and administrator authentication.
- Applicant email notifications.
- Verified scholarship records.
- Refund, privacy and legal policy pages.

Do not advertise payment acceptance until a real merchant account and webhook verification are configured. Never collect payment passwords or raw card details.

## Requirements
- Node.js 20.9+
- A Supabase project
- A GitHub account and Vercel account for deployment

## Run locally
1. Install Node.js.
2. Extract this folder and open a terminal in it.
3. Run `npm install`.
4. Copy `.env.example` to `.env.local`.
5. Create a Supabase project at https://supabase.com.
6. In Supabase SQL Editor, run `supabase/schema.sql`.
7. In Supabase Project Settings → API, copy the Project URL, anon/public key, and service_role key into `.env.local`.
8. Keep `SUPABASE_SERVICE_ROLE_KEY` secret. Do not commit `.env.local`.
9. Run `npm run dev`, then open http://localhost:3000.

## Deploy
1. Push the project to a private GitHub repository.
2. Import that repository into https://vercel.com.
3. Add the same environment variables in Vercel Project Settings → Environment Variables.
4. Deploy.
5. Add your own domain in Vercel and update DNS at your domain registrar.
6. Test the live application and status lookup before sharing the URL.

## Important production hardening
This is a functional starter, not a fully audited production platform. Before collecting real applicant data:
- Add Supabase Auth and role-based admin access.
- Add an admin-only dashboard and audit trail.
- Add CAPTCHA/rate limiting and abuse monitoring.
- Add encrypted/private document storage with file type/size checks and signed URLs.
- Add data retention, privacy notice, consent records, deletion process and jurisdiction-specific legal review.
- Use email verification and secure recovery.
- Add payment providers only after confirming the legal recipient, merchant eligibility, fees, settlement country/currency and refund rules.
- Verify provider webhooks server-side; never trust a browser success redirect.
- Use a separate public-safe shortlist view with explicit applicant consent; never expose private applicant records.
- Add database backups and monitoring.

## Payment note
PayPal can support checkout after merchant onboarding and server-side order/webhook integration. Zelle is generally a bank-to-bank transfer service rather than a standard web checkout API. Grey and Mobile Money availability depends on the country, provider, business account and supported APIs. Do not publish payment instructions until the exact receiving business account and verification workflow are established.


## Administrator dashboard (added)
- Visit `/admin`.
- Uses Supabase email/password authentication and requires an enrolled, verified TOTP factor.
- API endpoints verify the Supabase user, match the configured `ADMIN_EMAIL`, and require `aal2`.
- Manage applications and statuses, add scholarship records, inspect/verify payment records, and export an application CSV.

### Admin setup
1. Run `supabase/admin-schema.sql` after `supabase/schema.sql`.
2. In Supabase Authentication → Users, create the one administrator account using an email you control.
3. Enroll a TOTP authenticator for that user. In Supabase Auth settings, enable/require MFA.
4. Set `ADMIN_EMAIL` to that exact email in `.env.local` and in Vercel environment variables.
5. Keep `SUPABASE_SERVICE_ROLE_KEY` server-only.
6. Open `/admin` and sign in with email, password, and your authenticator code.

### Important limitations
- This is a single-admin baseline; do not share the admin account.
- The admin dashboard currently has no self-service TOTP enrollment UI. Enroll the authenticator in the Supabase-supported account flow before signing in.
- Payment verification is a manual administrative record action. It does not confirm bank receipt automatically; verify against your provider first.
- Payment records are not yet created by a public checkout flow. No live payment methods are active.
- Admin API route protections and RLS should receive a security review before production use.
