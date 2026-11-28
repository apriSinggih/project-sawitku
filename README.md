# Sawitku

Aplikasi Flutter Android untuk pencatatan manajemen kebun sawit, dirancang
offline-first dengan Drift sebagai penyimpanan lokal.

## Menjalankan aplikasi

```sh
flutter pub get
flutter run
```

Setelah mengubah tabel Drift atau Riverpod provider, regenerasi kode dengan:

```sh
dart run build_runner build --delete-conflicting-outputs
```

## Fondasi saat ini

- Database SQLite lokal dengan tabel blok lahan, aktivitas perawatan, detail
  material, jadwal rotasi, dan log panen.
- Foreign key dengan cascade delete untuk data turunan.
- DAO per fitur, Riverpod provider untuk lifecycle database, dan navigasi utama
  Dashboard, Perawatan, Panen, serta Blok Lahan.
- Format locale tanggal Indonesia sudah diinisialisasi.

Layar CRUD, kalkulasi dashboard, dan alur transaksi akan dibangun di atas
fondasi ini.
# project-sawitku
