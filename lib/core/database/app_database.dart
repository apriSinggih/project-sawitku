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

class LogPanen extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get blokId =>
      integer().references(BlokLahan, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get tanggal => dateTime()();
  IntColumn get jumlahJanjang => integer()();
  RealColumn get beratKg => real()();
  RealColumn get hargaPerKg => real()();
  RealColumn get biayaPanen => real()();
}

@DriftAccessor(tables: [BlokLahan])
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

  Future<int> deleteBlok(int id) =>
      (delete(blokLahan)..where((row) => row.id.equals(id))).go();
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

@DriftAccessor(tables: [LogPanen])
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

  Stream<List<PanenRingkas>> watchPanenRingkas() {
    final query = select(logPanen)
        .join([innerJoin(blokLahan, blokLahan.id.equalsExp(logPanen.blokId))]);
    query.orderBy([OrderingTerm.desc(logPanen.tanggal)]);
    return query.watch().map(
      (rows) => rows
          .map(
            (row) => (
              panen: row.readTable(logPanen),
              blok: row.readTable(blokLahan),
            ),
          )
          .toList(),
    );
  }

  Stream<List<PanenRingkas>> watchPanenRingkasUntukBlok(int blokId) {
    final query =
        select(logPanen).join([
            innerJoin(blokLahan, blokLahan.id.equalsExp(logPanen.blokId)),
          ])
          ..where(logPanen.blokId.equals(blokId))
          ..orderBy([OrderingTerm.desc(logPanen.tanggal)]);
    return query.watch().map(
      (rows) => rows
          .map(
            (row) => (
              panen: row.readTable(logPanen),
              blok: row.readTable(blokLahan),
            ),
          )
          .toList(),
    );
  }

  Future<int> insertPanen(Insertable<LogPanenData> panen) =>
      into(logPanen).insert(panen);

  Future<bool> updatePanen(LogPanenData panen) =>
      update(logPanen).replace(panen);

  Future<int> deletePanen(int id) =>
      (delete(logPanen)..where((row) => row.id.equals(id))).go();
}

@DriftDatabase(
  tables: [
    BlokLahan,
    AktivitasPerawatan,
    DetailMaterial,
    JadwalRotasi,
    LogPanen,
  ],
  daos: [BlokLahanDao, PerawatanDao, PanenDao],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  AppDatabase.forTesting([QueryExecutor? executor])
    : super(executor ?? NativeDatabase.memory());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (migrator) => migrator.createAll(),
    beforeOpen: (_) async => customStatement('PRAGMA foreign_keys = ON'),
  );
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final directory = await getApplicationDocumentsDirectory();
    final file = File(p.join(directory.path, 'sawitku.sqlite'));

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

/// Baris log panen beserta data bloknya (hasil join).
typedef PanenRingkas = ({LogPanenData panen, BlokLahanData blok});

/// Baris jadwal rotasi beserta data bloknya (hasil join).
typedef JadwalRingkas = ({JadwalRotasiData jadwal, BlokLahanData blok});
