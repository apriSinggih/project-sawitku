<p align="center">
  <img src="assets/icon/sawitku_icon.png" alt="Logo Sawitku" width="84" />
</p>

<h1 align="center">Sawitku</h1>

<p align="center">
  Aplikasi Flutter Android <strong>offline-first</strong> untuk pencatatan manajemen kebun kelapa sawit — mulai dari pengelolaan blok lahan, pemupukan &amp; perawatan, jadwal rotasi, hingga hasil panen TBS.
</p>

<p align="center">
  <a href="https://github.com/apriSinggih/project-sawitku/actions/workflows/ci.yml">
    <img src="https://github.com/apriSinggih/project-sawitku/actions/workflows/ci.yml/badge.svg" alt="CI" />
  </a>
  <img src="https://img.shields.io/badge/Flutter-3.47%2B-02569B?logo=flutter&logoColor=white" alt="Flutter 3.47+" />
  <img src="https://img.shields.io/badge/Dart-3.13%2B-0175C2?logo=dart&logoColor=white" alt="Dart 3.13+" />
  <a href="https://github.com/apriSinggih/project-sawitku/releases/latest">
    <img src="https://img.shields.io/github/v/release/apriSinggih/project-sawitku?label=Release&color=2E6F5E" alt="GitHub Release" />
  </a>
</p>

<p align="center">
  <a href="https://github.com/apriSinggih/project-sawitku/releases/latest/download/sawitku-universal.apk">
    <img src="https://img.shields.io/badge/Download%20APK-Android%20(Universal)-2E6F5E?style=for-the-badge&logo=android&logoColor=white" alt="Download APK Android" />
  </a>
</p>

---

## Fitur Utama

- **Dashboard Analitik** — filter periode (*Bulan Ini*, *3 Bulan*, *Tahun Ini*, *Semua*) dan filter per blok; kartu **Estimasi Profit Bersih** lengkap dengan rasio arus kas, pendapatan panen, biaya perawatan, tonase TBS, pengingat jadwal 7 hari ke depan, serta grafik tren 6 bulan (*pengeluaran vs pemasukan*).
- **Manajemen Blok Lahan** — tambah, edit, dan hapus blok kebun (luas ha, jumlah pokok, tahun tanam, estimasi kerapatan pokok/ha), serta halaman detail blok berisi jadwal rotasi dan riwayat perawatan/panen.
- **Perawatan & Kalkulator Pupuk** — pencatatan pemupukan, semprot gulma, pruning, dan aktivitas lainnya; input multi-material dengan *preset* bahan umum; kalkulator dosis otomatis (`dosis/pokok × jumlah pokok`) dan estimasi sak 50 kg; serta pembaruan otomatis jadwal rotasi dalam satu transaksi database.
- **Pencatatan Panen TBS** — input jumlah janjang, berat timbangan (kg), harga TBS per kg, dan biaya panen/langsir dengan kalkulasi langsung BJR (*Berat Janjang Rata-rata*), tonase, pendapatan, dan profit bersih.
- **Desain Eucalyptus & Translucent Glassmorphism** — antarmuka kontras tinggi yang nyaman di lapangan, *floating frosted glass dock*, *frosted glass picker sheet* untuk pemilih blok/satuan/aksi, serta animasi halus yang menghormati pengaturan *reduce motion*.

## Tech Stack

| Lapisan | Teknologi |
| --- | --- |
| Framework & UI | Flutter (`Material 3`, `Icons.*_rounded`, `BackdropFilter` Glassmorphism) |
| State Management | `flutter_riverpod` + `riverpod_annotation` (`riverpod_generator`) |
| Local Database | `drift` (SQLite) + `sqlite3_flutter_libs` (*offline-first*) |
| Grafik & Visualisasi | `fl_chart` |
| Lokalisasi & Format | `flutter_localizations`, `intl` (IDR & tanggal `id_ID`) |

## Arsitektur & Struktur Folder

