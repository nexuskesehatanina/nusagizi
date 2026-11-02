# Kamus Penamaan & Kosakata Input

> Dokumen ini **dibuat otomatis** dari `data/kamus.json`, `data/bahan_kategori.tsv`, dan `data/safety.json`. Jangan diedit langsung; ubah datanya lalu jalankan `python -m mpasi.dok_kamus`.

Kamus mengatur semua nama yang **ditulis** pengguna (kode alergi, nama bahan) dan yang **dilihat** pengguna (judul masakan). Isinya ada di [`data/kamus.json`](data/kamus.json).

## Daftar Isi

1. [Kode alergi](#1-kode-alergi)
2. [Alias nama bahan](#2-alias-nama-bahan)
3. [Nama di judul masakan](#3-nama-di-judul-masakan)
4. [Mengubah kamus](#4-mengubah-kamus)
5. [Catatan dokter: prioritas dan yang dihindari](#5-catatan-dokter-prioritas-dan-yang-dihindari)

---

## 1. Kode alergi

Dipakai di `all_child.json`, field `alergi`. Tulis kodenya **persis** dengan huruf kapital, mis. `"alergi": ["TELUR", "KEDELAI"]`.

### Ringkasan

Pemetaan di `data/kamus.json` (kode Indonesia -> kode keluarga internal di `safety.json`):

```json
"alergi": {
  "SUSU": "MILK",
  "TELUR": "EGG",
  "IKAN": "FISH",
  "UDANG_KERANG": "SHELLFISH",
  "KACANG_TANAH": "PEANUT",
  "KACANG_POHON": "TREE_NUT",
  "KEDELAI": "SOY",
  "GANDUM": "WHEAT_GLUTEN",
  "WIJEN": "SESAME",
  "UNGGAS": "POULTRY_MEAT",
  "DAGING_MERAH": "RED_MEAT",
  "KELAPA": "COCONUT"
}
```

| Kode | Alergi terhadap | Jumlah bahan diblokir |
| :--- | :--- | :-: |
| `SUSU` | Susu sapi dan olahannya | 4 |
| `TELUR` | Telur | 1 |
| `IKAN` | Ikan | 11 |
| `UDANG_KERANG` | Udang, kerang, kepiting, cumi (krustasea & moluska) | 1 |
| `KACANG_TANAH` | Kacang tanah | 1 |
| `KACANG_POHON` | Kacang pohon (mete, almond, hazelnut) | 0 |
| `KEDELAI` | Kedelai dan olahannya | 3 |
| `GANDUM` | Gandum / gluten | 3 |
| `WIJEN` | Wijen | 0 |
| `UNGGAS` | Daging unggas | 2 |
| `DAGING_MERAH` | Daging merah | 2 |
| `KELAPA` | Kelapa | 2 |

### Bahan per kode alergi

Bahan di bawah ini **tidak pernah** muncul di menu anak dengan alergi itu: tidak sebagai bahan utama, tidak sebagai pengganti, dan tidak di dalam resep selingan.

#### `SUSU` — Susu sapi dan olahannya

- **Bahan di database:** Susu sapi, Susu kambing, Yogurt plain, Keju
- **Cara ditentukan:** KODE berawalan `JR`, `JP`; nama memuat "mentega"; nama memuat "ghee"; nama memuat "keju"; nama memuat "yogurt"; nama memuat "susu"; nama memuat "yoghurt".
- **Salah tulis yang dikenali** (ditolak, dengan saran kode ini): `SUSU_SAPI`
- **Kode lama:** `MILK` (masih diterima, dengan peringatan)

#### `TELUR` — Telur

- **Bahan di database:** Telur ayam ras
- **Cara ditentukan:** KODE berawalan `HR`, `HP`; nama memuat "mi telur"; nama memuat "telur".
- **Salah tulis yang dikenali** (ditolak, dengan saran kode ini): `TELOR`
- **Kode lama:** `EGG` (masih diterima, dengan peringatan)

#### `IKAN` — Ikan

- **Bahan di database:** Ikan mujahir, Ikan bawal, Ikan cakalang, Ikan sarden, Ikan patin, Ikan mas, Ikan teri, Ikan kembung, Ikan bandeng, Ikan lele, Ikan nila
- **Cara ditentukan:** nama memuat "ikan"; nama memuat "belut"; nama memuat "minyak ikan"; nama memuat "kecap ikan"; nama memuat "terasi"; nama memuat "salmon"; nama memuat "tuna"; nama memuat "tongkol".
- **Kode lama:** `FISH` (masih diterima, dengan peringatan)

#### `UDANG_KERANG` — Udang, kerang, kepiting, cumi (krustasea & moluska)

- **Bahan di database:** Udang vaname
- **Cara ditentukan:** nama memuat "minyak krill"; nama memuat "terasi"; nama memuat "petis"; nama memuat "udang"; nama memuat "kerang"; nama memuat "kepiting"; nama memuat "cumi"; nama memuat "gurita".
- **Salah tulis yang dikenali** (ditolak, dengan saran kode ini): `KEPITING`, `KERANG`, `SEAFOOD`, `UDANG`
- **Kode lama:** `SHELLFISH` (masih diterima, dengan peringatan)

#### `KACANG_TANAH` — Kacang tanah

- **Bahan di database:** Kacang tanah
- **Cara ditentukan:** nama memuat "kacang tanah"; nama memuat "minyak kacang tanah".
- **Salah tulis yang dikenali** (ditolak, dengan saran kode ini): `KACANG`
- **Kode lama:** `PEANUT` (masih diterima, dengan peringatan)

#### `KACANG_POHON` — Kacang pohon (mete, almond, hazelnut)

- **Bahan di database:** _belum ada bahan di database_
- **Cara ditentukan:** nama memuat "kacang mete"; nama memuat "kacang almond"; nama memuat "kacang hazelnut".
- **Kode lama:** `TREE_NUT` (masih diterima, dengan peringatan)

#### `KEDELAI` — Kedelai dan olahannya

- **Bahan di database:** Kacang kedelai, Tempe kedelai murni, Tahu
- **Cara ditentukan:** nama memuat "kacang kedelai"; nama memuat "tahu"; nama memuat "tempe"; nama memuat "oncom"; nama memuat "kecap"; nama memuat "tauco"; nama memuat "edamame"; nama memuat "minyak kedelai".
- **Salah tulis yang dikenali** (ditolak, dengan saran kode ini): `KEDELE`, `TAHU`, `TEMPE`
- **Kode lama:** `SOY` (masih diterima, dengan peringatan)

#### `GANDUM` — Gandum / gluten

- **Bahan di database:** Roti tawar, Roti gandum, Tortilla gandum
- **Cara ditentukan:** nama memuat "tepung terigu"; nama memuat "mi telur"; nama memuat "makaroni"; nama memuat "roti"; nama memuat "gandum"; nama memuat "tortilla".
- **Salah tulis yang dikenali** (ditolak, dengan saran kode ini): `GLUTEN`, `TERIGU`
- **Kode lama:** `WHEAT_GLUTEN` (masih diterima, dengan peringatan)

#### `WIJEN` — Wijen

- **Bahan di database:** _belum ada bahan di database_
- **Cara ditentukan:** nama memuat "biji wijen"; nama memuat "minyak wijen".
- **Kode lama:** `SESAME` (masih diterima, dengan peringatan)

#### `UNGGAS` — Daging unggas

- **Bahan di database:** Daging Ayam, Hati Ayam
- **Cara ditentukan:** nama memuat "daging ayam"; nama memuat "daging bebek"; nama memuat "hati ayam".
- **Salah tulis yang dikenali** (ditolak, dengan saran kode ini): `AYAM`, `BEBEK`
- **Kode lama:** `POULTRY_MEAT` (masih diterima, dengan peringatan)

#### `DAGING_MERAH` — Daging merah

- **Bahan di database:** Daging Sapi, Hati Sapi
- **Cara ditentukan:** nama memuat "daging sapi"; nama memuat "hati sapi"; nama memuat "daging kambing"; nama memuat "daging domba".
- **Salah tulis yang dikenali** (ditolak, dengan saran kode ini): `KAMBING`, `SAPI`
- **Kode lama:** `RED_MEAT` (masih diterima, dengan peringatan)

#### `KELAPA` — Kelapa

- **Bahan di database:** Santan (dengan air), Minyak kelapa
- **Cara ditentukan:** nama memuat "santan"; nama memuat "kelapa".
- **Salah tulis yang dikenali** (ditolak, dengan saran kode ini): `SANTAN`
- **Kode lama:** `COCONUT` (masih diterima, dengan peringatan)

### Bukan alergen

Nama berikut memuat kata yang mirip alergen tetapi **tidak** diblokir:

- "kacang panjang" (mis. bukan alergen kacang tanah)
- "kacang polong" (mis. bukan alergen kacang tanah)
- "kacang hijau" (mis. bukan alergen kacang tanah)

Pengelompokan ditentukan oleh **aturan** di `data/safety.json` (blok `allergen_families`), bukan daftar tetap. Bahan baru yang namanya cocok (mis. "Ikan tuna") otomatis ikut diblokir. Pemeriksaan alergi dilakukan tiga kali: saat memilih bahan, saat memilih pengganti, dan pada menu jadi.

---

## 2. Alias nama bahan

Nama sehari-hari yang boleh ditulis di `bahan_sendiri.json`, `bahan_prioritas`, dan `pantangan_bahan` (catatan dokter). Huruf besar-kecil dan spasi berlebih diabaikan.

Selain alias, nama berikut juga selalu diterima: nama pendek sebelum koma (`"Tahu"`), nama lengkap (`"Tahu, mentah"`), dan KODE (`"CP061"`). Bila alias sama dengan nama pendek bahan lain, **alias yang menang**.

### Buah

| Tulis | Menjadi | KODE |
| :--- | :--- | :--- |
| `apel` | Apel malang | `ER003` |
| `buah naga` | Buah Naga Merah | `ER012` |
| `naga` | Buah Naga Merah | `ER012` |
| `jambu` | Jambu biji | `ER031` |
| `jeruk` | Jeruk manis | `ER039` |
| `nangka` | Nangka masak pohon | `ER071` |
| `pisang` | Pisang mas | `ER087` |

### Hewan Air Tawar

| Tulis | Menjadi | KODE |
| :--- | :--- | :--- |
| `lele` | Ikan lele | `GR205` |
| `mujahir` | Ikan mujahir | `GR048` |
| `mujair` | Ikan mujahir | `GR048` |
| `nila` | Ikan nila | `GR206` |
| `patin` | Ikan patin | `GR053` |

### Hewan Laut

| Tulis | Menjadi | KODE |
| :--- | :--- | :--- |
| `bandeng` | Ikan bandeng | `GR203` |
| `bawal` | Ikan bawal | `GR012` |
| `cakalang` | Ikan cakalang | `GR019` |
| `kembung` | Ikan kembung | `GR202` |
| `sarden` | Ikan sarden | `GR057` |
| `teri` | Ikan teri | `GR068` |
| `udang` | Udang vaname | `GR204` |

### Kacang/Biji

| Tulis | Menjadi | KODE |
| :--- | :--- | :--- |
| `chia` | Biji chia | `CR200` |
| `kedelai` | Kacang kedelai | `CR017` |

### Kacang/Biji (Olahan)

| Tulis | Menjadi | KODE |
| :--- | :--- | :--- |
| `tempe` | Tempe kedelai murni | `CP077` |

### Mamalia

| Tulis | Menjadi | KODE |
| :--- | :--- | :--- |
| `sapi` | Daging Sapi | `FR024` |

### Minyak/Lemak

| Tulis | Menjadi | KODE |
| :--- | :--- | :--- |
| `minyak` | Minyak goreng sawit | `KR015` |
| `minyak goreng` | Minyak goreng sawit | `KR015` |
| `minyak sawit` | Minyak goreng sawit | `KR015` |
| `olive oil` | Minyak zaitun | `KR014` |
| `zaitun` | Minyak zaitun | `KR014` |
| `santan` | Santan (dengan air) | `KP003` |

### Sayur

| Tulis | Menjadi | KODE |
| :--- | :--- | :--- |
| `kelor` | Daun kelor | `DR038` |
| `kol` | Daun kubis | `DR044` |
| `kubis` | Daun kubis | `DR044` |
| `jagung` | Jagung manis | `DR202` |
| `jamur` | Jamur tiram | `DR212` |
| `kapri` | Kapri muda | `DR211` |
| `kembang kol` | Kool kembang | `DR113` |
| `kol kembang` | Kool kembang | `DR113` |
| `ketimun` | Mentimun | `DR209` |
| `timun` | Mentimun | `DR209` |
| `gambas` | Oyong/gambas | `DR205` |
| `oyong` | Oyong/gambas | `DR205` |
| `pak choy` | Pakcoy | `DR206` |
| `pakchoy` | Pakcoy | `DR206` |
| `tauge` | Tauge kacang hijau | `DR207` |
| `toge` | Tauge kacang hijau | `DR207` |
| `tomat` | Tomat merah | `DR161` |

### Serealia

| Tulis | Menjadi | KODE |
| :--- | :--- | :--- |
| `beras` | Beras giling | `AR001` |
| `beras putih` | Beras giling | `AR001` |
| `nasi` | Beras giling | `AR001` |
| `nasi putih` | Beras giling | `AR001` |
| `beras ketan` | Beras ketan putih tumbuk | `AR008` |
| `ketan` | Beras ketan putih tumbuk | `AR008` |
| `beras merah` | Beras tumbuk merah | `AR013` |
| `nasi merah` | Beras tumbuk merah | `AR013` |

### Serealia (Olahan)

| Tulis | Menjadi | KODE |
| :--- | :--- | :--- |
| `roti` | Roti tawar | `AP004` |
| `mocaf` | Tepung mocaf | `AP003` |
| `tapioka` | Tepung tapioka | `AP002` |
| `tortilla` | Tortilla gandum | `AP006` |

### Susu/Olahan Susu

| Tulis | Menjadi | KODE |
| :--- | :--- | :--- |
| `susu` | Susu sapi | `JR006` |
| `yoghurt` | Yogurt plain | `JR200` |
| `yogurt` | Yogurt plain | `JR200` |

### Umbi

| Tulis | Menjadi | KODE |
| :--- | :--- | :--- |
| `ketela` | Ketela pohon/ singkong | `BR016` |
| `singkong` | Ketela pohon/ singkong | `BR016` |
| `ubi kuning` | Ubi jalar | `BR028` |
| `ubi merah` | Ubi jalar merah | `BR030` |
| `ubi putih` | Ubi jalar putih | `BR031` |
| `ubi ungu` | Ubi jalar ungu | `BR200` |

### Unggas

| Tulis | Menjadi | KODE |
| :--- | :--- | :--- |
| `ayam` | Daging Ayam | `FR005` |
| `telur` | Telur ayam ras | `HR002` |
| `telur ayam` | Telur ayam ras | `HR002` |

**Sengaja tanpa alias** karena ambigu: `ubi` (putih, kuning, merah, ungu), `labu` (siam, kuning, air), `hati` (ayam, sapi). Tulis lebih lengkap, mis. `"ubi ungu"`, `"hati ayam"`.

---

## 3. Nama di judul masakan

Hanya mengubah judul (`resep_nama`, `jenis_masakan`). Nama di daftar bahan tetap nama database.

| Nama database | Ditampilkan |
| :--- | :--- |
| tempe kedelai murni | Tempe |
| telur ayam ras | Telur |

Sebutan nasi (tekstur padat; bayi tetap "Bubur"):

| Jenis beras | Ditampilkan |
| :--- | :--- |
| beras giling | Nasi putih |
| beras tumbuk merah | Nasi merah |
| beras jagung kuning | Nasi jagung |
| beras ketan putih tumbuk | Nasi ketan |

---

## 4. Mengubah kamus

1. Edit `data/kamus.json`. Kunci alias, nama tampil, dan nasi ditulis huruf kecil; kode alergi huruf kapital.
2. Jalankan `python mpasi/validasi_data.py`. Pemeriksaan ini menangkap alias ke KODE yang tidak ada, kode alergi ke keluarga yang tidak ada, keluarga tanpa kode Indonesia, kunci dobel, dan alias yang menimpa nama bahan lain.
3. Jalankan `python -m mpasi.dok_kamus` untuk memperbarui dokumen ini.

Menambah bahan yang termasuk alergen tidak perlu mengubah kamus selama namanya cocok dengan aturan di `data/safety.json`. Periksa bagian [Bahan per kode alergi](#bahan-per-kode-alergi) setelah memperbarui dokumen ini untuk memastikannya.

---

## 5. Catatan dokter: prioritas dan yang dihindari

Kosakata untuk `bahan_prioritas`, `cara_masak_prioritas`, `pantangan_bahan`, `bumbu_dihindari`, dan `cara_masak_dihindari` di `catatan_dokter.json`. Format lengkap ada di [PANDUAN_INPUT.md bagian 4](PANDUAN_INPUT.md#4-catatan_dokterjson--catatan-konsultasi-dokter-opsional).

### 5.1 Bahan prioritas

```json
"bahan_prioritas": [ { "bahan": "Telur", "maks_per_minggu": 3 },
                     { "bahan": "Bayam", "maks_per_minggu": "setiap_hari" } ]
```

- `bahan`: alias, nama pendek, nama lengkap, atau KODE (lihat [bagian 2](#2-alias-nama-bahan)).
- `maks_per_minggu`: angka 1-7 atau `"setiap_hari"` (= 7). Dihitung per hari: diusahakan muncul **tepat** sebanyak itu, tidak pernah lebih.
- Prioritas mengalahkan aturan variasi, tetapi **tidak** mengalahkan alergi, usia minimum cara masak, batas nitrat, dan batas porsi hati.

Bahan yang boleh diprioritaskan, per slot (alias dalam kurung):

| Slot | Ditempatkan di | Bahan |
| :--- | :--- | :--- |
| `karbo` | serealia di sarapan, umbi di siang | Beras giling (beras, beras putih, nasi, nasi putih), Beras jagung kuning, Beras ketan putih tumbuk (beras ketan, ketan), Beras tumbuk merah (beras merah, nasi merah), Kentang, Ketela pohon/ singkong (ketela, singkong), Ubi jalar (ubi kuning), Ubi jalar merah (ubi merah), Ubi jalar putih (ubi putih), Ubi jalar ungu (ubi ungu) |
| `protein` | salah satu sesi utama | Daging Ayam (ayam), Daging Sapi (sapi), Hati Ayam, Hati Sapi, Ikan bandeng (bandeng), Ikan bawal (bawal), Ikan cakalang (cakalang), Ikan kembung (kembung), Ikan lele (lele), Ikan mas, Ikan mujahir (mujahir, mujair), Ikan nila (nila), Ikan patin (patin), Ikan sarden (sarden), Ikan teri (teri), Tahu, Telur ayam ras (telur, telur ayam), Tempe kedelai murni (tempe), Udang vaname (udang) |
| `lemak` | seluruh hari | Minyak goreng sawit (minyak, minyak goreng, minyak sawit), Minyak kelapa, Minyak zaitun (olive oil, zaitun), Santan (dengan air) (santan) |
| `sayur` | sesi pertama | Bayam, Brokoli, Buncis, Daun kelor (kelor), Daun kubis (kol, kubis), Daun singkong, Jagung manis (jagung), Jamur tiram (jamur), Kacang panjang, Kangkung, Kapri muda (kapri), Kool kembang (kembang kol, kol kembang), Labu air, Labu kuning, Labu siam, Lobak, Mentimun (ketimun, timun), Oyong/gambas (gambas, oyong), Pakcoy (pak choy, pakchoy), Sawi, Tauge kacang hijau (tauge, toge), Terong, Tomat merah (tomat), Wortel |
| `buah` | selingan 1 | Alpukat, Apel malang (apel), Buah Naga Merah (buah naga, naga), Jambu biji (jambu), Jeruk manis (jeruk), Mangga, Melon, Nanas, Nangka masak pohon (nangka), Pepaya, Pisang mas (pisang), Salak, Semangka |

### 5.2 Cara masak (prioritas dan dihindari)

```json
"cara_masak_prioritas": [ { "cara": "Rebus", "maks_per_minggu": 4 } ],
"cara_masak_dihindari": [ "Goreng" ]
```

| Cara | Ejaan yang diterima | Usia minimum | Bahan yang bisa dimasak dengan cara ini |
| :--- | :--- | :-: | :--- |
| Kukus | `dikukus`, `kukus`, `steam` | 6 bulan | Ayam, Bayam, Brokoli, Daging Sapi, Daun Kelor, Daun Kubis, Daun Singkong, Hati Ayam, Hati Sapi, Ikan, Jagung, Kangkung, Kembang Kol, Kentang, Labu Kuning, Nasi, Pakcoy, Sawi, Sayuran lain, Tahu, Telur, Tempe, Terong, Ubi, Udang, Wortel |
| Rebus | `direbus`, `rebus` | 6 bulan | Ayam, Bayam, Brokoli, Daging Sapi, Daun Kelor, Daun Kubis, Daun Singkong, Hati Ayam, Hati Sapi, Ikan, Jagung, Kangkung, Kembang Kol, Kentang, Labu Kuning, Nasi, Pakcoy, Sawi, Sayuran lain, Tahu, Telur, Tempe, Terong, Ubi, Udang, Wortel |
| Tumis | `ditumis`, `tumis` | 12 bulan | Ayam, Bayam, Brokoli, Daging Sapi, Daun Kelor, Daun Kubis, Daun Singkong, Hati Ayam, Hati Sapi, Ikan, Kangkung, Kembang Kol, Kentang, Labu Kuning, Pakcoy, Sawi, Sayuran lain, Tahu, Telur, Tempe, Terong, Udang, Wortel |
| Goreng | `deep fry`, `digoreng`, `digoreng (deep fry)`, `goreng`, `goreng (deep fry)` | 12 bulan | Ayam, Daging Sapi, Ikan, Kentang, Tahu, Tempe |
| Orak-arik | `orak arik`, `orak-arik` | 6 bulan | Telur |
| Panggang | `dipanggang`, `oven`, `panggang` | - | _belum ada di matriks cara masak_ |

- Cara masak prioritas dipakai untuk **protein**.
- Menghindari 5 cara atau lebih ditolak (menu tidak bisa dimasak).
- Cara di bawah usia minimum anak tidak pernah dipakai, walau diprioritaskan; validasi memberi peringatan bahwa prioritas itu tidak akan terpenuhi.
- Goreng tetap dibatasi 2x per minggu.
- Nama bahan di kolom terakhir adalah kelompok di matriks `data/makanan/metode_masak.tsv` (mis. "Ikan" untuk semua ikan, "Sayuran lain" untuk sayur tanpa baris khusus).

### 5.3 Bumbu yang bisa dihindari

```json
"bumbu_dihindari": [ "Bawang putih", "Garam" ]
```

| Bumbu | Dipakai di |
| :--- | :--- |
| Air | resep selingan / marinasi |
| Air jeruk nipis | resep selingan / marinasi |
| Baking powder | resep selingan / marinasi |
| Bawang merah | cara masak |
| Bawang putih | cara masak |
| Daun bawang | cara masak |
| Daun salam | resep selingan / marinasi |
| Garam | batas garam (menjadi 0 g) |
| Gula | batas gula (menjadi 0 g) |
| Jahe | cara masak |
| Jeruk nipis | marinasi |
| Kayu manis | cara masak |
| Kayu manis batang | resep selingan / marinasi |
| Ketumbar | cara masak |
| Kunyit | cara masak |
| Lemon | marinasi |
| Lengkuas | resep selingan / marinasi |
| Merica | resep selingan / marinasi |
| Nanas | marinasi |

- Dicocokkan dengan **potongan kata**, huruf besar-kecil diabaikan: `"Bawang"` menghindari bawang putih, bawang merah, dan daun bawang.
- `Garam` / `Gula` membuat batas garam/gula sesi itu 0 g.
- Nama yang mirip sekali dengan bumbu di atas (mis. `"Bawang merh"`) ditolak dengan saran. Nama yang tidak ada sama sekali (mis. `"Kecap manis"`) hanya diberi peringatan, karena memang tidak pernah dipakai sistem.

### 5.4 Pantangan bahan

```json
"pantangan_bahan": [ "Udang", "Nasi" ]
```

- Dicocokkan dengan potongan kata pada nama bahan: `"Udang"` memblokir semua bahan yang namanya memuat "udang" (bahan utama, pengganti, dan resep selingan).
- Alias kamus ikut berlaku: `"Nasi"` memblokir beras giling.
- Untuk alergi sungguhan pakai `alergi` di `all_child.json` (lihat [bagian 1](#1-kode-alergi)); kode alergi memblokir seluruh keluarga bahan dan berlaku selamanya.
