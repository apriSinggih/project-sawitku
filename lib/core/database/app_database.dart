import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

class BlokLahan extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get namaBlok => text()();
  RealColumn get luasHektar => real()();
  IntColumn get jumlahPokok => integer()();
  IntColumn get tahunTanam => integer()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

class AktivitasPerawatan extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get blokId =>
      integer().references(BlokLahan, #id, onDelete: KeyAction.cascade)();
  TextColumn get kategori => text()();
  DateTimeColumn get tanggal => dateTime()();
  RealColumn get biayaTenagaKerja => real()();
  RealColumn get totalBiayaMaterial => real()();
  TextColumn get catatan => text().nullable()();
}

class DetailMaterial extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get aktivitasId => integer().references(
    AktivitasPerawatan,
    #id,
    onDelete: KeyAction.cascade,
  )();
  TextColumn get namaBahan => text()();
  RealColumn get dosisPerPokok => real().nullable()();
  RealColumn get jumlahTotal => real()();
  TextColumn get satuan => text()();
  RealColumn get hargaSatuan => real()();
}

class JadwalRotasi extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get blokId =>
      integer().references(BlokLahan, #id, onDelete: KeyAction.cascade)();
  TextColumn get kategori => text()();
  IntColumn get intervalHari => integer()();
  DateTimeColumn get tanggalTerakhir => dateTime()();
  DateTimeColumn get tanggalBerikutnya => dateTime()();
}

/// Pengelompokan satu rotasi panen lintas blok dan tanggal untuk biaya transport total.
class RotasiPanen extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nama => text()();
  DateTimeColumn get tanggalMulai => dateTime()();
  DateTimeColumn get tanggalSelesai => dateTime().nullable()();
  RealColumn get biayaTransport => real().withDefault(const Constant(0.0))();
  TextColumn get catatan => text().nullable()();
}

class LogPanen extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get blokId =>
      integer().references(BlokLahan, #id, onDelete: KeyAction.cascade)();
  IntColumn get rotasiId => integer().nullable().references(
    RotasiPanen,
    #id,
    onDelete: KeyAction.setNull,
  )();
  DateTimeColumn get tanggal => dateTime()();
  IntColumn get jumlahJanjang => integer()();
  RealColumn get beratKg => real()();
  RealColumn get gradingPersen => real().withDefault(const Constant(0.0))();
  RealColumn get hargaPerKg => real()();
  RealColumn get biayaPanen => real()();
  RealColumn get biayaPanenPerKg => real().nullable()();
}

/// Potongan tambahan per transaksi panen (kg, persen setelah grading, atau rupiah setelah Nett 2).
class PotonganPanen extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get panenId =>
      integer().references(LogPanen, #id, onDelete: KeyAction.cascade)();
  TextColumn get nama => text()();

  /// Jenis nilai: `KG`, `PERSEN`, atau `RUPIAH`.
  TextColumn get jenis => text()();
  RealColumn get nilai => real()();
}

