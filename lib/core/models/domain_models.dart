import '../database/app_database.dart';

/// Model domain yang dipakai lapisan UI. Dipisahkan dari class Drift agar
/// tampilan tidak bergantung langsung pada kode hasil generate.
class BlokKebun {
  const BlokKebun({
    required this.id,
    required this.namaBlok,
    required this.luasHektar,
    required this.jumlahPokok,
    required this.tahunTanam,
    required this.createdAt,
  });

  final int id;
  final String namaBlok;
  final double luasHektar;
  final int jumlahPokok;
  final int tahunTanam;
  final DateTime createdAt;

  factory BlokKebun.fromRow(BlokLahanData row) {
    return BlokKebun(
      id: row.id,
      namaBlok: row.namaBlok,
      luasHektar: row.luasHektar,
      jumlahPokok: row.jumlahPokok,
      tahunTanam: row.tahunTanam,
      createdAt: row.createdAt,
    );
  }

  int get umurTanaman {
    final umur = DateTime.now().year - tahunTanam;
    return umur < 0 ? 0 : umur;
  }

  double get kerapatanPokok => luasHektar <= 0 ? 0 : jumlahPokok / luasHektar;
}

class Aktivitas {
  const Aktivitas({
    required this.id,
    required this.blokId,
    required this.kategori,
    required this.tanggal,
    required this.biayaTenagaKerja,
    required this.totalBiayaMaterial,
    required this.catatan,
    required this.blok,
  });

  final int id;
  final int blokId;
  final String kategori;
  final DateTime tanggal;
  final double biayaTenagaKerja;
  final double totalBiayaMaterial;
  final String? catatan;
  final BlokKebun blok;

  factory Aktivitas.fromRingkas(AktivitasRingkas row) {
    return Aktivitas(
      id: row.aktivitas.id,
      blokId: row.aktivitas.blokId,
      kategori: row.aktivitas.kategori,
      tanggal: row.aktivitas.tanggal,
      biayaTenagaKerja: row.aktivitas.biayaTenagaKerja,
      totalBiayaMaterial: row.aktivitas.totalBiayaMaterial,
      catatan: row.aktivitas.catatan,
      blok: BlokKebun.fromRow(row.blok),
    );
  }

  double get totalBiaya => biayaTenagaKerja + totalBiayaMaterial;
}

class MaterialBahan {
  const MaterialBahan({
    required this.id,
    required this.aktivitasId,
    required this.namaBahan,
    required this.dosisPerPokok,
    required this.jumlahTotal,
    required this.satuan,
    required this.hargaSatuan,
  });

  final int id;
  final int aktivitasId;
  final String namaBahan;
  final double? dosisPerPokok;
  final double jumlahTotal;
  final String satuan;
  final double hargaSatuan;

  factory MaterialBahan.fromRow(DetailMaterialData row) {
    return MaterialBahan(
      id: row.id,
      aktivitasId: row.aktivitasId,
      namaBahan: row.namaBahan,
      dosisPerPokok: row.dosisPerPokok,
      jumlahTotal: row.jumlahTotal,
      satuan: row.satuan,
      hargaSatuan: row.hargaSatuan,
    );
  }

  double get subtotal => jumlahTotal * hargaSatuan;
}

class JadwalPerawatan {
  const JadwalPerawatan({
    required this.id,
    required this.blokId,
    required this.kategori,
    required this.intervalHari,
    required this.tanggalTerakhir,
    required this.tanggalBerikutnya,
    required this.blok,
  });

  final int id;
  final int blokId;
  final String kategori;
  final int intervalHari;
  final DateTime tanggalTerakhir;
  final DateTime tanggalBerikutnya;
  final BlokKebun blok;

  factory JadwalPerawatan.fromRingkas(JadwalRingkas row) {
    return JadwalPerawatan(
      id: row.jadwal.id,
      blokId: row.jadwal.blokId,
      kategori: row.jadwal.kategori,
      intervalHari: row.jadwal.intervalHari,
      tanggalTerakhir: row.jadwal.tanggalTerakhir,
      tanggalBerikutnya: row.jadwal.tanggalBerikutnya,
      blok: BlokKebun.fromRow(row.blok),
    );
  }
}

/// Jenis potongan tambahan pada catatan panen.
enum JenisPotonganPanen {
  kg('KG', 'Berat (kg)', 'kg'),
  persen('PERSEN', 'Persen (%)', '%'),
  rupiah('RUPIAH', 'Nominal (Rp)', 'Rp');

  const JenisPotonganPanen(this.kode, this.label, this.satuan);

  final String kode;
  final String label;
  final String satuan;

  /// `true` bila memotong berat setelah grading (mengurangi Nett 2).
  /// `false` bila memotong nominal pendapatan setelah Nett 2.
  bool get isPotonganBerat => this != JenisPotonganPanen.rupiah;

  static JenisPotonganPanen parse(String raw) {
    final normalized = raw.trim().toUpperCase();
    return JenisPotonganPanen.values.firstWhere(
      (value) => value.kode == normalized,
      orElse: () => JenisPotonganPanen.kg,
    );
  }
}

