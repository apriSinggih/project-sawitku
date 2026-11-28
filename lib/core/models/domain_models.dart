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

class CatatanPanen {
  const CatatanPanen({
    required this.id,
    required this.blokId,
    required this.tanggal,
    required this.jumlahJanjang,
    required this.beratKg,
    required this.hargaPerKg,
    required this.biayaPanen,
    required this.blok,
  });

  final int id;
  final int blokId;
  final DateTime tanggal;
  final int jumlahJanjang;
  final double beratKg;
  final double hargaPerKg;
  final double biayaPanen;
  final BlokKebun blok;

  factory CatatanPanen.fromRingkas(PanenRingkas row) {
    return CatatanPanen(
      id: row.panen.id,
      blokId: row.panen.blokId,
      tanggal: row.panen.tanggal,
      jumlahJanjang: row.panen.jumlahJanjang,
      beratKg: row.panen.beratKg,
      hargaPerKg: row.panen.hargaPerKg,
      biayaPanen: row.panen.biayaPanen,
      blok: BlokKebun.fromRow(row.blok),
    );
  }

  double get pendapatan => beratKg * hargaPerKg;

  double get profit => pendapatan - biayaPanen;

  double get bjr => jumlahJanjang <= 0 ? 0 : beratKg / jumlahJanjang;

  double get tonase => beratKg / 1000;
}
