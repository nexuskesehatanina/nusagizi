# Mekanisme Pertemanan Mother Profile — Undangan Langsung Diterima

## Keputusan produk

Dokumen ini menetapkan **Model B** sebagai alur yang dipilih: Mother A membuat undangan, Mother B membuka tautan dan secara eksplisit menekan **Terima undangan**, lalu hubungan pertemanan langsung aktif. **A tidak perlu menyetujui ulang**; pembuatan undangan merupakan persetujuan A, sedangkan tombol Terima undangan merupakan persetujuan B. Membuka atau mem-preview tautan saja tidak membuat hubungan.

**Kebijakan penerima saat ini: siapa pun pemegang tautan boleh menerima**, termasuk orang yang mendapat tautan terusan, asalkan login, mempunyai mother profile yang sah, dan lolos validasi backend. Sistem tidak mengikat undangan ke kontak WhatsApp tertentu. Karena itu, jangan menjanjikan bahwa hanya penerima WhatsApp yang dipilih A yang dapat menebusnya.

> Dokumen ini adalah rancangan yang belum diverifikasi terhadap struktur `nusagizi_be`. Nama endpoint, tipe autentikasi, domain, nama tabel, dan lokasi integrasi adalah contoh usulan; sesuaikan setelah akses backend tersedia. Tidak ada perubahan kode Flutter/backend dalam dokumen ini.

## Alur end-to-end

```text
A login → tekan Bagikan undangan → backend membuat token undangan untuk A
→ aplikasi membuka WhatsApp dengan pesan dan tautan yang sudah terisi
→ A memilih chat dan menekan Kirim
→ pemegang tautan B membuka HTTPS App Link/Universal Link
→ B login/menyelesaikan mother profile bila perlu
→ aplikasi memvalidasi token dan menampilkan profil ringkas A
→ B menekan Terima undangan
→ backend memvalidasi A, B dan token dalam transaksi
→ token dikonsumsi dan relasi pertemanan A–B diaktifkan
→ B melihat status berhasil; A dapat menerima notifikasi informasional
```

**WhatsApp hanyalah kanal berbagi.** `whatsapp_unilink` dapat membantu menyusun URL WhatsApp dengan teks terisi, tetapi tidak membaca daftar kontak, tidak mengirim pesan otomatis, dan tidak menjamin pesan benar-benar terkirim. Sediakan pula salin tautan/share sheet serta penanganan WhatsApp tidak terpasang atau pengguna membatalkan berbagi.

## Kebijakan undangan untuk versi awal

- **Satu token = satu penerimaan yang berhasil oleh satu mother profile selain A.** A dapat membuat undangan baru untuk teman berikutnya. A boleh membagikan token yang sama ke beberapa chat, tetapi hanya penerima pertama yang berhasil menebusnya menjadi teman; penerima lainnya melihat bahwa undangan sudah dipakai.
- Token acak kriptografis, opaque, minimal 128 bit entropi; URL tidak harus memuat `mother_id`. Backend memetakan token ke profil A. Token bukan identitas pengguna dan harus diperlakukan sebagai kredensial terbatas.
- Token memiliki masa berlaku; **usulan awal 24 jam**. Backend menyimpan waktu kedaluwarsa, status dicabut/dikonsumsi, serta akun/profil penebus bila sudah dipakai. A dapat mencabut token yang masih aktif.
- **Siapa pun yang memegang URL dapat menebusnya** sampai token dipakai, dicabut, atau kedaluwarsa. Tidak ada pemeriksaan nomor WhatsApp. Kebijakan ini disengaja, bukan jaminan bahwa penerima yang benar mendapatkannya.
- Pengguna tetap harus login dan memiliki mother profile yang berhak bertindak. Bila satu akun memiliki lebih dari satu mother profile, pemilihan profil harus eksplisit dan backend memverifikasi kepemilikannya.
- Jika A dan B sudah berteman, jangan konsumsi token untuk menghasilkan relasi duplikat. Definisikan respons `already_friends` dan biarkan token tetap aktif atau cabut secara eksplisit sesuai kebijakan; untuk versi awal, **biarkan tetap aktif** agar bisa digunakan orang lain.
- Jika A mencoba menerima undangannya sendiri, tolak tanpa mengonsumsi token.
- Jika ada block antarprofil, tolak tanpa mengonsumsi token. Berteman tidak otomatis mengizinkan akses seluruh data anak/kesehatan.
- Undangan yang sudah berhasil ditebus B tidak dapat dipakai C. Retry B setelah respons hilang harus mengembalikan hasil sukses/already accepted yang konsisten, tanpa membuat hubungan kedua kali.

