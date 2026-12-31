# ANIF CONSTRUCTION PRO — Cloud Starter 1.0

## Setup (Bahasa Melayu)
1. Extract ZIP. Upload kandungan folder (bukan ZIP) ke root GitHub. Pastikan package.json dan app/ berada di root. Jangan upload .env sebenar atau API key. Tukar repo kepada Private jika perlu.
2. Supabase > SQL Editor > New query: paste kandungan supabase/setup.sql dan Run sekali. RLS mengasingkan rekod setiap pengguna. Authentication > URL Configuration: set Site URL kepada URL Vercel selepas deploy. Untuk ujian tertutup, cipta pengguna yang disahkan melalui dashboard dan matikan public signup sebelum deploy; butang Register tidak akan berfungsi apabila signup ditutup.
3. Vercel > Import repository > Next.js > root ./ > build/install defaults. Environment Variables: NEXT_PUBLIC_SUPABASE_URL, NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY (sb_publishable_...), OPENAI_API_KEY (secret baru, server only), optional OPENAI_MODEL. Jangan guna key OpenAI dalam NEXT_PUBLIC. Batalkan semua key yang pernah terdedah. Pilih Deploy. Hobby hanya untuk penggunaan peribadi bukan komersial; guna pelan sesuai sebelum penggunaan syarikat.
4. Uji login, simpan rekod, export CSV dan PDF kecil. AI dihadkan 3 permintaan sehari setiap akaun, termasuk percubaan gagal. Tetapkan had perbelanjaan API dan jangan buka signup awam tanpa kawalan tambahan. PDF dihantar ke OpenAI; hanya gunakan dokumen yang dibenarkan.

## Local development
Node.js 22, npm install, copy .env.example to .env.local and fill values, npm run dev. npm run build for production check.

## Scope / limitations
Starter implementation: private per-user cloud records, generic quantity factors, BBS weight d²/162, uniform trapezoidal earthwork section, manual rate records, CSV and AI PDF review. No shared team roles, full drawing measurement automation, official JKR/JPS rate data, survey integration, claims workflow or production security audit. AI results require professional review. Default model configurable depending on API access. No live deployment or integration test performed. SQL intended for fresh project; policies are not rerunnable without dropping existing policies.
