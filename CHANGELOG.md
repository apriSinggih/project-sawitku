# Changelog

## [1.2.1] - 2026-12-09

### Perbaikan & Rilis
- **Konfigurasi Signing Release Permanen (Android)**: build APK rilis di GitHub Actions kini ditandatangani menggunakan keystore permanen yang tervalidasi (dengan fallback `debug` khusus build lokal) agar pembaruan APK pada rilis-rilis berikutnya dapat langsung menimpa versi sebelumnya tanpa konflik paket.

## [1.2.0] - 2026-12-09

### Fitur Baru
- **Cadangan & Pulihkan Data Lokal (`.sqlite`)**: ekspor snapshot utuh database lokal secara aman (`VACUUM INTO`) ke folder pilihan perangkat (*Download*, *Dokumen*, kartu SD, atau penyimpanan lokal) melalui pemilih berkas sistem (*Storage Access Framework*) tanpa koneksi internet maupun akun Google, serta pulihkan kembali langsung dari file cadangan.
- **Validasi Integritas & Rollback Otomatis**: setiap file cadangan diperiksa header SQLite, versi skema (`user_version`), `PRAGMA integrity_check`, dan kelengkapan tabel Sawitku sebelum dialog konfirmasi pemulihan; proses pemulihan menggunakan *staging* dan *rollback* otomatis jika terjadi kegagalan.
- **Pintasan Cadangan di Dashboard & Riwayat Waktu Backup**: tombol **Cadangan** di header Dashboard menuju layar *Cadangan Lokal* lengkap dengan informasi waktu cadangan terakhir yang tersimpan lokal.

### Peningkatan Arsitektur & Pengujian
- Ekstraksi shell aplikasi (`SawitkuApp` / `SawitkuShell`), titik ekstensi identitas & aksi header Dashboard (`sawitkuAppConfigProvider`, `dashboardHeaderActionsProvider`), serta kontrak `CloudBackupService` untuk kemudahan pengembangan aplikasi turunan.
- Penambahan unit test dan widget test untuk validasi/restore database SQLite, titik ekstensi, dan alur ekspor/pulihkan cadangan lokal.

## [1.1.0] - 2026-12-08

### Fitur Baru
- **CRUD Lengkap Perawatan & Panen**: tambah, edit, dan hapus histori perawatan, jadwal rotasi perawatan, serta riwayat panen.
- **Nett 1, Grading & Nett 2**: hitung potongan grading (%) otomatis dari timbangan Nett 1 ke berat dibayar Nett 2.
- **Potongan Lain Dinamis**: tambah potongan tambahan setelah grading (`kg` / `%`) maupun setelah Nett 2 (`Rp`) pada setiap catatan panen.
- **Panen Gabungan Multi-Blok**: catat satu timbangan panen dari dua atau lebih blok secara bersamaan tanpa memaksa pemisahan berat per blok.
- **Rotasi Panen & Biaya Transport Total**: kelompokkan beberapa catatan panen lintas blok dan tanggal untuk mencatat satu biaya transport total beserta analisis transport/kg dan profit bersih rotasi.
- **Biaya Panen per kg (Nett 1)**: hitung biaya panen otomatis dari tarif `Rp/kg × Berat Nett 1` dengan opsi beralih ke `Total (Rp)`.
- **Tab Catatan & Tabungan Mandiri**: catat memo bebas lapangan (dengan pin/sematkan & pencarian), pintasan catatan cepat di Dashboard, serta pencatatan uang tabungan (`Setor`/`Tarik`) terpisah yang tidak memengaruhi penghasilan kebun.
- **Sembunyikan Nominal Penghasilan**: toggle privasi global yang tersimpan lokal untuk menyamarkan nominal pendapatan/profit di Dashboard, grafik, Panen, Rotasi, dan Tabungan.

### Peningkatan UI
- Top bar Dashboard (`Sawitku`, toggle privasi, catatan cepat, tanggal) kini mengambang (*floating frosted glass*) saat halaman di-scroll.
- Posisi tombol aksi mengambang (*FAB*) di seluruh tab dinaikkan agar memiliki jarak lega di atas navbar bawah.

## [1.0.2] - Rilis Awal Publik
- Rilis awal aplikasi Sawitku (Dashboard Analitik, Blok Lahan, Perawatan, Panen TBS, GitHub Actions CI & APK Release).