/// Relasi banyak-ke-banyak antara transaksi panen dan blok lahan (untuk panen gabungan).
class PanenBlok extends Table {
  IntColumn get panenId =>
      integer().references(LogPanen, #id, onDelete: KeyAction.cascade)();
  IntColumn get blokId =>
      integer().references(BlokLahan, #id, onDelete: KeyAction.cascade)();

  @override
  Set<Column<Object>> get primaryKey => {panenId, blokId};
}

/// Catatan bebas / memo lapangan cepat.
@DataClassName('CatatanBebasData')
class CatatanBebas extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get judul => text().withDefault(const Constant(''))();
  TextColumn get isi => text()();
  IntColumn get blokId => integer().nullable().references(
    BlokLahan,
    #id,
    onDelete: KeyAction.setNull,
  )();
  BoolColumn get disematkan => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

/// Catatan uang tabungan mandiri (hanya pencatatan, tidak memengaruhi penghasilan).
@DataClassName('CatatanTabunganData')
class CatatanTabungan extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// Jenis mutasi: `SETOR` atau `TARIK`.
  TextColumn get jenis => text()();
  RealColumn get nominal => real()();
  DateTimeColumn get tanggal => dateTime()();
  TextColumn get keterangan => text().withDefault(const Constant(''))();
  TextColumn get catatan => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

/// Penyimpanan pengaturan sederhana aplikasi (key-value).
@DataClassName('PengaturanAplikasiData')
class PengaturanAplikasi extends Table {
  TextColumn get kunci => text()();
  TextColumn get nilai => text()();

  @override
  Set<Column<Object>> get primaryKey => {kunci};
}

@DriftAccessor(tables: [BlokLahan, LogPanen, PanenBlok])
class BlokLahanDao extends DatabaseAccessor<AppDatabase>
    with _$BlokLahanDaoMixin {
  BlokLahanDao(super.db);

  Stream<List<BlokLahanData>> watchAll() => (select(
    blokLahan,
  )..orderBy([(row) => OrderingTerm.asc(row.namaBlok)])).watch();

  Stream<BlokLahanData?> watchById(int id) => (select(
    blokLahan,
  )..where((row) => row.id.equals(id))).watchSingleOrNull();

  Future<BlokLahanData?> findById(int id) =>
      (select(blokLahan)..where((row) => row.id.equals(id))).getSingleOrNull();

  Future<int> insertBlok(Insertable<BlokLahanData> blok) =>
      into(blokLahan).insert(blok);

  Future<bool> updateBlok(BlokLahanData blok) =>
      update(blokLahan).replace(blok);

  Future<int> deleteBlok(int id) => transaction(() async {
    final panenDenganPrimary = await (select(
      logPanen,
    )..where((row) => row.blokId.equals(id))).get();

    for (final panen in panenDenganPrimary) {
      final pengganti =
          await (select(panenBlok)
                ..where(
                  (row) =>
                      row.panenId.equals(panen.id) &
                      row.blokId.isNotValue(id),
                )
                ..orderBy([(row) => OrderingTerm.asc(row.blokId)])
                ..limit(1))
              .getSingleOrNull();

      if (pengganti != null) {
        await (update(logPanen)..where((row) => row.id.equals(panen.id)))
            .write(LogPanenCompanion(blokId: Value(pengganti.blokId)));
      }
    }

    return (delete(blokLahan)..where((row) => row.id.equals(id))).go();
  });
}

@DriftAccessor(tables: [AktivitasPerawatan, DetailMaterial, JadwalRotasi])
class PerawatanDao extends DatabaseAccessor<AppDatabase>
    with _$PerawatanDaoMixin {
  PerawatanDao(super.db);

  Stream<List<AktivitasPerawatanData>> watchAktivitas() => (select(
    aktivitasPerawatan,
  )..orderBy([(row) => OrderingTerm.desc(row.tanggal)])).watch();

  Stream<List<AktivitasPerawatanData>> watchAktivitasUntukBlok(int blokId) =>
      (select(aktivitasPerawatan)
            ..where((row) => row.blokId.equals(blokId))
            ..orderBy([(row) => OrderingTerm.desc(row.tanggal)]))
          .watch();

  Stream<List<AktivitasRingkas>> watchAktivitasRingkas() {
    final query = select(aktivitasPerawatan).join([
      innerJoin(blokLahan, blokLahan.id.equalsExp(aktivitasPerawatan.blokId)),
    ]);
    query.orderBy([OrderingTerm.desc(aktivitasPerawatan.tanggal)]);
    return query.watch().map(
      (rows) => rows
          .map(
            (row) => (
              aktivitas: row.readTable(aktivitasPerawatan),
              blok: row.readTable(blokLahan),
            ),
          )
          .toList(),
    );
  }

  Stream<List<AktivitasRingkas>> watchAktivitasRingkasUntukBlok(int blokId) {
    final query =
        select(aktivitasPerawatan).join([
            innerJoin(
              blokLahan,
              blokLahan.id.equalsExp(aktivitasPerawatan.blokId),
            ),
          ])
          ..where(aktivitasPerawatan.blokId.equals(blokId))
          ..orderBy([OrderingTerm.desc(aktivitasPerawatan.tanggal)]);
    return query.watch().map(
      (rows) => rows
          .map(
            (row) => (
              aktivitas: row.readTable(aktivitasPerawatan),
              blok: row.readTable(blokLahan),
            ),
          )
          .toList(),
    );
  }

  Future<int> insertAktivitas(Insertable<AktivitasPerawatanData> aktivitas) =>
      into(aktivitasPerawatan).insert(aktivitas);

  /// Menyimpan header, seluruh material, dan jadwal rotasi dalam satu
  /// transaksi agar data tidak pernah setengah tersimpan.
  Future<int> simpanAktivitas({
    required AktivitasPerawatanCompanion aktivitas,
    List<DetailMaterialCompanion> materials = const [],
    JadwalRotasiCompanion? jadwal,
  }) {
    return db.transaction(() async {
      final aktivitasId = await into(aktivitasPerawatan).insert(aktivitas);
      for (final material in materials) {
        await into(detailMaterial)
            .insert(material.copyWith(aktivitasId: Value(aktivitasId)));
      }
      if (jadwal != null) {
        final kategori = jadwal.kategori.present ? jadwal.kategori.value : '';
        final blokId = jadwal.blokId.present ? jadwal.blokId.value : 0;
        await upsertJadwal(
          blokId: blokId,
          kategori: kategori,
          intervalHari: jadwal.intervalHari.value,
          tanggalTerakhir: jadwal.tanggalTerakhir.value,
        );
      }
      return aktivitasId;
    });
  }

  Future<bool> updateAktivitas(AktivitasPerawatanData aktivitas) =>
      update(aktivitasPerawatan).replace(aktivitas);

  /// Memperbarui header aktivitas, mengganti daftar materialnya, dan
  /// opsional memperbarui jadwal rotasi dalam satu transaksi.
  Future<void> perbaruiAktivitas({
    required AktivitasPerawatanData aktivitas,
    List<DetailMaterialCompanion> materials = const [],
    JadwalRotasiCompanion? jadwal,
  }) {
    return db.transaction(() async {
      await update(aktivitasPerawatan).replace(aktivitas);
      await (delete(
        detailMaterial,
      )..where((row) => row.aktivitasId.equals(aktivitas.id))).go();
      for (final material in materials) {
        await into(detailMaterial)
            .insert(material.copyWith(aktivitasId: Value(aktivitas.id)));
      }
      if (jadwal != null) {
        final kategori = jadwal.kategori.present ? jadwal.kategori.value : '';
        final blokId = jadwal.blokId.present ? jadwal.blokId.value : 0;
        await upsertJadwal(
          blokId: blokId,
          kategori: kategori,
          intervalHari: jadwal.intervalHari.value,
          tanggalTerakhir: jadwal.tanggalTerakhir.value,
        );
      }
    });
  }

  Future<int> deleteAktivitas(int id) =>
      (delete(aktivitasPerawatan)..where((row) => row.id.equals(id))).go();

  Stream<List<DetailMaterialData>> watchMaterialUntukAktivitas(
    int aktivitasId,
  ) =>
      (select(detailMaterial)
            ..where((row) => row.aktivitasId.equals(aktivitasId))
            ..orderBy([(row) => OrderingTerm.asc(row.id)]))
          .watch();

  Future<List<DetailMaterialData>> getMaterialUntukAktivitas(int aktivitasId) =>
      (select(
        detailMaterial,
      )..where((row) => row.aktivitasId.equals(aktivitasId))).get();

  Future<int> insertMaterial(Insertable<DetailMaterialData> material) =>
      into(detailMaterial).insert(material);

  Future<int> deleteMaterial(int id) =>
      (delete(detailMaterial)..where((row) => row.id.equals(id))).go();

  Stream<List<JadwalRotasiData>> watchJadwalSampai(DateTime batas) =>
      (select(jadwalRotasi)
            ..where((row) => row.tanggalBerikutnya.isSmallerOrEqualValue(batas))
            ..orderBy([(row) => OrderingTerm.asc(row.tanggalBerikutnya)]))
          .watch();

  Stream<List<JadwalRingkas>> watchJadwalRingkas() {
    final query = select(
      jadwalRotasi,
    ).join([innerJoin(blokLahan, blokLahan.id.equalsExp(jadwalRotasi.blokId))]);
    query.orderBy([OrderingTerm.asc(jadwalRotasi.tanggalBerikutnya)]);
    return query.watch().map(
      (rows) => rows
          .map(
            (row) => (
              jadwal: row.readTable(jadwalRotasi),
              blok: row.readTable(blokLahan),
            ),
          )
          .toList(),
    );
  }

  Stream<List<JadwalRingkas>> watchJadwalRingkasUntukBlok(int blokId) {
    final query =
        select(jadwalRotasi).join([
            innerJoin(blokLahan, blokLahan.id.equalsExp(jadwalRotasi.blokId)),
          ])
          ..where(jadwalRotasi.blokId.equals(blokId))
          ..orderBy([OrderingTerm.asc(jadwalRotasi.tanggalBerikutnya)]);
    return query.watch().map(
      (rows) => rows
          .map(
            (row) => (
              jadwal: row.readTable(jadwalRotasi),
              blok: row.readTable(blokLahan),
            ),
          )
          .toList(),
    );
  }

  Future<int> insertJadwal(Insertable<JadwalRotasiData> jadwal) =>
      into(jadwalRotasi).insert(jadwal);

  Future<bool> updateJadwal(JadwalRotasiData jadwal) =>
      update(jadwalRotasi).replace(jadwal);

  /// Satu blok hanya punya satu jadwal aktif per kategori. Jika sudah ada,
  /// jadwal tersebut diperbarui; jika belum, jadwal baru dibuat.
  Future<void> upsertJadwal({
    required int blokId,
    required String kategori,
    required int intervalHari,
    required DateTime tanggalTerakhir,
  }) async {
    final berikutnya = tanggalTerakhir.add(Duration(days: intervalHari));
    final existing =
        await (select(jadwalRotasi)..where(
              (row) =>
                  row.blokId.equals(blokId) & row.kategori.equals(kategori),
            ))
            .getSingleOrNull();

    if (existing == null) {
      await into(jadwalRotasi).insert(
        JadwalRotasiCompanion.insert(
          blokId: blokId,
          kategori: kategori,
          intervalHari: intervalHari,
          tanggalTerakhir: tanggalTerakhir,
          tanggalBerikutnya: berikutnya,
        ),
      );
      return;
    }

    await (update(
      jadwalRotasi,
    )..where((row) => row.id.equals(existing.id))).write(
      JadwalRotasiCompanion(
        intervalHari: Value(intervalHari),
        tanggalTerakhir: Value(tanggalTerakhir),
        tanggalBerikutnya: Value(berikutnya),
      ),
    );
  }

  Future<int> deleteJadwal(int id) =>
      (delete(jadwalRotasi)..where((row) => row.id.equals(id))).go();

  /// Membuat atau memperbarui jadwal rotasi dengan menjaga invarian
  /// satu jadwal aktif per kombinasi (blokId, kategori).
  Future<int> simpanAtauPerbaruiJadwal({
    int? id,
    required int blokId,
    required String kategori,
    required int intervalHari,
    required DateTime tanggalTerakhir,
  }) {
    return db.transaction(() async {
      final berikutnya = tanggalTerakhir.add(Duration(days: intervalHari));
      if (id == null) {
        final existing =
            await (select(jadwalRotasi)..where(
                  (row) =>
                      row.blokId.equals(blokId) & row.kategori.equals(kategori),
                ))
                .getSingleOrNull();
        if (existing == null) {
          return into(jadwalRotasi).insert(
            JadwalRotasiCompanion.insert(
              blokId: blokId,
              kategori: kategori,
              intervalHari: intervalHari,
              tanggalTerakhir: tanggalTerakhir,
              tanggalBerikutnya: berikutnya,
            ),
          );
        }
        await (update(
          jadwalRotasi,
        )..where((row) => row.id.equals(existing.id))).write(
          JadwalRotasiCompanion(
            intervalHari: Value(intervalHari),
            tanggalTerakhir: Value(tanggalTerakhir),
            tanggalBerikutnya: Value(berikutnya),
          ),
        );
        return existing.id;
      }

      await (delete(jadwalRotasi)..where(
            (row) =>
                row.id.isNotValue(id) &
                row.blokId.equals(blokId) &
                row.kategori.equals(kategori),
          ))
          .go();

      await (update(jadwalRotasi)..where((row) => row.id.equals(id))).write(
        JadwalRotasiCompanion(
          blokId: Value(blokId),
          kategori: Value(kategori),
          intervalHari: Value(intervalHari),
          tanggalTerakhir: Value(tanggalTerakhir),
          tanggalBerikutnya: Value(berikutnya),
        ),
      );
      return id;
    });
  }
}

@DriftAccessor(tables: [LogPanen, PotonganPanen, PanenBlok, RotasiPanen])
class PanenDao extends DatabaseAccessor<AppDatabase> with _$PanenDaoMixin {
  PanenDao(super.db);

  Stream<List<LogPanenData>> watchAll() => (select(
    logPanen,
  )..orderBy([(row) => OrderingTerm.desc(row.tanggal)])).watch();

  Stream<List<LogPanenData>> watchUntukBlok(int blokId) =>
      (select(logPanen)
            ..where((row) => row.blokId.equals(blokId))
            ..orderBy([(row) => OrderingTerm.desc(row.tanggal)]))
          .watch();

  Stream<List<PanenRingkas>> watchPanenRingkas() => _watchRingkas();

  Stream<List<PanenRingkas>> watchPanenRingkasUntukBlok(int blokId) =>
      _watchRingkas(blokId: blokId);

  Stream<List<PanenRingkas>> _watchRingkas({int? blokId}) {
    final blokGabungan = alias(blokLahan, 'blok_gabungan');
    final query = select(logPanen).join([
      innerJoin(blokLahan, blokLahan.id.equalsExp(logPanen.blokId)),
      leftOuterJoin(rotasiPanen, rotasiPanen.id.equalsExp(logPanen.rotasiId)),
      leftOuterJoin(panenBlok, panenBlok.panenId.equalsExp(logPanen.id)),
      leftOuterJoin(
        blokGabungan,
        blokGabungan.id.equalsExp(panenBlok.blokId),
      ),
      leftOuterJoin(potonganPanen, potonganPanen.panenId.equalsExp(logPanen.id)),
    ]);
    query.orderBy([
      OrderingTerm.desc(logPanen.tanggal),
      OrderingTerm.desc(logPanen.id),
      OrderingTerm.asc(potonganPanen.id),
    ]);
    return query.watch().map((rows) {
      final grouped = <int, ({
        LogPanenData panen,
        BlokLahanData blok,
        RotasiPanenData? rotasi,
        Map<int, BlokLahanData> blokMap,
        Map<int, PotonganPanenData> potonganMap,
      })>{};
      for (final row in rows) {
        final panen = row.readTable(logPanen);
        final blok = row.readTable(blokLahan);
        final rotasi = row.readTableOrNull(rotasiPanen);
        final blokEkstra = row.readTableOrNull(blokGabungan);
        final item = row.readTableOrNull(potonganPanen);
        final entry = grouped.putIfAbsent(
          panen.id,
          () => (
            panen: panen,
            blok: blok,
            rotasi: rotasi,
            blokMap: <int, BlokLahanData>{},
            potonganMap: <int, PotonganPanenData>{},
          ),
        );
        if (blokEkstra != null) {
          entry.blokMap[blokEkstra.id] = blokEkstra;
        }
        if (item != null) {
          entry.potonganMap[item.id] = item;
        }
      }

      final hasil = <PanenRingkas>[];
      for (final entry in grouped.values) {
        final blokList = entry.blokMap.isEmpty
            ? <BlokLahanData>[entry.blok]
            : (entry.blokMap.values.toList()
                ..sort(
                  (a, b) => a.namaBlok.toLowerCase().compareTo(
                    b.namaBlok.toLowerCase(),
                  ),
                ));
        if (blokId != null && !blokList.any((b) => b.id == blokId)) {
          continue;
        }
        hasil.add((
          panen: entry.panen,
          blok: blokList.first,
          blokList: blokList,
          potongan: entry.potonganMap.values.toList(),
          rotasi: entry.rotasi,
        ));
      }
      return hasil;
    });
  }

  Stream<List<RotasiPanenData>> watchRotasiPanen() =>
      (select(rotasiPanen)..orderBy([
            (row) => OrderingTerm.desc(row.tanggalMulai),
            (row) => OrderingTerm.desc(row.id),
          ]))
          .watch();

  Future<int> simpanRotasiPanen(
    RotasiPanenCompanion data, {
    List<int> panenIds = const [],
  }) => transaction(() async {
    final id = await into(rotasiPanen).insert(data);
    if (panenIds.isNotEmpty) {
      await (update(logPanen)..where((row) => row.id.isIn(panenIds))).write(
        LogPanenCompanion(rotasiId: Value(id)),
      );
    }
    return id;
  });

  Future<void> perbaruiRotasiPanen(
    RotasiPanenData data, {
    required List<int> panenIds,
  }) => transaction(() async {
    await update(rotasiPanen).replace(data);
    await (update(logPanen)..where((row) => row.rotasiId.equals(data.id)))
        .write(const LogPanenCompanion(rotasiId: Value(null)));
    if (panenIds.isNotEmpty) {
      await (update(logPanen)..where((row) => row.id.isIn(panenIds))).write(
        LogPanenCompanion(rotasiId: Value(data.id)),
      );
    }
  });

  Future<int> deleteRotasiPanen(int id) =>
      (delete(rotasiPanen)..where((row) => row.id.equals(id))).go();

  Future<List<PotonganPanenData>> getPotonganUntukPanen(int panenId) =>
      (select(potonganPanen)
            ..where((row) => row.panenId.equals(panenId))
            ..orderBy([(row) => OrderingTerm.asc(row.id)]))
          .get();

  List<int> _normalisasiBlokIds(int primaryBlokId, List<int>? blokIds) {
    final seen = <int>{};
    final result = <int>[];
    final sumber = (blokIds == null || blokIds.isEmpty)
        ? [primaryBlokId]
        : blokIds;
    for (final id in sumber) {
      if (seen.add(id)) {
        result.add(id);
      }
    }
    if (result.isEmpty) {
      result.add(primaryBlokId);
    }
    return result;
  }

  Future<void> _simpanRelasiPanen(
    int panenId,
    List<int> blokIds,
    List<PotonganPanenCompanion> items,
  ) async {
    await batch((b) {
      b.insertAll(
        panenBlok,
        [
          for (final id in blokIds)
            PanenBlokCompanion.insert(panenId: panenId, blokId: id),
        ],
        mode: InsertMode.insertOrIgnore,
      );
      if (items.isNotEmpty) {
        b.insertAll(
          potonganPanen,
          [for (final item in items) item.copyWith(panenId: Value(panenId))],
        );
      }
    });
  }

  Future<int> simpanPanen(
    LogPanenCompanion panen,
    List<PotonganPanenCompanion> items, {
    List<int>? blokIds,
  }) => transaction(() async {
    final primaryBlokId = panen.blokId.present ? panen.blokId.value : 0;
    final ids = _normalisasiBlokIds(primaryBlokId, blokIds);
    final header = ids.first != primaryBlokId
        ? panen.copyWith(blokId: Value(ids.first))
        : panen;
    final id = await into(logPanen).insert(header);
    await _simpanRelasiPanen(id, ids, items);
    return id;
  });

  Future<void> perbaruiPanen(
    LogPanenData panen,
    List<PotonganPanenCompanion> items, {
    List<int>? blokIds,
  }) => transaction(() async {
    final ids = _normalisasiBlokIds(panen.blokId, blokIds);
    final header = ids.first != panen.blokId
        ? panen.copyWith(blokId: ids.first)
        : panen;
    await update(logPanen).replace(header);
    await (delete(panenBlok)
          ..where((row) => row.panenId.equals(panen.id)))
        .go();
    await (delete(potonganPanen)
          ..where((row) => row.panenId.equals(panen.id)))
        .go();
    await _simpanRelasiPanen(panen.id, ids, items);
  });

  Future<int> insertPanen(Insertable<LogPanenData> panen) =>
      into(logPanen).insert(panen);

  Future<bool> updatePanen(LogPanenData panen) =>
      update(logPanen).replace(panen);

  Future<int> deletePanen(int id) =>
      (delete(logPanen)..where((row) => row.id.equals(id))).go();
}

@DriftAccessor(tables: [CatatanBebas, BlokLahan, CatatanTabungan])
class CatatanDao extends DatabaseAccessor<AppDatabase> with _$CatatanDaoMixin {
  CatatanDao(super.db);

  Stream<List<CatatanRingkas>> watchAll() {
    final query = select(catatanBebas).join([
      leftOuterJoin(blokLahan, blokLahan.id.equalsExp(catatanBebas.blokId)),
    ]);
    query.orderBy([
      OrderingTerm.desc(catatanBebas.disematkan),
      OrderingTerm.desc(catatanBebas.updatedAt),
      OrderingTerm.desc(catatanBebas.id),
    ]);
    return query.watch().map(
      (rows) => rows
          .map(
            (row) => (
              catatan: row.readTable(catatanBebas),
              blok: row.readTableOrNull(blokLahan),
            ),
          )
          .toList(),
    );
  }

  Future<int> insertCatatan(CatatanBebasCompanion data) =>
      into(catatanBebas).insert(data);

  Future<bool> updateCatatan(CatatanBebasData data) =>
      update(catatanBebas).replace(data);

  Future<void> toggleSematkan(int id, bool disematkan) =>
      (update(catatanBebas)..where((row) => row.id.equals(id))).write(
        CatatanBebasCompanion(disematkan: Value(disematkan)),
      );

  Future<int> deleteCatatan(int id) =>
      (delete(catatanBebas)..where((row) => row.id.equals(id))).go();

  Stream<List<CatatanTabunganData>> watchTabungan() =>
      (select(catatanTabungan)..orderBy([
            (row) => OrderingTerm.desc(row.tanggal),
            (row) => OrderingTerm.desc(row.id),
          ]))
          .watch();

  Future<int> insertTabungan(CatatanTabunganCompanion data) =>
      into(catatanTabungan).insert(data);

  Future<bool> updateTabungan(CatatanTabunganData data) =>
      update(catatanTabungan).replace(data);

  Future<int> deleteTabungan(int id) =>
      (delete(catatanTabungan)..where((row) => row.id.equals(id))).go();
}

@DriftDatabase(
  tables: [
    BlokLahan,
    AktivitasPerawatan,
    DetailMaterial,
    JadwalRotasi,
    RotasiPanen,
    LogPanen,
    PotonganPanen,
    PanenBlok,
    CatatanBebas,
    CatatanTabungan,
    PengaturanAplikasi,
  ],
  daos: [BlokLahanDao, PerawatanDao, PanenDao, CatatanDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  AppDatabase.forTesting([QueryExecutor? executor])
    : super(executor ?? NativeDatabase.memory());

  static const int currentSchemaVersion = 9;

  @override
  int get schemaVersion => currentSchemaVersion;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (migrator) => migrator.createAll(),
    onUpgrade: (migrator, from, to) async {
      if (from < 2) {
        await migrator.addColumn(logPanen, logPanen.gradingPersen);
      }
      if (from < 3) {
        await migrator.createTable(potonganPanen);
      }
      if (from < 4) {
        await migrator.createTable(panenBlok);
        await customStatement(
          'INSERT OR IGNORE INTO panen_blok (panen_id, blok_id) '
          'SELECT id, blok_id FROM log_panen',
        );
      }
      if (from < 5) {
        await migrator.createTable(rotasiPanen);
        await migrator.addColumn(logPanen, logPanen.rotasiId);
      }
      if (from < 6) {
        await migrator.addColumn(logPanen, logPanen.biayaPanenPerKg);
      }
      if (from < 7) {
        await migrator.createTable(catatanBebas);
      }
      if (from < 8) {
        await migrator.createTable(catatanTabungan);
      }
      if (from < 9) {
        await migrator.createTable(pengaturanAplikasi);
      }
    },
    beforeOpen: (_) async => customStatement('PRAGMA foreign_keys = ON'),
  );

  Future<String?> getPengaturan(String kunci) async {
    final row = await (select(
      pengaturanAplikasi,
    )..where((t) => t.kunci.equals(kunci))).getSingleOrNull();
    return row?.nilai;
  }

  Future<void> setPengaturan(String kunci, String nilai) =>
      into(pengaturanAplikasi).insertOnConflictUpdate(
        PengaturanAplikasiCompanion.insert(kunci: kunci, nilai: nilai),
      );

  /// Membuat snapshot tunggal yang konsisten tanpa menutup koneksi aktif.
  Future<File> exportSnapshotTo(File targetFile) async {
    if (await targetFile.exists()) {
      await targetFile.delete();
    }
    await targetFile.parent.create(recursive: true);
    final escapedPath = targetFile.path.replaceAll("'", "''");
    await customStatement("VACUUM INTO '$escapedPath'");
    return targetFile;
  }
}

const String kDatabaseFileName = 'sawitku.sqlite';

Future<File> resolveDatabaseFile() async {
  final directory = await getApplicationDocumentsDirectory();
  return File(p.join(directory.path, kDatabaseFileName));
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final file = await resolveDatabaseFile();

    return NativeDatabase.createInBackground(
      file,
      setup: (database) => database.execute('PRAGMA foreign_keys = ON'),
    );
  });
}

/// Baris aktivitas perawatan beserta data bloknya (hasil join).
typedef AktivitasRingkas = ({
  AktivitasPerawatanData aktivitas,
  BlokLahanData blok,
});

/// Baris log panen beserta daftar blok, potongan tambahan, dan rotasinya (hasil join).
typedef PanenRingkas = ({
  LogPanenData panen,
  BlokLahanData blok,
  List<BlokLahanData> blokList,
  List<PotonganPanenData> potongan,
  RotasiPanenData? rotasi,
});

/// Baris jadwal rotasi beserta data bloknya (hasil join).
typedef JadwalRingkas = ({JadwalRotasiData jadwal, BlokLahanData blok});

/// Baris catatan bebas beserta blok opsionalnya (hasil join).
typedef CatatanRingkas = ({CatatanBebasData catatan, BlokLahanData? blok});
