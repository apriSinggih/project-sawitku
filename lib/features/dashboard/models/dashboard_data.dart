import '../../../core/models/domain_models.dart';

enum PeriodeFilter {
  bulanIni('Bulan Ini'),
  tigaBulan('3 Bulan'),
  tahunIni('Tahun Ini'),
  semua('Semua');

  const PeriodeFilter(this.label);

  final String label;
}

class DashboardFilterState {
  const DashboardFilterState({
    this.periode = PeriodeFilter.bulanIni,
    this.blokId,
  });

  final PeriodeFilter periode;
  final int? blokId;

  DashboardFilterState copyWith({
    PeriodeFilter? periode,
    int? blokId,
    bool hapusBlok = false,
  }) {
    return DashboardFilterState(
      periode: periode ?? this.periode,
      blokId: hapusBlok ? null : (blokId ?? this.blokId),
    );
  }
}

class DashboardKpi {
  const DashboardKpi({
    required this.totalBiayaPerawatan,
    required this.totalBiayaPanen,
    this.totalBiayaTransport = 0,
    required this.totalPendapatan,
    required this.totalTonase,
    required this.jumlahAktivitas,
    required this.jumlahPanen,
  });

  final double totalBiayaPerawatan;
  final double totalBiayaPanen;
  final double totalBiayaTransport;
  final double totalPendapatan;
  final double totalTonase;
  final int jumlahAktivitas;
  final int jumlahPanen;

  double get totalPengeluaran =>
      totalBiayaPerawatan + totalBiayaPanen + totalBiayaTransport;

  double get estimasiProfit => totalPendapatan - totalPengeluaran;
}

class ChartPoint {
  const ChartPoint({
    required this.bulan,
    required this.pengeluaran,
    required this.pemasukan,
  });

  final DateTime bulan;
  final double pengeluaran;
  final double pemasukan;
}

class DashboardData {
  const DashboardData({
    required this.kpi,
    required this.chart,
    required this.alerts,
    required this.aktivitasTerbaru,
    required this.panenTerbaru,
  });

  final DashboardKpi kpi;
  final List<ChartPoint> chart;
  final List<JadwalPerawatan> alerts;
  final List<Aktivitas> aktivitasTerbaru;
  final List<CatatanPanen> panenTerbaru;

  double get nilaiChartTertinggi {
    var tertinggi = 0.0;
    for (final point in chart) {
      if (point.pengeluaran > tertinggi) tertinggi = point.pengeluaran;
      if (point.pemasukan > tertinggi) tertinggi = point.pemasukan;
    }
    return tertinggi;
  }
}

/// Rentang setengah terbuka: `mulai <= tanggal < selesai`.
({DateTime mulai, DateTime selesai})? rentangPeriode(
  PeriodeFilter periode,
  DateTime sekarang,
) {
  final bulanIni = DateTime(sekarang.year, sekarang.month, 1);
  switch (periode) {
    case PeriodeFilter.bulanIni:
      return (
        mulai: bulanIni,
        selesai: DateTime(sekarang.year, sekarang.month + 1, 1),
      );
    case PeriodeFilter.tigaBulan:
      return (
        mulai: DateTime(sekarang.year, sekarang.month - 2, 1),
        selesai: DateTime(sekarang.year, sekarang.month + 1, 1),
      );
    case PeriodeFilter.tahunIni:
      return (
        mulai: DateTime(sekarang.year, 1, 1),
        selesai: DateTime(sekarang.year + 1, 1, 1),
      );
    case PeriodeFilter.semua:
      return null;
  }
}

bool _dalamRentang(
  DateTime tanggal,
  ({DateTime mulai, DateTime selesai})? rentang,
) {
  if (rentang == null) return true;
  return !tanggal.isBefore(rentang.mulai) && tanggal.isBefore(rentang.selesai);
}

