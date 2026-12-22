# Ahmed Hasan — Senior Graphic Designer Portfolio

A bilingual (English/Arabic) responsive portfolio website with a private Supabase-powered admin dashboard for uploading and managing project covers and PDF/image files.

## Included
- Personal hero section using the supplied portrait (`public/ahmed-hasan.jpg`)
- English/Arabic language toggle
- Services, about, portfolio and contact sections
- Private `/login` and `/admin` routes
- Upload project cover + PDF/image, bilingual titles/descriptions, publish toggle, delete project
- Supabase database and storage security policies

## Setup and ownership
You own the hosting, domain, and Supabase account. Do not share your password or secret keys with anyone.

1. Create a Supabase project at https://supabase.com and keep its dashboard under your own email.
2. In Supabase Authentication, create your one admin user with your email and a strong password. Disable public sign-ups in Authentication settings so visitors cannot create accounts.
3. Copy that user's UUID from Authentication → Users.
4. Open `supabase.sql`. Replace every occurrence of `REPLACE_WITH_ADMIN_USER_UUID` with that exact UUID, then run the SQL in Supabase → SQL Editor.
5. Copy `.env.example` to `.env.local` and fill in the Project URL, anon/public key, and `NOT_REQUIRED` with your UUID. Also add `NEXT_PUBLIC_NOT_REQUIRED` with the same UUID (used by the dashboard's client-side guard). The SQL RLS policies are the actual security boundary.
6. Install Node.js 20.9+ then run:

   ```bash
   npm install
   npm run dev
   ```

7. Open http://localhost:3000. Sign in at `/login`; manage work at `/admin`.
8. Deploy to Vercel (or another Next.js host), add the same environment variables in the hosting dashboard, and connect your own domain.

## Important security notes
- Only an authenticated user whose Supabase app metadata contains `role = admin` can insert/update/delete portfolio records and upload/delete storage files, according to the RLS policies.
- Public visitors can read published projects and portfolio files. This is necessary for the public gallery.
- Keep Supabase sign-ups disabled. Never put a Supabase service-role key in browser code or commit `.env.local`.
- Admin account creation and domain deployment are intentionally left for you to complete in your own accounts. The project is not online until those steps are completed.

## Contact details to update
The starter currently uses `ahmedeltiar202019@gmail.com` as a placeholder email. Replace it in `app/page.tsx` with your preferred public contact email, and add your WhatsApp link if desired.