### Contoh risiko penerusan

```text
A mengirim tautan kepada B → B meneruskan kepada C
→ C login dan menekan Terima undangan lebih dahulu
→ C menjadi teman A; B mendapat status undangan sudah digunakan.
```

Ini konsekuensi langsung kebijakan **siapa pun pemegang tautan boleh menerima**. UI A sebaiknya menyatakan: “Siapa pun yang mendapatkan tautan ini dapat menerima undangan Anda. Tautan berlaku untuk satu orang dan dapat diteruskan.” Jangan menampilkan nomor kontak sebagai bukti identitas penebus.

## Kontrak API usulan (belum diverifikasi)

Backend **tidak boleh mempercayai dua `mother_id` yang dikirim bebas dari klien**. Identitas A ditentukan dari autentikasi saat pembuatan invite dan direkam server; identitas B dari autentikasi saat penerimaan. Apabila klien memilih profil aktif, server wajib memvalidasi kepemilikannya.

### Buat undangan

```http
POST /v1/friend-invites
Authorization: Bearer <access-token-A>
```

```json
{
  "share_url": "https://app.example.com/invite/<opaque-token>",
  "expires_at": "<UTC ISO-8601>",
  "max_uses": 1
}
```

Tanggal absolut harus dibuat backend dalam UTC; contoh domain bukan domain produksi. Jangan gunakan jam perangkat sebagai sumber keputusan kedaluwarsa.

### Lihat undangan (tanpa mutasi)

```http
GET /v1/friend-invites/<opaque-token>
Authorization: Bearer <access-token-B>
```

Respons menampilkan status dan **profil ringkas A yang aman dilihat sebelum berteman**. Resolve/GET harus read-only: preview WhatsApp, crawler, dan pemindai tautan tidak boleh menghabiskan token atau menciptakan hubungan. Jika halaman web publik memerlukan preview, gunakan respons publik dengan data yang lebih minimal; jangan tampilkan informasi privat.

### Terima undangan

```http
POST /v1/friend-invites/accept
Authorization: Bearer <access-token-B>
Content-Type: application/json

{
  "token": "<opaque-token>"
}
```

Backend mengambil A dari token, B dari sesi, mengecek semua aturan, lalu **mengonsumsi token dan membuat friendship secara atomik**. Hasil yang perlu dibedakan: `accepted`, `already_accepted_by_you` (retry), `already_friends`, `expired`, `revoked`, `used_by_another_profile`, `self_invite`, dan `not_allowed`. Gunakan kode HTTP dan kode domain yang konsisten dengan backend saat implementasi. Jangan bocorkan data sensitif lewat error.

### Cabut undangan

```http
POST /v1/friend-invites/<invite-id>/revoke
Authorization: Bearer <access-token-A>
```

Hanya pemilik undangan boleh mencabut token aktif. Server tidak boleh mencabut relasi yang sudah terbentuk hanya karena tokennya kemudian dicabut.

> Semua path/payload di atas masih **rancangan**, bukan klaim bahwa endpoint tersebut telah ada di `nusagizi_be`.

## Aturan transaksi dan data backend

Data invite minimal: ID, hash token (jika memungkinkan), ID profil A, waktu dibuat/kedaluwarsa dalam UTC, waktu/status pencabutan, batas pemakaian, ID profil penebus, dan waktu penebusan. Simpan token mentah hanya saat diperlukan untuk dibagikan; jangan tulis token ke log. Friendship menyimpan pasangan profil secara unik tanpa bergantung urutan A–B/B–A; tambahkan constraint database.

Pada penerimaan, backend perlu mencegah race dua akun dengan locking/conditional update atau transaksi dengan constraint yang sesuai: cek token aktif → klaim token → insert friendship → commit bersama. Bila insert gagal, klaim token tidak boleh tertinggal. Penanganan retry B setelah sukses harus didukung oleh data penebus dan constraint; dua penerima yang berlomba tidak boleh sama-sama berhasil.