DashboardData hitungDashboard({
  required List<Aktivitas> aktivitas,
  required List<CatatanPanen> panen,
  List<RotasiPanenItem> rotasiPanen = const [],
  required List<JadwalPerawatan> jadwal,
  required DashboardFilterState filter,
  DateTime? sekarang,
}) {
  final now = sekarang ?? DateTime.now();
  final rentang = rentangPeriode(filter.periode, now);

  final aktivitasTerfilter = aktivitas.where((row) {
    if (filter.blokId != null && row.blok.id != filter.blokId) return false;
    return _dalamRentang(row.tanggal, rentang);
  }).toList();

  final panenTerfilter = panen.where((row) {
    if (filter.blokId != null && !row.mencakupBlok(filter.blokId!)) {
      return false;
    }
    return _dalamRentang(row.tanggal, rentang);
  }).toList();

  final rotasiTerfilter = rotasiPanen.where((row) {
    if (filter.blokId != null && !row.mencakupBlok(filter.blokId!)) {
      return false;
    }
    return _dalamRentang(row.tanggalMulai, rentang);
  }).toList();

  var biayaPerawatan = 0.0;
  for (final row in aktivitasTerfilter) {
    biayaPerawatan += row.totalBiaya;
  }

  var biayaPanen = 0.0;
  var pendapatan = 0.0;
  var beratTotal = 0.0;
  for (final row in panenTerfilter) {
    biayaPanen += row.biayaPanen;
    pendapatan += row.pendapatan;
    beratTotal += row.beratNett2Kg;
  }

  var biayaTransport = 0.0;
  for (final row in rotasiTerfilter) {
    biayaTransport += row.biayaTransport;
  }

  final kpi = DashboardKpi(
    totalBiayaPerawatan: biayaPerawatan,
    totalBiayaPanen: biayaPanen,
    totalBiayaTransport: biayaTransport,
    totalPendapatan: pendapatan,
    totalTonase: beratTotal / 1000,
    jumlahAktivitas: aktivitasTerfilter.length,
    jumlahPanen: panenTerfilter.length,
  );

  final chart = <ChartPoint>[];
  for (var i = 5; i >= 0; i--) {
    final mulai = DateTime(now.year, now.month - i, 1);
    final selesai = DateTime(now.year, now.month - i + 1, 1);

    var pengeluaranBulan = 0.0;
    for (final row in aktivitas) {
      if (filter.blokId != null && row.blok.id != filter.blokId) continue;
      if (_dalamRentang(row.tanggal, (mulai: mulai, selesai: selesai))) {
        pengeluaranBulan += row.totalBiaya;
      }
    }
    for (final row in rotasiPanen) {
      if (filter.blokId != null && !row.mencakupBlok(filter.blokId!)) continue;
      if (_dalamRentang(row.tanggalMulai, (mulai: mulai, selesai: selesai))) {
        pengeluaranBulan += row.biayaTransport;
      }
    }

    var pemasukanBulan = 0.0;
    for (final row in panen) {
      if (filter.blokId != null && !row.mencakupBlok(filter.blokId!)) continue;
      if (_dalamRentang(row.tanggal, (mulai: mulai, selesai: selesai))) {
        pemasukanBulan += row.pendapatan;
      }
    }

    chart.add(
      ChartPoint(
        bulan: mulai,
        pengeluaran: pengeluaranBulan,
        pemasukan: pemasukanBulan,
      ),
    );
  }

  final batasAlert = DateTime(now.year, now.month, now.day + 7);
  final alerts =
      jadwal.where((row) {
        if (filter.blokId != null && row.blok.id != filter.blokId) return false;
        return !row.tanggalBerikutnya.isAfter(batasAlert);
      }).toList()..sort(
        (a, b) => a.tanggalBerikutnya.compareTo(b.tanggalBerikutnya),
      );

  return DashboardData(
    kpi: kpi,
    chart: chart,
    alerts: alerts,
    aktivitasTerbaru: aktivitasTerfilter.take(3).toList(),
    panenTerbaru: panenTerfilter.take(3).toList(),
  );
}
