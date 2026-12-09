<p align="center">
  <img src="assets/icon/sawitku_icon.png" alt="Logo Sawitku" width="84" />
</p>

<h1 align="center">Sawitku</h1>

<p align="center">
  Aplikasi Flutter Android <strong>offline-first</strong> untuk pencatatan manajemen kebun kelapa sawit — mulai dari pengelolaan blok lahan, pemupukan &amp; perawatan, jadwal rotasi, hingga hasil panen TBS, catatan lapangan, tabungan mandiri, dan cadangan data lokal.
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

- **Dashboard Analitik** — filter periode (*Bulan Ini*, *3 Bulan*, *Tahun Ini*, *Semua*) dan filter per blok; top bar kaca mengambang saat *scroll* dengan tombol **Sembunyikan Nominal Penghasilan**, pintasan **Catatan Cepat**, dan tombol **Cadangan** di header; kartu **Estimasi Profit Bersih** lengkap dengan rasio arus kas, pendapatan panen, biaya perawatan, biaya transport rotasi, tonase TBS, pengingat jadwal 7 hari ke depan, serta grafik tren 6 bulan (*pengeluaran vs pemasukan*).
- **Manajemen Blok Lahan** — tambah, edit, dan hapus blok kebun (luas ha, jumlah pokok, tahun tanam, estimasi kerapatan pokok/ha), serta halaman detail blok berisi jadwal rotasi dan riwayat perawatan/panen.
- **Perawatan & Jadwal Rotasi** — CRUD penuh untuk histori perawatan dan jadwal rotasi (pemupukan, semprot gulma, pruning, dan aktivitas lainnya); input multi-material dengan *preset* bahan umum; kalkulator dosis otomatis (`dosis/pokok × jumlah pokok`) dan estimasi sak 50 kg; serta pembaruan otomatis jadwal rotasi dalam satu transaksi database.
- **Pencatatan Panen TBS Lengkap** — CRUD penuh riwayat panen dengan **Berat Nett 1**, **Grading (%)**, dan **Nett 2 (Dibayar)**; **Potongan Lain** dinamis setelah grading (`kg` / `%`) maupun setelah Nett 2 (`Rp`); mode **Panen Gabungan** lintas dua blok atau lebih saat ditimbang bersamaan; perhitungan **Biaya Panen per kg (Nett 1)** (dengan opsi switch ke Total Rp); serta **Rotasi Panen** untuk mencatat biaya transport total lintas blok dan tanggal panen.
- **Catatan Bebas & Tabungan Mandiri** — tab **Catatan** untuk mencatat cepat temuan lapangan/pengingat (lengkap dengan pencarian, pin/sematkan, dan tautan blok opsional) serta sub-tab **Tabungan** (`Setor (+)` / `Tarik (-)`) yang bersifat catatan pribadi terpisah dan tidak memengaruhi data penghasilan kebun.
- **Cadangan & Pulihkan Data Lokal (`.sqlite`)** — ekspor snapshot database SQLite secara aman (`VACUUM INTO`) ke folder pilihan perangkat (*Download*, *Dokumen*, kartu SD, atau penyimpanan lokal) melalui pemilih berkas sistem (*Storage Access Framework*) tanpa koneksi internet maupun akun Google, dilengkapi validasi header/skema/integritas SQLite (`PRAGMA integrity_check`), dialog konfirmasi pemulihan, dan *rollback* otomatis jika terjadi kegagalan.
- **Desain Eucalyptus & Translucent Glassmorphism** — antarmuka kontras tinggi yang nyaman di lapangan, *floating frosted glass dock*, tombol aksi mengambang dengan ruang aman di atas navbar, *frosted glass picker sheet*, toggle privasi nominal tersimpan lokal, serta animasi halus yang menghormati pengaturan *reduce motion*.

## Tech Stack

| Lapisan | Teknologi |
| --- | --- |
| Framework & UI | Flutter (`Material 3`, `Icons.*_rounded`, `BackdropFilter` Glassmorphism) |
| State Management | `flutter_riverpod` + `riverpod_annotation` (`riverpod_generator`) |
| Local Database | `drift` (SQLite) + `sqlite3_flutter_libs` (*offline-first*) |
| Grafik & Visualisasi | `fl_chart` |
| Lokalisasi & Format | `flutter_localizations`, `intl` (IDR & tanggal `id_ID`) |
| Cadangan & Pemilih Berkas | `file_picker`, `path_provider` (ekspor & impor snapshot `.sqlite` lokal via SAF) |

## Arsitektur & Struktur Folder

```text
├── .github/workflows/
│   ├── ci.yml                 # GitHub Actions (flutter analyze & flutter test)
│   └── release.yml            # Otomasi build APK & GitHub Release pada tag v*
├── assets/icon/               # Master ikon aplikasi (SVG & PNG 1024px)
├── lib/
│   ├── app/               # SawitkuApp & SawitkuShell dengan floating frosted glass dock
│   ├── core/
│   │   ├── cloud_backup/      # Kontrak abstrak layanan cadangan cloud
│   │   ├── database/          # Skema Drift (v9), DAO, snapshot VACUUM INTO, dan helper validasi/restore SQLite
│   │   ├── extensions/        # Titik ekstensi konfigurasi aplikasi & aksi header Dashboard
│   │   ├── local_backup/      # Abstraksi & integrasi file_picker untuk Android SAF
│   │   ├── models/            # Model domain untuk lapisan UI
│   │   ├── providers/         # Provider global (privasi nominal tersimpan lokal)
│   │   ├── theme/             # Token warna Eucalyptus, radius, dan motion primitives
│   │   ├── utils/             # Formatter rupiah/privasi/tanggal/angka & kategori perawatan
│   │   └── widgets/           # GlassSurface, GlassAppBar, NominalPrivacyButton, dll.
│   ├── features/
│   │   ├── backup/            # Layar & controller Cadangan Lokal (ekspor & pulihkan .sqlite)
│   │   ├── dashboard/         # Analitik KPI, floating header bar, pengingat jadwal, grafik tren
│   │   ├── blok_lahan/        # CRUD blok lahan dan detail riwayat per blok
│   │   ├── perawatan/         # CRUD perawatan, multi-material, dan jadwal rotasi
│   │   ├── panen/             # CRUD panen (Nett 1/2, grading, potongan, gabungan, rotasi transport)
│   │   └── catatan/           # Catatan bebas (memo) dan catatan tabungan mandiri
│   ├── main.dart              # Entry point aplikasi
│   └── sawitku.dart           # Barrel export modul inti & fitur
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
flutter analyze --no-fatal-infos
flutter test
```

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