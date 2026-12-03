# JOURNEX

Trading journal statis dalam satu file `index.html`, tanpa build step. Buka file tersebut di browser atau deploy folder ini ke Netlify/Vercel.

Tanpa konfigurasi Supabase, data disimpan di `localStorage` browser. Untuk login Google dan sinkronisasi cloud:

1. Isi `CFG.url` dengan Project URL Supabase dan `CFG.key` dengan anon/publishable key di `index.html`.
2. Jalankan `supabase.sql` sekali di Supabase SQL Editor.
3. Aktifkan provider Google dan atur redirect URL di Supabase serta Google Cloud.

Jangan masukkan `service_role` key, secret key, atau Google Client Secret ke `index.html`.
