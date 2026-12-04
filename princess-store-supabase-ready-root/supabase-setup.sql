-- Princess Store: run this entire script in Supabase SQL Editor.
create table if not exists public.products (
  id text primary key,
  code text not null unique,
  category text not null default 'كاجوال',
  name text not null,
  price numeric(12,2) not null default 0 check (price >= 0),
  fabric text not null default '',
  description text not null default '',
  colors jsonb not null default '[["افتراضي","#999999",[]]]'::jsonb,
  sizes jsonb not null default '["ون سايز"]'::jsonb,
  options jsonb,
  images jsonb not null default '[]'::jsonb,
  active boolean not null default true,
  sort_order integer not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.admin_users (
  user_id uuid primary key references auth.users(id) on delete cascade,
  created_at timestamptz not null default now()
);

alter table public.products enable row level security;
alter table public.admin_users enable row level security;

grant select on public.products to anon, authenticated;
grant insert, update, delete on public.products to authenticated;
grant select on public.admin_users to authenticated;

drop policy if exists "Public can read active products" on public.products;
create policy "Public can read active products" on public.products for select to anon, authenticated using (active = true);

drop policy if exists "Admins can read all products" on public.products;
create policy "Admins can read all products" on public.products for select to authenticated using (exists (select 1 from public.admin_users a where a.user_id = auth.uid()));

drop policy if exists "Admins can insert products" on public.products;
create policy "Admins can insert products" on public.products for insert to authenticated with check (exists (select 1 from public.admin_users a where a.user_id = auth.uid()));

drop policy if exists "Admins can update products" on public.products;
create policy "Admins can update products" on public.products for update to authenticated using (exists (select 1 from public.admin_users a where a.user_id = auth.uid())) with check (exists (select 1 from public.admin_users a where a.user_id = auth.uid()));

drop policy if exists "Admins can delete products" on public.products;
create policy "Admins can delete products" on public.products for delete to authenticated using (exists (select 1 from public.admin_users a where a.user_id = auth.uid()));

drop policy if exists "Admins can read own admin row" on public.admin_users;
create policy "Admins can read own admin row" on public.admin_users for select to authenticated using (user_id = auth.uid());

insert into public.products (id, code, category, name, price, fabric, description, colors, sizes, options, images, active, sort_order)
values
('p3', 'PS-103', 'كاجوال', 'طقم Trench Coat قطعتين (كوت وجيبة)', 880, 'الكوت: جبردين مستورد مبطن بالكامل | الجيبة: همر شتوي قريب من الشمواه', 'طقم Trench coat مكون من قطعتين: لونج كوت مستورد بقصة أوفر سايز وجيبة كلوش مطبوعة.
الكوت: جبردين مستورد مبطن بالكامل ومطعم بزراير وتوك للأحزمة باللون الأسود.
الجيبة: خامة همر شتوية قريبة من الشمواه.
المقاس: ون سايز لـ 80-85 كجم مريح وأكتر.
عرض الكوت 60 سم، طوله 125 سم.
الجيبة طول 107 سم صافي من الوسط للآخر.
تلبس لطول 170 سم مريح ولحد 90 كجم.
الجيبة تكون بنفس طبعة الطقم المعروض في صورة اللون.', '[["كحلي", "#1c2a55", ["images/coat-navy-model.jpg", "images/coat-navy.jpg"]], ["عنابي", "#6b1f33", ["images/coat-burgundy.jpg"]], ["أسود", "#222222", ["images/coat-black.jpg"]], ["بني", "#6b4a2a", ["images/coat-brown.jpg"]], ["بيج", "#d9c7a6", ["images/coat-beige.jpg"]], ["رمادي", "#9a9aa5", ["images/coat-grey.jpg"]], ["زيتي غامق", "#3e4a2a", ["images/coat-green.jpg"]]]', '["ون سايز"]', '[["الطقم كامل (قطعتين)", 880], ["الكوت فقط", 650], ["الجيبة فقط", 400]]', '[]', true, 0),
('p2', 'PS-102', 'كاجوال', 'بلوفر إندي مستورد مطعم بالجوبير', 550, 'إندي مستورد مطعم بالجوبير المطرز بالكامل', 'بلوفر إندي مستورد مطعم بالجوبير المطرز كله من الديل والأكمام وفيونكات ستان.
المقاس: ون سايز لـ 80-85 كجم.', '[["عنابي", "#6b1f33", ["images/sweater-burgundy.jpg", "images/sweater-burgundy-flat.jpg"]], ["بني", "#4a2a22", ["images/sweater-brown.jpg"]], ["وردي", "#f08fb8", ["images/sweater-pink.jpg"]], ["بيج كريمي", "#efe2b8", ["images/sweater-cream.jpg"]], ["كحلي", "#1b2a4f", ["images/sweater-navy.jpg"]], ["أصفر", "#f4e26a", ["images/sweater-yellow.jpg"]], ["أوف وايت", "#f6f1e4", ["images/sweater-offwhite.jpg"]], ["أسود", "#222222", ["images/sweater-black.jpg"]]]', '["ون سايز"]', 'null', '[]', true, 1),
('p1', 'PS-101', 'كاجوال', 'دريس إليجانت بياقة دائرية وزراير كبس', 650, '', 'دريس إليجانت مصمم بياقة دائرية وزراير كبس في نص القطعة بالكامل. من الوسط بينزل الجوانب بفرونسات من كل جنب عشان ينزل بكلوش، والشكل ده هتجسميه من الضهر بشد الكروسات بتاعته.
الأكمام بف ومطعمة بسوستة سحرية من الضهر لسهولة التلبيس.
المقاس: ون سايز لـ 80-85 كجم.
يلبس لطول 170 سم.', '[["عنابي", "#6b1f33", ["images/dress-burgundy-model.jpg", "images/dress-burgundy.jpg"]], ["أسود", "#222222", ["images/dress-black.jpg"]], ["بيج", "#cdbba0", ["images/dress-beige.jpg"]], ["بني غامق", "#4a2a22", ["images/dress-brown.jpg"]], ["موف", "#8e6b9a", ["images/dress-purple.jpg"]], ["أخضر فاتح", "#8fb08a", ["images/dress-sage.jpg"]], ["أخضر زجاجي", "#153d33", ["images/dress-darkgreen.jpg"]], ["جملي", "#9b5a24", ["images/dress-camel.jpg"]], ["زيتي", "#55612a", ["images/dress-olive.jpg"]]]', '["ون سايز"]', 'null', '[]', true, 2)
on conflict (id) do nothing;

-- Public image bucket. Upload/delete are restricted to users listed in admin_users.
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('product-images', 'product-images', true, 10485760, array['image/jpeg','image/png','image/webp'])
on conflict (id) do update set public = true;

drop policy if exists "Anyone can view product images" on storage.objects;
create policy "Anyone can view product images" on storage.objects for select to anon, authenticated using (bucket_id = 'product-images');

drop policy if exists "Admins can upload product images" on storage.objects;
create policy "Admins can upload product images" on storage.objects for insert to authenticated with check (bucket_id = 'product-images' and exists (select 1 from public.admin_users a where a.user_id = auth.uid()));

drop policy if exists "Admins can update product images" on storage.objects;
create policy "Admins can update product images" on storage.objects for update to authenticated using (bucket_id = 'product-images' and exists (select 1 from public.admin_users a where a.user_id = auth.uid())) with check (bucket_id = 'product-images' and exists (select 1 from public.admin_users a where a.user_id = auth.uid()));

drop policy if exists "Admins can delete product images" on storage.objects;
create policy "Admins can delete product images" on storage.objects for delete to authenticated using (bucket_id = 'product-images' and exists (select 1 from public.admin_users a where a.user_id = auth.uid()));
