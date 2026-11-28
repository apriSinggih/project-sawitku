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

  Future<int> insertAktivitas(Insertable<AktivitasPerawatanData> aktivitas) =>
      into(aktivitasPerawatan).insert(aktivitas);

  Future<bool> updateAktivitas(AktivitasPerawatanData aktivitas) =>
      update(aktivitasPerawatan).replace(aktivitas);

  Future<int> deleteAktivitas(int id) =>
      (delete(aktivitasPerawatan)..where((row) => row.id.equals(id))).go();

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

  Future<int> insertJadwal(Insertable<JadwalRotasiData> jadwal) =>
      into(jadwalRotasi).insert(jadwal);

  Future<bool> updateJadwal(JadwalRotasiData jadwal) =>
      update(jadwalRotasi).replace(jadwal);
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
