-- مجلس الشيوخ v2 - Supabase schema
create table if not exists public.bot_settings (
  id text primary key default 'main',
  config jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);
alter table public.bot_settings enable row level security;

create table if not exists public.dashboard_admins (
  user_id uuid primary key references auth.users(id) on delete cascade,
  created_at timestamptz not null default now()
);
alter table public.dashboard_admins enable row level security;

-- كل مستخدم يقدر يشوف فقط عضويته في قائمة المدراء.
create policy "admins can read own membership"
on public.dashboard_admins for select
to authenticated
using (auth.uid() = user_id);

-- المدراء المضافون فقط يقدروا يقروا ويعدلوا إعدادات البوت.
create policy "dashboard admins can read settings"
on public.bot_settings for select
to authenticated
using (exists (select 1 from public.dashboard_admins a where a.user_id = auth.uid()));

create policy "dashboard admins can insert settings"
on public.bot_settings for insert
to authenticated
with check (exists (select 1 from public.dashboard_admins a where a.user_id = auth.uid()));

create policy "dashboard admins can update settings"
on public.bot_settings for update
to authenticated
using (exists (select 1 from public.dashboard_admins a where a.user_id = auth.uid()))
with check (exists (select 1 from public.dashboard_admins a where a.user_id = auth.uid()));

insert into public.bot_settings (id, config)
values ('main', '{}'::jsonb)
on conflict (id) do nothing;

-- بعد أول تسجيل دخول Discord، أضف UUID الخاص بحسابك هكذا:
-- insert into public.dashboard_admins (user_id) values ('ضع-هنا-auth-user-uuid');
