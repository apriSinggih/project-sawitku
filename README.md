# Sawitku

Aplikasi Flutter Android untuk pencatatan manajemen kebun sawit, dirancang
offline-first dengan Drift sebagai penyimpanan lokal.

## Menjalankan aplikasi

```sh
flutter pub get
flutter run
```

Setelah mengubah tabel Drift atau provider Riverpod, regenerasi kode dengan:

```sh
dart run build_runner build
```

## Fitur yang tersedia

- **Dashboard analitik** — filter periode (bulan ini, 3 bulan, tahun ini,
  semua) dan filter blok; KPI biaya perawatan, pendapatan, estimasi profit,
  dan tonase; pengingat jadwal 7 hari ke depan; grafik tren 6 bulan
  (pengeluaran vs pemasukan) dengan `fl_chart`.
- **Blok lahan** — tambah, edit, hapus, ringkasan luas/pokok, serta halaman
  detail berisi jadwal rotasi dan riwayat perawatan/panen per blok.
- **Perawatan** — pencatatan pemupukan, semprot gulma, pruning, dan lainnya;
  multi-material dengan preset bahan; kalkulator dosis otomatis berdasarkan
  jumlah pokok; estimasi sak 50 kg; perhitungan biaya tenaga kerja + material;
  pembaruan jadwal rotasi otomatis dalam satu transaksi.
- **Panen** — pencatatan janjang, berat TBS, harga per kg, dan biaya panen;
  perhitungan BJR, tonase, pendapatan, dan profit secara langsung.
- **UI outdoor-first** — palet hijau sawit/amber, kontras tinggi, kartu tegas,
  tombol aksi besar, dan navigasi bawah empat tab.

## Struktur

```text
lib/
├── core/
│   ├── database/          # Skema Drift, DAO, dan provider database
│   ├── models/            # Model domain untuk lapisan UI
│   ├── theme/             # Tema outdoor-first
│   ├── utils/             # Format rupiah/tanggal, kategori, parser angka
│   └── widgets/           # Widget bersama (kartu, badge, empty state, dll.)
├── features/
│   ├── dashboard/         # KPI, alert jadwal, grafik tren
│   ├── blok_lahan/        # CRUD dan detail blok
│   ├── perawatan/         # Aktivitas perawatan, material, jadwal rotasi
│   └── panen/             # Log panen dan profitabilitas
└── main.dart
```

## Pengujian

```sh
flutter analyze
flutter test
```

Tes mencakup cascade delete database, navigasi empat tab, dan validasi form
blok lahan menggunakan database SQLite in-memory.
