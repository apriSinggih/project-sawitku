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
    this.rotasiId,
    this.namaRotasi,
    required this.tanggal,
    required this.jumlahJanjang,
    required this.beratKg,
    this.gradingPersen = 0,
    required this.hargaPerKg,
    required this.biayaPanen,
    this.biayaPanenPerKg,
    required this.blok,
    this.daftarBlok = const [],
    this.potonganLain = const [],
  });

  final int id;
  final int blokId;
  final int? rotasiId;
  final String? namaRotasi;
  final DateTime tanggal;
  final int jumlahJanjang;
  final double beratKg;
  final double gradingPersen;
  final double hargaPerKg;
  final double biayaPanen;
  final double? biayaPanenPerKg;
  final BlokKebun blok;
  final List<BlokKebun> daftarBlok;
  final List<PotonganPanenItem> potonganLain;

  factory CatatanPanen.fromRingkas(PanenRingkas row) {
    final daftar = row.blokList.map(BlokKebun.fromRow).toList();
    return CatatanPanen(
      id: row.panen.id,
      blokId: row.panen.blokId,
      rotasiId: row.panen.rotasiId,
      namaRotasi: row.rotasi?.nama,
      tanggal: row.panen.tanggal,
      jumlahJanjang: row.panen.jumlahJanjang,
      beratKg: row.panen.beratKg,
      gradingPersen: row.panen.gradingPersen,
      hargaPerKg: row.panen.hargaPerKg,
      biayaPanen: row.panen.biayaPanen,
      biayaPanenPerKg: row.panen.biayaPanenPerKg,
      blok: daftar.isNotEmpty ? daftar.first : BlokKebun.fromRow(row.blok),
      daftarBlok: daftar,
      potonganLain: row.potongan.map(PotonganPanenItem.fromRow).toList(),
    );
  }

  double get biayaPanenEfektifPerKg =>
      beratNett1Kg > 0 ? biayaPanen / beratNett1Kg : 0;

  bool get masukRotasi => rotasiId != null;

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

/// Satu rotasi panen yang merangkum beberapa catatan panen (lintas blok & tanggal)
/// dengan satu biaya transport total.
class RotasiPanenItem {
  const RotasiPanenItem({
    required this.id,
    required this.nama,
    required this.tanggalMulai,
    this.tanggalSelesai,
    required this.biayaTransport,
    this.catatan,
    this.daftarPanen = const [],
  });

  final int id;
  final String nama;
  final DateTime tanggalMulai;
  final DateTime? tanggalSelesai;
  final double biayaTransport;
  final String? catatan;
  final List<CatatanPanen> daftarPanen;

  factory RotasiPanenItem.fromData(
    RotasiPanenData row, {
    List<CatatanPanen> daftarPanen = const [],
  }) {
    return RotasiPanenItem(
      id: row.id,
      nama: row.nama,
      tanggalMulai: row.tanggalMulai,
      tanggalSelesai: row.tanggalSelesai,
      biayaTransport: row.biayaTransport,
      catatan: row.catatan,
      daftarPanen: daftarPanen,
    );
  }

  List<BlokKebun> get semuaBlok {
    final byId = <int, BlokKebun>{};
    for (final panen in daftarPanen) {
      for (final blok in panen.semuaBlok) {
        byId[blok.id] = blok;
      }
    }
    return byId.values.toList()
      ..sort(
        (a, b) => a.namaBlok.toLowerCase().compareTo(b.namaBlok.toLowerCase()),
      );
  }

  bool mencakupBlok(int blokId) =>
      daftarPanen.any((item) => item.mencakupBlok(blokId));

  String get labelBlok {
    final list = semuaBlok;
    if (list.isEmpty) return 'Belum ada catatan panen';
    if (list.length == 1) return list.first.namaBlok;
    if (list.length == 2) return '${list[0].namaBlok} + ${list[1].namaBlok}';
    return '${list[0].namaBlok} + ${list[1].namaBlok} +${list.length - 2} blok';
  }

  String get labelBlokLengkap =>
      semuaBlok.map((item) => item.namaBlok).join(', ');

  DateTime get tanggalAwalEfektif {
    if (daftarPanen.isEmpty) return tanggalMulai;
    var earliest = daftarPanen.first.tanggal;
    for (final item in daftarPanen) {
      if (item.tanggal.isBefore(earliest)) earliest = item.tanggal;
    }
    return earliest;
  }

  DateTime get tanggalAkhirEfektif {
    if (daftarPanen.isEmpty) return tanggalSelesai ?? tanggalMulai;
    var latest = daftarPanen.first.tanggal;
    for (final item in daftarPanen) {
      if (item.tanggal.isAfter(latest)) latest = item.tanggal;
    }
    return latest;
  }

