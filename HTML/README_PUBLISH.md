Terbitkan & diindeks oleh Google — langkah ringkas

1) Terbitkan laman ke hos awam (pilih satu):
   - Netlify Drop: https://app.netlify.com/drop (seret & lepaskan `site.zip`)
   - GitHub Pages: tolak fail ke repo GitHub dan aktifkan Pages (gunakan branch `main` dan folder root)
   - Vercel/Surge/Firebase: rujuk arahan sebelumnya

2) Selepas terbitkan, kemas kini `sitemap.xml` dan `robots.txt`:
   - Buka `sitemap.xml` dan gantikan setiap `REPLACE_WITH_YOUR_SITE_ROOT` dengan URL root laman anda, contohnya:
   https://whimsical-frangipane-055e6a.netlify.app
   - Dalam `robots.txt`, nyahkomen (uncomment) baris `Sitemap:` dan tetapkan kepada URL sitemap anda, contohnya:
   Sitemap: https://whimsical-frangipane-055e6a.netlify.app/sitemap.xml

Catatan penting mengenai Netlify Drop:
         https://rumahsewa.netlify.app
         - Dalam `robots.txt`, nyahkomen (uncomment) baris `Sitemap:` dan tetapkan kepada URL sitemap anda, contohnya:
         Sitemap: https://rumahsewa.netlify.app/sitemap.xml

   Catatan penting:
   - Anda telah menerbitkan laman di Netlify pada: https://rumahsewa.netlify.app
   - Pastikan laman anda tidak dilindungi kata laluan (Site settings → Access control → Public), jika tidak enjin carian tidak akan dapat mengindeksnya.
   - Untuk memastikan laman kekal online tanpa had masa, deploy terus dari akaun Netlify anda (anda sudah ada akaun) atau gunakan GitHub Pages/Vercel.

   Jika anda mahu saya bantu jadikan URL ini lebih rasmi (contoh: sambungkan repo GitHub untuk auto-deploy atau bantu hantar ke Search Console), beritahu saya dan saya akan pandu langkah demi langkah.

Contoh: Jika anda mahu saya bantu jadikan URL ini kekal, saya boleh:
- Terangkan langkah mudah untuk buat akaun Netlify dan deploy (anda perlu mendaftar dan log masuk), atau
- Bantu anda buat repo GitHub dan push semua fail supaya kita boleh deploy ke GitHub Pages atau Vercel.

Nota pengesahan Google (saya sudah tambah tag meta):
- Saya telah menambah tag pengesahan Google Search Console terus ke `TEST1.html` menggunakan token yang anda berikan.
- Di Search Console pilih kaedah "HTML tag" (URL prefix) dan klik "Verify" — Google akan mencari tag meta tersebut untuk mengesahkan pemilikan.
- Jika pengesahan gagal, pilih kaedah "HTML file": muat turun fail verification dari Search Console dan upload ke root laman di Netlify (anda boleh re-deploy dengan fail tersebut).

3) Hantar laman anda ke Google Search Console:
   - Pergi ke https://search.google.com/search-console
   - Tambah property (Domain atau URL prefix). Untuk URL prefix, masukkan root laman anda (contoh: https://your-site.netlify.app)
   - Sahkan pemilikan (Netlify/GitHub Pages menyediakan kaedah pengesahan)
   - Dalam Search Console, gunakan "URL Inspection" → masukkan halaman tertentu (contoh: /TEST1.html) → tekan "Request indexing".

4) Tunggu: Google mungkin mengambil masa beberapa jam hingga beberapa minggu untuk mengindeks halaman. Menggunakan "Request indexing" biasanya mempercepat proses.

5) Penambahbaikan pilihan untuk pengindeksan Google:
   - Pastikan setiap halaman mempunyai <title> dan <meta name="description"> yang jelas.
   - Tambah structured data (JSON-LD) jika perlu.
   - Pastikan laman mesra mudah alih dan mempunyai masa muat yang cepat.

Jika anda mahu saya:
- Kemas kini `sitemap.xml` dengan URL awam setelah anda terbitkan, atau
- Pandu anda langkah demi langkah untuk menerbitkan (Netlify atau GitHub Pages) dan bantu daftar di Search Console serta minta pengindeksan.
