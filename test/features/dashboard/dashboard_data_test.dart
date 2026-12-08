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

  test(
    'potongan grading mengurangi berat Nett 2, tonase, dan pendapatan panen',
    () {
      final panenGrading = CatatanPanen(
        id: 10,
        blokId: 1,
        tanggal: DateTime(2026, 11, 20),
        jumlahJanjang: 50,
        beratKg: 1000,
        gradingPersen: 5,
        hargaPerKg: 3000,
        biayaPanen: 150000,
        blok: blokA,
      );

      expect(panenGrading.beratNett1Kg, 1000);
      expect(panenGrading.potonganGradingKg, 50);
      expect(panenGrading.beratNett2Kg, 950);
      expect(panenGrading.tonaseNett1, 1.0);
      expect(panenGrading.tonase, 0.95);
      expect(panenGrading.bjr, 20);
      expect(panenGrading.pendapatan, 950 * 3000);
      expect(panenGrading.profit, 950 * 3000 - 150000);

      final data = hitungDashboard(
        aktivitas: const [],
        panen: [panenGrading],
        jadwal: const [],
        filter: const DashboardFilterState(periode: PeriodeFilter.semua),
        sekarang: sekarang,
      );

      expect(data.kpi.totalTonase, 0.95);
      expect(data.kpi.totalPendapatan, 950 * 3000);
      expect(data.kpi.estimasiProfit, 950 * 3000 - 150000);
    },
  );

  test(
    'potongan lain berat dan nominal mengurangi Nett 2 dan pendapatan',
    () {
      final panenPotongan = CatatanPanen(
        id: 11,
        blokId: 1,
        tanggal: DateTime(2026, 11, 21),
        jumlahJanjang: 50,
        beratKg: 1000,
        gradingPersen: 5,
        hargaPerKg: 3000,
        biayaPanen: 150000,
        blok: blokA,
        potonganLain: const [
          PotonganPanenItem(
            id: 1,
            nama: 'Potongan Air',
            jenis: JenisPotonganPanen.kg,
            nilai: 30,
          ),
          PotonganPanenItem(
            id: 2,
            nama: 'Sampah / Kotoran',
            jenis: JenisPotonganPanen.persen,
            nilai: 2,
          ),
          PotonganPanenItem(
            id: 3,
            nama: 'Uang Timbang',
            jenis: JenisPotonganPanen.rupiah,
            nilai: 50000,
          ),
        ],
      );

      expect(panenPotongan.beratSetelahGradingKg, 950);
      expect(panenPotongan.totalPotonganBeratLainKg, 49);
      expect(panenPotongan.beratNett2Kg, 901);
      expect(panenPotongan.tonase, 0.901);
      expect(panenPotongan.pendapatanKotor, 901 * 3000);
      expect(panenPotongan.totalPotonganNominalRp, 50000);
      expect(panenPotongan.pendapatan, 901 * 3000 - 50000);
      expect(panenPotongan.profit, 901 * 3000 - 50000 - 150000);

      final data = hitungDashboard(
        aktivitas: const [],
        panen: [panenPotongan],
        jadwal: const [],
        filter: const DashboardFilterState(periode: PeriodeFilter.semua),
        sekarang: sekarang,
      );

      expect(data.kpi.totalTonase, 0.901);
      expect(data.kpi.totalPendapatan, 2653000);
      expect(data.kpi.estimasiProfit, 2503000);
    },
  );

  test(
    'panen gabungan multi-blok terhitung sekali di semua blok dan muncul saat filter tiap blok anggota',
    () {
      final panenGabungan = CatatanPanen(
        id: 12,
        blokId: 1,
        tanggal: DateTime(2026, 11, 22),
        jumlahJanjang: 80,
        beratKg: 1600,
        hargaPerKg: 2500,
        biayaPanen: 200000,
        blok: blokA,
        daftarBlok: [blokA, blokB],
      );

      expect(panenGabungan.isGabungan, isTrue);
      expect(panenGabungan.labelBlok, 'Blok A + Blok B');
      expect(panenGabungan.labelBlokLengkap, 'Blok A, Blok B');
      expect(panenGabungan.totalLuasHektar, 5);
      expect(panenGabungan.mencakupBlok(1), isTrue);
      expect(panenGabungan.mencakupBlok(2), isTrue);
      expect(panenGabungan.mencakupBlok(99), isFalse);

      final dataSemua = hitungDashboard(
        aktivitas: const [],
        panen: [panenGabungan],
        jadwal: const [],
        filter: const DashboardFilterState(periode: PeriodeFilter.semua),
        sekarang: sekarang,
      );
      expect(dataSemua.kpi.jumlahPanen, 1);
      expect(dataSemua.kpi.totalTonase, 1.6);
      expect(dataSemua.kpi.totalPendapatan, 4000000);

      final dataBlokB = hitungDashboard(
        aktivitas: const [],
        panen: [panenGabungan],
        jadwal: const [],
        filter: const DashboardFilterState(
          periode: PeriodeFilter.semua,
          blokId: 2,
        ),
        sekarang: sekarang,
      );
      expect(dataBlokB.kpi.jumlahPanen, 1);
      expect(dataBlokB.kpi.totalPendapatan, 4000000);
      expect(
        dataBlokB.chart.where((p) => p.pemasukan == 4000000),
        hasLength(1),
      );
    },
  );

  test(
    'biaya transport rotasi dihitung total sekali untuk beberapa blok dan tanggal panen',
    () {
      final panenR1 = CatatanPanen(
        id: 21,
        blokId: 1,
        rotasiId: 1,
        namaRotasi: 'Rotasi Nov 1',
        tanggal: DateTime(2026, 11, 24),
        jumlahJanjang: 50,
        beratKg: 1000,
        hargaPerKg: 3000,
        biayaPanen: 100000,
        blok: blokA,
      );
      final panenR2 = CatatanPanen(
        id: 22,
        blokId: 2,
        rotasiId: 1,
        namaRotasi: 'Rotasi Nov 1',
        tanggal: DateTime(2026, 11, 26),
        jumlahJanjang: 25,
        beratKg: 500,
        hargaPerKg: 3000,
        biayaPanen: 50000,
        blok: blokB,
      );
      final rotasi = RotasiPanenItem(
        id: 1,
        nama: 'Rotasi Nov 1',
        tanggalMulai: DateTime(2026, 11, 24),
        tanggalSelesai: DateTime(2026, 11, 26),
        biayaTransport: 300000,
        daftarPanen: [panenR1, panenR2],
      );

      expect(rotasi.semuaBlok, hasLength(2));
      expect(rotasi.jumlahTanggalPanen, 2);
      expect(rotasi.totalTonase, 1.5);
      expect(rotasi.biayaTransportPerKg, 200);
      expect(rotasi.profitBersih, 4500000 - 150000 - 300000);

      final dataSemua = hitungDashboard(
        aktivitas: const [],
        panen: [panenR1, panenR2],
        rotasiPanen: [rotasi],
        jadwal: const [],
        filter: const DashboardFilterState(periode: PeriodeFilter.semua),
        sekarang: sekarang,
      );
      expect(dataSemua.kpi.totalBiayaTransport, 300000);
      expect(dataSemua.kpi.totalBiayaPanen, 150000);
      expect(dataSemua.kpi.totalPengeluaran, 450000);
      expect(dataSemua.kpi.estimasiProfit, 4050000);

      final dataBlokB = hitungDashboard(
        aktivitas: const [],
        panen: [panenR1, panenR2],
        rotasiPanen: [rotasi],
        jadwal: const [],
        filter: const DashboardFilterState(
          periode: PeriodeFilter.semua,
          blokId: 2,
        ),
        sekarang: sekarang,
      );
      expect(dataBlokB.kpi.totalBiayaTransport, 300000);
      expect(dataBlokB.kpi.totalPendapatan, 1500000);
    },
  );
}
