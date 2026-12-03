# JOURNEX

Trading journal statis tanpa build step. Buka `index.html` di browser atau deploy folder ini ke Netlify/Vercel. `logo.svg` menyediakan versi mandiri 512 x 512 dari desain yang sama dengan logo dan favicon inline aplikasi.

Fitur meliputi beberapa akun trading dengan modal awal yang bisa diedit, jurnal trade per akun, serta tema Navy, Emerald, Violet, Gold, dan Terang. Modal akun dapat diperbarui melalui menu Kelola akun; trade pada akun tersebut akan dihitung ulang.

Tanpa konfigurasi Supabase, data disimpan di `localStorage` browser. Untuk login Google dan sinkronisasi cloud:

1. Isi `CFG.url` dengan Project URL Supabase dan `CFG.key` dengan anon/publishable key di `index.html`.
2. Jalankan `supabase.sql` sekali di Supabase SQL Editor.
3. Aktifkan provider Google dan atur redirect URL di Supabase serta Google Cloud.

Jangan masukkan `service_role` key, secret key, atau Google Client Secret ke `index.html`.
