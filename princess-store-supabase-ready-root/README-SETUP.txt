# Princess Store – Supabase Admin Upgrade

## Files
- `index.html`: existing storefront, now loads active products from Supabase (keeps built-in products as a fallback).
- `admin.html`: password-protected admin dashboard.
- `supabase-setup.sql`: creates tables, RLS policies, public product image bucket, and imports the three existing products.
- `images/`: original product images and logo.

## Setup
1. In Supabase Dashboard, open SQL Editor, create a new query, paste all of `supabase-setup.sql`, and Run.
2. In Authentication → Providers / Sign In, disable public signups (email/password sign-in stays enabled).
3. In Authentication → Users, add your admin user using your email and a strong password.
4. Copy that user's UUID (User ID).
5. In SQL Editor, run: `insert into public.admin_users (user_id) values ('PASTE-USER-UUID-HERE');`
6. Deploy all project files to the existing Vercel project. Keep the `images` folder at the same level as `index.html`.
7. Open `/admin.html`, sign in, and manage products.

## Important
- The publishable key is intended for browser use. Never put a Supabase secret/service_role key in these files.
- RLS is enabled. Anonymous visitors can only read active products. Product writes and Storage uploads/deletes require an authenticated user whose UUID is present in `admin_users`.
- New uploaded images are stored in the `product-images` public bucket. Public read is intentional so storefront visitors can view product photos.
- The storefront uses the three imported products if the products query returns no rows or the database is temporarily unavailable.