```text
├── .github/workflows/
│   ├── ci.yml                 # GitHub Actions (flutter analyze & flutter test)
│   └── release.yml            # Otomasi build APK & GitHub Release pada tag v*
├── assets/icon/               # Master ikon aplikasi (SVG & PNG 1024px)
├── lib/
│   ├── core/
│   │   ├── database/          # Skema Drift, DAO, dan Riverpod provider database
│   │   ├── models/            # Model domain untuk lapisan UI
│   │   ├── theme/             # Token warna Eucalyptus, radius, dan motion primitives
│   │   ├── utils/             # Formatter rupiah/tanggal/angka & kategori perawatan
│   │   └── widgets/           # GlassSurface, GlassAppBar, GlassSelectFormField, dll.
│   ├── features/
│   │   ├── dashboard/         # Analitik KPI, pengingat jadwal, grafik tren 6 bulan
│   │   ├── blok_lahan/        # CRUD blok lahan dan detail riwayat per blok
│   │   ├── perawatan/         # Pencatatan perawatan, multi-material, jadwal rotasi
│   │   └── panen/             # Pencatatan hasil panen TBS & ringkasan profit
│   └── main.dart              # Shell navigasi & floating frosted glass dock
└── test/                      # Unit test DAO, logika dashboard, dan widget test UI
```

## Prasyarat & Menjalankan Lokal

Pastikan perangkat Anda sudah terpasang:
- **Flutter SDK** `stable` (`>= 3.47`, **Dart** `^3.13.7`)
- **Android SDK** & perangkat/emulator Android

```sh
# 1. Unduh dependensi
flutter pub get

# 2. Jalankan aplikasi di perangkat/emulator
flutter run
```

Jika mengubah tabel Drift atau provider Riverpod dengan anotasi, regenerasi kode dengan:

```sh
dart run build_runner build --delete-conflicting-outputs
```

Untuk membangun APK rilis:

```sh
flutter build apk --release
```

## Pengujian & Analisis

```sh
flutter analyze
flutter test
```

Suite pengujian mencakup integritas *cascade delete* database Drift, perhitungan KPI/filter/alert dashboard, navigasi empat tab utama, serta validasi form blok lahan.

## Unduh & Instalasi APK

Unduh file APK langsung dari rilis terbaru di GitHub tanpa perlu melakukan build manual:

| Berkas | Keterangan | Tautan Unduh |
| --- | --- | --- |
| `sawitku-universal.apk` | Semua perangkat Android *(Direkomendasikan)* | [Download Universal](https://github.com/apriSinggih/project-sawitku/releases/latest/download/sawitku-universal.apk) |
| `sawitku-arm64-v8a.apk` | Android 64-bit modern *(Ukuran lebih ringan)* | [Download arm64-v8a](https://github.com/apriSinggih/project-sawitku/releases/latest/download/sawitku-arm64-v8a.apk) |
| `sawitku-armeabi-v7a.apk` | Android 32-bit lama | [Download armeabi-v7a](https://github.com/apriSinggih/project-sawitku/releases/latest/download/sawitku-armeabi-v7a.apk) |
| `SHA256SUMS.txt` | Verifikasi integritas berkas APK | [Download Checksum](https://github.com/apriSinggih/project-sawitku/releases/latest/download/SHA256SUMS.txt) |

**Cara pemasangan di Android:**
1. Unduh APK dari tautan di atas (atau kunjungi halaman [GitHub Releases](https://github.com/apriSinggih/project-sawitku/releases/latest)).
2. Ketuk file `.apk` yang selesai diunduh.
3. Izinkan instalasi aplikasi dari sumber tidak dikenal (*Install unknown apps*) jika diminta oleh sistem Android.
4. Pasang dan buka aplikasi **Sawitku**.

Untuk membuat rilis versi baru secara otomatis melalui GitHub Actions (`Release APK`):
- Push tag versi berawalan `v` (contoh: `git tag -a v1.0.0 -m "Release v1.0.0" && git push origin v1.0.0`), atau
- Jalankan workflow **Release APK** secara manual dari tab **Actions** di GitHub dengan mengisi input tag versi.
