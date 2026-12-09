import 'dart:io';
import 'dart:typed_data';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:sawitku/sawitku.dart';

void main() {
  late Directory tempDir;
  late File liveDbFile;
  late DatabaseBackupHelper helper;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('sawitku_backup_test_');
    liveDbFile = File(p.join(tempDir.path, 'docs', kDatabaseFileName));
    await liveDbFile.parent.create(recursive: true);

    helper = DatabaseBackupHelper(
      resolveDbFile: () async => liveDbFile,
      resolveTempDir: () async => Directory(p.join(tempDir.path, 'tmp')),
    );
  });

  tearDown(() async {
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  test('createTempSnapshot dan validateBackupFile berhasil pada DB valid', () async {
    final db = AppDatabase(NativeDatabase(liveDbFile));
    addTearDown(() async => db.close());

    await db.blokLahanDao.insertBlok(
      BlokLahanCompanion.insert(
        namaBlok: 'Blok Alpha',
        luasHektar: 3.5,
        jumlahPokok: 450,
        tahunTanam: 2019,
      ),
    );
    await db.catatanDao.insertCatatan(
      CatatanBebasCompanion.insert(
        judul: const Value('Memo'),
        isi: 'Pemupukan selesai',
      ),
    );

    final snapshot = await helper.createTempSnapshot(db);
    expect(await snapshot.exists(), isTrue);

    final info = await helper.validateBackupFile(snapshot);
    expect(info.schemaVersion, AppDatabase.currentSchemaVersion);
    expect(info.sizeBytes, greaterThan(100));
  });

  test('validateBackupFile menolak file non-SQLite atau korup', () async {
    final notSqlite = File(p.join(tempDir.path, 'bukan_sqlite.db'));
    await notSqlite.writeAsString('ini bukan database sqlite sama sekali' * 10);

    await expectLater(
      helper.validateBackupFile(notSqlite),
      throwsA(isA<DatabaseBackupException>()),
    );

    final tooShort = File(p.join(tempDir.path, 'pendek.db'));
    await tooShort.writeAsBytes([1, 2, 3, 4]);

    await expectLater(
      helper.validateBackupFile(tooShort),
      throwsA(isA<DatabaseBackupException>()),
    );
  });

  test('validateBackupFile menolak cadangan dengan versi skema lebih baru', () async {
    final db = AppDatabase(NativeDatabase(liveDbFile));
    await db.blokLahanDao.insertBlok(
      BlokLahanCompanion.insert(
        namaBlok: 'Blok Masa Depan',
        luasHektar: 1,
        jumlahPokok: 100,
        tahunTanam: 2022,
      ),
    );
    final snapshot = await helper.createTempSnapshot(db);
    await db.close();

    final bytes = await snapshot.readAsBytes();
    final futureVersionBytes = Uint8List.fromList(bytes);
    ByteData.sublistView(
      futureVersionBytes,
      60,
      64,
    ).setUint32(0, AppDatabase.currentSchemaVersion + 1);
    await snapshot.writeAsBytes(futureVersionBytes, flush: true);

    await expectLater(
      helper.validateBackupFile(snapshot),
      throwsA(
        isA<DatabaseBackupException>().having(
          (e) => e.message,
          'message',
          contains('versi aplikasi lebih baru'),
        ),
      ),
    );
  });

  test('restoreFromSnapshot mengganti DB aktif, menghapus WAL/SHM, dan memulihkan data', () async {
    final db1 = AppDatabase(NativeDatabase(liveDbFile));
    addTearDown(() async => db1.close());
    await db1.blokLahanDao.insertBlok(
      BlokLahanCompanion.insert(
        namaBlok: 'Blok Awal',
        luasHektar: 2.0,
        jumlahPokok: 250,
        tahunTanam: 2018,
      ),
    );
    final snapshot = await helper.createTempSnapshot(db1);

    await db1.blokLahanDao.insertBlok(
      BlokLahanCompanion.insert(
        namaBlok: 'Blok Setelah Backup',
        luasHektar: 4.0,
        jumlahPokok: 500,
        tahunTanam: 2021,
      ),
    );

    // Simulasikan file -wal / -shm yang tertinggal sebelum restore.
    final walFile = File('${liveDbFile.path}-wal');
    final shmFile = File('${liveDbFile.path}-shm');
    await walFile.writeAsBytes([1, 2, 3]);
    await shmFile.writeAsBytes([4, 5, 6]);

    var invalidated = false;
    final info = await helper.restoreFromSnapshot(
      currentDb: db1,
      snapshotFile: snapshot,
      invalidateDatabase: () => invalidated = true,
    );

    expect(invalidated, isTrue);
    expect(info.schemaVersion, AppDatabase.currentSchemaVersion);
    expect(await walFile.exists(), isFalse);
    expect(await shmFile.exists(), isFalse);

    final reopened = AppDatabase(NativeDatabase(liveDbFile));
    addTearDown(() async => reopened.close());

    final blokList = await reopened.blokLahanDao.watchAll().first;
    expect(blokList.map((b) => b.namaBlok), ['Blok Awal']);
  });
}