  int get jumlahTanggalPanen {
    final dates = <DateTime>{};
    for (final item in daftarPanen) {
      dates.add(DateTime(item.tanggal.year, item.tanggal.month, item.tanggal.day));
    }
    return dates.length;
  }

  double get totalBeratNett1Kg =>
      daftarPanen.fold<double>(0, (sum, item) => sum + item.beratNett1Kg);

  double get totalBeratNett2Kg =>
      daftarPanen.fold<double>(0, (sum, item) => sum + item.beratNett2Kg);

  double get totalTonase => totalBeratNett2Kg / 1000;

  int get totalJanjang =>
      daftarPanen.fold<int>(0, (sum, item) => sum + item.jumlahJanjang);

  double get totalPendapatan =>
      daftarPanen.fold<double>(0, (sum, item) => sum + item.pendapatan);

  double get totalBiayaPanen =>
      daftarPanen.fold<double>(0, (sum, item) => sum + item.biayaPanen);

  double get totalBiaya => totalBiayaPanen + biayaTransport;

  double get profitBersih => totalPendapatan - totalBiaya;

  double get biayaTransportPerKg =>
      totalBeratNett2Kg > 0 ? biayaTransport / totalBeratNett2Kg : 0;
}

/// Catatan bebas / memo lapangan cepat.
class CatatanItem {
  const CatatanItem({
    required this.id,
    required this.judul,
    required this.isi,
    this.blokId,
    this.blok,
    required this.disematkan,
    required this.createdAt,
    required this.updatedAt,
  });

  final int id;
  final String judul;
  final String isi;
  final int? blokId;
  final BlokKebun? blok;
  final bool disematkan;
  final DateTime createdAt;
  final DateTime updatedAt;

  factory CatatanItem.fromRingkas(CatatanRingkas row) {
    return CatatanItem(
      id: row.catatan.id,
      judul: row.catatan.judul,
      isi: row.catatan.isi,
      blokId: row.catatan.blokId,
      blok: row.blok == null ? null : BlokKebun.fromRow(row.blok!),
      disematkan: row.catatan.disematkan,
      createdAt: row.catatan.createdAt,
      updatedAt: row.catatan.updatedAt,
    );
  }

  bool get punyaJudul => judul.trim().isNotEmpty;

  String get judulTampil {
    if (punyaJudul) return judul.trim();
    final firstLine = isi.trim().split('\n').first.trim();
    return firstLine.isEmpty ? 'Tanpa judul' : firstLine;
  }
}

/// Jenis mutasi catatan tabungan pribadi (tidak memengaruhi penghasilan).
enum JenisTabungan {
  setor('SETOR', 'Setor Tabungan'),
  tarik('TARIK', 'Tarik Tabungan');

  const JenisTabungan(this.kode, this.label);

  final String kode;
  final String label;

  bool get isSetor => this == JenisTabungan.setor;

  static JenisTabungan parse(String raw) {
    final normalized = raw.trim().toUpperCase();
    return JenisTabungan.values.firstWhere(
      (value) => value.kode == normalized,
      orElse: () => JenisTabungan.setor,
    );
  }
}

/// Satu entri catatan uang tabungan mandiri.
class TabunganItem {
  const TabunganItem({
    required this.id,
    required this.jenis,
    required this.nominal,
    required this.tanggal,
    required this.keterangan,
    this.catatan,
    required this.createdAt,
  });

  final int id;
  final JenisTabungan jenis;
  final double nominal;
  final DateTime tanggal;
  final String keterangan;
  final String? catatan;
  final DateTime createdAt;

  factory TabunganItem.fromRow(CatatanTabunganData row) {
    return TabunganItem(
      id: row.id,
      jenis: JenisTabungan.parse(row.jenis),
      nominal: row.nominal,
      tanggal: row.tanggal,
      keterangan: row.keterangan,
      catatan: row.catatan,
      createdAt: row.createdAt,
    );
  }

  double get deltaSaldo => jenis.isSetor ? nominal : -nominal;

  String get labelTampil =>
      keterangan.trim().isEmpty ? jenis.label : keterangan.trim();
}

/// Ringkasan akumulasi catatan tabungan (terpisah dari penghasilan kebun).
class RingkasanTabungan {
  const RingkasanTabungan({
    required this.totalSetor,
    required this.totalTarik,
    required this.saldo,
    required this.jumlahTransaksi,
  });

  final double totalSetor;
  final double totalTarik;
  final double saldo;
  final int jumlahTransaksi;

  factory RingkasanTabungan.hitung(List<TabunganItem> items) {
    var setor = 0.0;
    var tarik = 0.0;
    for (final item in items) {
      if (item.jenis.isSetor) {
        setor += item.nominal;
      } else {
        tarik += item.nominal;
      }
    }
    return RingkasanTabungan(
      totalSetor: setor,
      totalTarik: tarik,
      saldo: setor - tarik,
      jumlahTransaksi: items.length,
    );
  }
}
