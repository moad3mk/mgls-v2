# مجلس الشيوخ v2 — Control Panel

## الملفات
- `index.html`: لوحة تحكم عربية متجاوبة.
- `supabase.sql`: جداول قاعدة البيانات وسياسات الوصول (RLS).

## إعداد النشر
1. أنشئ مشروع Supabase.
2. افتح SQL Editor والصق محتوى `supabase.sql` وشغّله.
3. من Authentication > Providers فعّل Discord، وأدخل Discord OAuth Client ID وClient Secret.
4. في Discord Developer Portal أضف Redirect URL الذي يعرضه Supabase ضمن OAuth2 Redirects.
5. في Authentication > URL Configuration أضف رابط GitHub Pages إلى Site URL وRedirect URLs.
6. ضع Project URL و anon/public key في أول ملف `index.html` مكان `YOUR_SUPABASE_URL` و`YOUR_SUPABASE_ANON_KEY`.
7. سجّل دخولك بالموقع مرة واحدة. من Supabase Authentication > Users انسخ UUID لحسابك.
8. نفّذ في SQL Editor:
   `insert into public.dashboard_admins (user_id) values ('UUID-HERE');`
9. فعّل GitHub Pages من Settings > Pages واختر Deploy from a branch ثم main / root.

**مهم:** لا تضع Supabase service_role key أو Discord bot token في index.html. المفتاح السري سيُحفظ في متغيرات استضافة البوت فقط.

## ملاحظة الربط
الواجهة جاهزة لحفظ الإعدادات في `bot_settings`. يلزم إضافة قارئ Supabase إلى كود البوت واستخدام متغيري البيئة `SUPABASE_URL` و`SUPABASE_SERVICE_ROLE_KEY` حتى يطبّق البوت الإعدادات المحفوظة. لا تعتبر الإعدادات مطبّقة على البوت قبل إضافة هذا الربط.


## ربط اختيار القنوات ومزامنة البوت
- في استضافة البوت أضف متغيرات البيئة: `SUPABASE_URL`, `SUPABASE_ANON_KEY` (أو `SUPABASE_PUBLISHABLE_KEY`), و`SUPABASE_SERVICE_ROLE_KEY`. لا تضع المفتاح السري في GitHub أو الموقع.
- شغّل البوت على استضافة توفر منفذ HTTP عام، مع تمرير متغير `PORT` إن كانت الاستضافة تتطلبه.
- واجهة API: `GET /api/channels` وتتطلب `Authorization: Bearer <Supabase access_token>` لحساب موجود في `dashboard_admins`.
- البوت يقرأ `bot_settings` عند التشغيل ثم يزامنها كل 15 ثانية.
- في `index.html` حدّث `BOT_API_URL` إلى رابط HTTP/HTTPS العام لخدمة البوت.
- يجب أن تسمح الاستضافة بوصول HTTP إلى المنفذ؛ مجرد تشغيل بوت Discord لا ينشئ رابط API عاماً تلقائياً.