Validasi: token sah/belum kedaluwarsa/belum dipakai, A dan B aktif, B bukan A, kepemilikan profil B, kebijakan block, dan relasi yang sudah ada. Terapkan rate limit pada pembuatan, resolve, serta penerimaan; batas jumlah undangan aktif per profil, mekanisme report/block, dan penghapusan teman. Notifikasi A setelah sukses bersifat informasional dan kegagalannya tidak boleh membatalkan friendship yang sudah committed (gunakan proses pasca-commit/outbox bila tersedia).

## Deep link dan integrasi Flutter

Gunakan tautan **HTTPS** pada domain yang terverifikasi: Android App Links (`assetlinks.json`) dan iOS Universal Links (`apple-app-site-association`). Jika aplikasi belum terpasang, sediakan landing page/store dan instruksi membuka kembali tautan setelah instalasi; App Links biasa **tidak menjamin deferred deep linking**. Jangan gunakan Firebase Dynamic Links untuk implementasi baru karena layanan itu telah dihentikan.

Rute seperti `/invite/:token` ditangani router/deep-link handler. Validasi scheme, host, path, dan panjang token; simpan pending invite selama login/onboarding, lalu resolve ulang ke backend. Tangani cold start, aplikasi yang sudah aktif, klik ganda, dan tautan yang dibuka berkali-kali. Jangan melakukan `POST accept` otomatis dari parser URL, GET, atau build widget.

[social_mother_page.dart](file:///F:/Project/ProjectLomba/nusagizi/lib/features/mother/social/presentation/pages/social_mother_page.dart) dapat menjadi tujuan tampilan preview/hasil, tetapi lebih baik pisahkan parsing deep link, auth gate, state management, use case, dan repository API. Halaman memperlihatkan nama/foto profil ringkas A dan tombol **Terima undangan**; setelah ditekan, tampilkan status berhasil atau alasan gagal yang aman. Implementasinya perlu diselaraskan dengan router dan arsitektur Flutter yang nyata.

## Privasi dan UX

- Jangan taruh data kesehatan, identitas anak, nomor telepon, atau `mother_id` yang tidak diperlukan di URL/pesan.
- Beri tahu A bahwa undangan dapat diteruskan dan digunakan siapa pun yang memperolehnya; berikan tombol cabut bila salah kirim.
- B harus melihat siapa pengundang dan menyetujui tindakan dengan tombol eksplisit.
- Penerimaan undangan hanya mengaktifkan hubungan berteman; izin melihat data sensitif tetap mengikuti aturan akses terpisah.
- Batasi profil yang terlihat pada halaman preview; token dalam URL dapat bocor lewat log, analytics, riwayat, referrer, atau screenshot. Hindari pihak ketiga di halaman preview dan gunakan kebijakan referrer yang ketat.
- Jangan meminta izin kontak hanya untuk berbagi tautan WhatsApp. WhatsApp dapat dibuka dengan pesan yang terisi, tetapi A tetap memilih penerima dan mengirim manual.

## Pengujian penerimaan

1. A membuat token, B menerima setelah login → langsung berteman tanpa persetujuan A kedua kalinya.
2. B hanya membuka/preview URL atau crawler mengakses GET → tidak berteman dan token tidak terpakai.
3. B meneruskan URL ke C; C menebus lebih dahulu → C berteman dengan A, B gagal dengan status token terpakai.
4. B menerima dua kali atau jaringan putus setelah commit → hasil konsisten, tidak ada duplikasi.
5. B dan C menerima bersamaan → hanya satu yang berhasil.
6. A mencoba menebus sendiri; akun tanpa profil sah; relasi sudah ada; block → ditangani tanpa konsumsi token yang keliru.
7. Token kedaluwarsa, dicabut, salah, atau sudah dipakai → status aman dan jelas.
8. WhatsApp tidak terpasang, share dibatalkan, aplikasi belum terpasang, belum login, cold/warm start → alur tidak kehilangan konteks tanpa pemberitahuan.
9. Upaya mengirim ID profil pihak lain atau mengubah owner invite → ditolak backend.
10. Notifikasi gagal → friendship tetap aktif; kesalahan tidak menimbulkan hubungan parsial.

## Langkah lanjutan sebelum implementasi

Setelah `nusagizi_be` dapat diakses, verifikasi autentikasi dan kepemilikan mother profile, struktur modul sosial, skema relasi pertemanan yang sudah ada, pola migrasi/transaction, standar endpoint/error/UTC, serta infrastruktur notifikasi. Baru kemudian sesuaikan nama endpoint, model data, dan lapisan Flutter dalam rancangan ini. **Jangan menganggap usulan API di atas sudah tersedia.**