/// Satu item potongan tambahan pada log panen.
class PotonganPanenItem {
  const PotonganPanenItem({
    this.id = 0,
    required this.nama,
    required this.jenis,
    required this.nilai,
  });

  final int id;
  final String nama;
  final JenisPotonganPanen jenis;
  final double nilai;

  factory PotonganPanenItem.fromRow(PotonganPanenData row) {
    return PotonganPanenItem(
      id: row.id,
      nama: row.nama,
      jenis: JenisPotonganPanen.parse(row.jenis),
      nilai: row.nilai,
    );
  }

  /// Besaran potongan berat (kg) berbasis berat setelah grading.
  double hitungPotonganBeratKg(double beratSetelahGradingKg) {
    switch (jenis) {
      case JenisPotonganPanen.kg:
        return nilai;
      case JenisPotonganPanen.persen:
        return beratSetelahGradingKg * (nilai / 100);
      case JenisPotonganPanen.rupiah:
        return 0;
    }
  }

  /// Besaran potongan nominal (Rp) setelah Nett 2.
  double hitungPotonganNominalRp() =>
      jenis == JenisPotonganPanen.rupiah ? nilai : 0;
}

class CatatanPanen {
  const CatatanPanen({
    required this.id,
    required this.blokId,
    required this.tanggal,
    required this.jumlahJanjang,
    required this.beratKg,
    this.gradingPersen = 0,
    required this.hargaPerKg,
    required this.biayaPanen,
    required this.blok,
    this.daftarBlok = const [],
    this.potonganLain = const [],
  });

  final int id;
  final int blokId;
  final DateTime tanggal;
  final int jumlahJanjang;
  final double beratKg;
  final double gradingPersen;
  final double hargaPerKg;
  final double biayaPanen;
  final BlokKebun blok;
  final List<BlokKebun> daftarBlok;
  final List<PotonganPanenItem> potonganLain;

  factory CatatanPanen.fromRingkas(PanenRingkas row) {
    final daftar = row.blokList.map(BlokKebun.fromRow).toList();
    return CatatanPanen(
      id: row.panen.id,
      blokId: row.panen.blokId,
      tanggal: row.panen.tanggal,
      jumlahJanjang: row.panen.jumlahJanjang,
      beratKg: row.panen.beratKg,
      gradingPersen: row.panen.gradingPersen,
      hargaPerKg: row.panen.hargaPerKg,
      biayaPanen: row.panen.biayaPanen,
      blok: daftar.isNotEmpty ? daftar.first : BlokKebun.fromRow(row.blok),
      daftarBlok: daftar,
      potonganLain: row.potongan.map(PotonganPanenItem.fromRow).toList(),
    );
  }

  List<BlokKebun> get semuaBlok => daftarBlok.isEmpty ? [blok] : daftarBlok;

  bool get isGabungan => semuaBlok.length > 1;

  bool mencakupBlok(int id) => semuaBlok.any((item) => item.id == id);

  String get labelBlok {
    final list = semuaBlok;
    if (list.length == 1) return list.first.namaBlok;
    if (list.length == 2) {
      return '${list[0].namaBlok} + ${list[1].namaBlok}';
    }
    return '${list[0].namaBlok} + ${list[1].namaBlok} +${list.length - 2} blok';
  }

  String get labelBlokLengkap =>
      semuaBlok.map((item) => item.namaBlok).join(', ');

  double get totalLuasHektar =>
      semuaBlok.fold<double>(0, (sum, item) => sum + item.luasHektar);

  double get beratNett1Kg => beratKg;

  double get potonganGradingKg => beratKg * (gradingPersen / 100);

  double get beratSetelahGradingKg =>
      (beratKg - potonganGradingKg).clamp(0, double.infinity);

  double get totalPotonganBeratLainKg {
    final basis = beratSetelahGradingKg;
    return potonganLain.fold<double>(
      0,
      (sum, item) => sum + item.hitungPotonganBeratKg(basis),
    );
  }

  double get beratNett2Kg =>
      (beratSetelahGradingKg - totalPotonganBeratLainKg).clamp(0, double.infinity);

  double get pendapatanKotor => beratNett2Kg * hargaPerKg;

  double get totalPotonganNominalRp => potonganLain.fold<double>(
    0,
    (sum, item) => sum + item.hitungPotonganNominalRp(),
  );

  double get pendapatan => pendapatanKotor - totalPotonganNominalRp;

  double get profit => pendapatan - biayaPanen;

  double get bjr => jumlahJanjang <= 0 ? 0 : beratKg / jumlahJanjang;

  double get tonaseNett1 => beratKg / 1000;

  double get tonase => beratNett2Kg / 1000;

  bool get adaPotonganLain => potonganLain.isNotEmpty;

  bool get adaPotonganBeratLain => totalPotonganBeratLainKg > 0;

  bool get adaPotonganNominalLain => totalPotonganNominalRp > 0;
}
