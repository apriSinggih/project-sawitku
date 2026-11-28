import 'package:flutter_test/flutter_test.dart';
import 'package:sawitku/core/models/domain_models.dart';
import 'package:sawitku/features/dashboard/models/dashboard_data.dart';

void main() {
  final blokA = BlokKebun(
    id: 1,
    namaBlok: 'Blok A',
    luasHektar: 2,
    jumlahPokok: 200,
    tahunTanam: 2020,
    createdAt: DateTime(2020, 1, 1),
  );
  final blokB = BlokKebun(
    id: 2,
    namaBlok: 'Blok B',
    luasHektar: 3,
    jumlahPokok: 300,
    tahunTanam: 2021,
    createdAt: DateTime(2021, 1, 1),
  );

  final aktivitasA = Aktivitas(
    id: 1,
    blokId: 1,
    kategori: 'PEMUPUKAN',
    tanggal: DateTime(2026, 11, 10),
    biayaTenagaKerja: 100000,
    totalBiayaMaterial: 200000,
    catatan: null,
    blok: blokA,
  );
  final aktivitasB = Aktivitas(
    id: 2,
    blokId: 2,
    kategori: 'SEMPROT_GULMA',
    tanggal: DateTime(2026, 10, 5),
    biayaTenagaKerja: 50000,
    totalBiayaMaterial: 25000,
    catatan: null,
    blok: blokB,
  );
  final panenA = CatatanPanen(
    id: 1,
    blokId: 1,
    tanggal: DateTime(2026, 11, 15),
    jumlahJanjang: 100,
    beratKg: 1000,
    hargaPerKg: 3000,
    biayaPanen: 100000,
    blok: blokA,
  );
  final panenB = CatatanPanen(
    id: 2,
    blokId: 2,
    tanggal: DateTime(2026, 9, 20),
    jumlahJanjang: 50,
    beratKg: 500,
    hargaPerKg: 3200,
    biayaPanen: 50000,
    blok: blokB,
  );
  final jadwalA = JadwalPerawatan(
    id: 1,
    blokId: 1,
    kategori: 'PEMUPUKAN',
    intervalHari: 120,
    tanggalTerakhir: DateTime(2026, 8, 1),
    tanggalBerikutnya: DateTime(2026, 12, 1),
    blok: blokA,
  );
  final jadwalB = JadwalPerawatan(
    id: 2,
    blokId: 2,
    kategori: 'PRUNING',
    intervalHari: 180,
    tanggalTerakhir: DateTime(2026, 6, 1),
    tanggalBerikutnya: DateTime(2026, 12, 3),
    blok: blokB,
  );
  final jadwalC = JadwalPerawatan(
    id: 3,
    blokId: 2,
    kategori: 'SEMPROT_GULMA',
    intervalHari: 90,
    tanggalTerakhir: DateTime(2026, 11, 1),
    tanggalBerikutnya: DateTime(2027, 2, 1),
    blok: blokB,
  );

  final sekarang = DateTime(2026, 11, 28);

  DashboardData hitung(DashboardFilterState filter) => hitungDashboard(
    aktivitas: [aktivitasA, aktivitasB],
    panen: [panenA, panenB],
    jadwal: [jadwalA, jadwalB, jadwalC],
    filter: filter,
    sekarang: sekarang,
  );

  test('menghitung KPI dari seluruh data saat filter semua waktu', () {
    final data = hitung(
      const DashboardFilterState(periode: PeriodeFilter.semua),
    );

    expect(data.kpi.totalBiayaPerawatan, 375000);
    expect(data.kpi.totalPendapatan, 1000 * 3000 + 500 * 3200);
    expect(data.kpi.totalBiayaPanen, 150000);
    expect(data.kpi.totalTonase, 1.5);
    expect(data.kpi.jumlahAktivitas, 2);
    expect(data.kpi.jumlahPanen, 2);
    expect(data.chart, hasLength(6));
  });

  test('filter blok hanya menghitung data blok terpilih', () {
    final data = hitung(
      const DashboardFilterState(periode: PeriodeFilter.semua, blokId: 2),
    );

    expect(data.kpi.totalBiayaPerawatan, 75000);
    expect(data.kpi.totalPendapatan, 500 * 3200);
    expect(data.kpi.totalTonase, 0.5);
    expect(data.alerts, hasLength(1));
    expect(data.alerts.single.blok.id, 2);
    expect(data.alerts.single.tanggalBerikutnya, DateTime(2026, 12, 3));
  });

  test('filter periode bulan ini mengabaikan transaksi bulan lalu', () {
    final data = hitung(
      const DashboardFilterState(periode: PeriodeFilter.bulanIni),
    );

    expect(data.kpi.totalBiayaPerawatan, 300000);
    expect(data.kpi.totalPendapatan, 1000 * 3000);
    expect(data.kpi.jumlahAktivitas, 1);
    expect(data.kpi.jumlahPanen, 1);
  });

  test('alert hanya memuat jadwal dalam 7 hari ke depan', () {
    final data = hitung(
      const DashboardFilterState(periode: PeriodeFilter.semua),
    );

    expect(data.alerts, hasLength(2));
    expect(data.alerts.first.tanggalBerikutnya, DateTime(2026, 12, 1));
    expect(
      data.alerts.any((row) => row.tanggalBerikutnya == DateTime(2027, 2, 1)),
      isFalse,
    );
  });
}
