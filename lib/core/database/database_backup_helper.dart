import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'app_database.dart';

final databaseBackupHelperProvider = Provider<DatabaseBackupHelper>(
  (ref) => DatabaseBackupHelper(),
);

class DatabaseSnapshotInfo {
  const DatabaseSnapshotInfo({
    required this.schemaVersion,
    required this.sizeBytes,
  });

  final int schemaVersion;
  final int sizeBytes;
}

class DatabaseBackupException implements Exception {
  const DatabaseBackupException(this.message);

  final String message;

  @override
  String toString() => message;
}

/// Utilitas untuk membuat snapshot `.sqlite` yang konsisten, memvalidasi
/// berkas cadangan, dan melakukan restore aman beserta rollback lokal.
class DatabaseBackupHelper {
  DatabaseBackupHelper({
    Future<File> Function()? resolveDbFile,
    Future<Directory> Function()? resolveTempDir,
  }) : _resolveDbFile = resolveDbFile ?? resolveDatabaseFile,
       _resolveTempDir = resolveTempDir ?? getTemporaryDirectory;

  static final List<int> _sqliteHeaderMagic = ascii.encode(
    'SQLite format 3\x00',
  );

  final Future<File> Function() _resolveDbFile;
  final Future<Directory> Function() _resolveTempDir;

  Future<File> createTempSnapshot(AppDatabase db) async {
    final tempDir = await _resolveTempDir();
    final millis = DateTime.now().millisecondsSinceEpoch;
    final target = File(p.join(tempDir.path, 'sawitku_snapshot_$millis.sqlite'));
    return db.exportSnapshotTo(target);
  }

  Future<DatabaseSnapshotInfo> validateBackupFile(File candidateFile) async {
    if (!await candidateFile.exists()) {
      throw const DatabaseBackupException('File cadangan tidak ditemukan.');
    }

    final size = await candidateFile.length();
    if (size < 100) {
      throw const DatabaseBackupException(
        'File cadangan bukan database SQLite yang valid.',
      );
    }

    final raf = await candidateFile.open();
    late final Uint8List header;
    try {
      header = await raf.read(100);
    } finally {
      await raf.close();
    }

    if (header.length < 100) {
      throw const DatabaseBackupException(
        'File cadangan bukan database SQLite yang valid.',
      );
    }

    for (var i = 0; i < _sqliteHeaderMagic.length; i++) {
      if (header[i] != _sqliteHeaderMagic[i]) {
        throw const DatabaseBackupException(
          'File cadangan bukan database SQLite yang valid.',
        );
      }
    }

    final userVersion = ByteData.sublistView(header, 60, 64).getUint32(0);
    if (userVersion <= 0) {
      throw const DatabaseBackupException(
        'File cadangan tidak memiliki versi skema Sawitku yang valid.',
      );
    }
    if (userVersion > AppDatabase.currentSchemaVersion) {
      throw DatabaseBackupException(
        'Cadangan dibuat oleh versi aplikasi lebih baru (skema v$userVersion). '
        'Perbarui aplikasi terlebih dahulu.',
      );
    }

    final tempDir = await _resolveTempDir();
    final millis = DateTime.now().millisecondsSinceEpoch;
    final checkFile = File(
      p.join(tempDir.path, 'sawitku_validate_$millis.sqlite'),
    );
    await checkFile.parent.create(recursive: true);
    await candidateFile.copy(checkFile.path);

    final checkExecutor = NativeDatabase(checkFile);
    try {
      await checkExecutor.ensureOpen(_ValidationExecutorUser(userVersion));
      final integrityRows = await checkExecutor.runSelect(
        'PRAGMA integrity_check',
        const [],
      );
      final integrityResult = integrityRows.isNotEmpty
          ? integrityRows.first.values.first?.toString()
          : null;
      if (integrityResult != 'ok') {
        throw const DatabaseBackupException(
          'Pemeriksaan integritas database gagal.',
        );
      }

      final tableRows = await checkExecutor.runSelect(
        "SELECT name FROM sqlite_master WHERE type='table' AND name='blok_lahan'",
        const [],
      );
      if (tableRows.isEmpty) {
        throw const DatabaseBackupException(
          'File cadangan tidak berisi tabel aplikasi Sawitku.',
        );
      }
    } on DatabaseBackupException {
      rethrow;
    } catch (_) {
      throw const DatabaseBackupException(
        'File cadangan rusak atau tidak dapat dibaca.',
      );
    } finally {
      await checkExecutor.close();
      await _deleteIfExists(checkFile);
      await _deleteIfExists(File('${checkFile.path}-wal'));
      await _deleteIfExists(File('${checkFile.path}-shm'));
    }

    return DatabaseSnapshotInfo(schemaVersion: userVersion, sizeBytes: size);
  }

  Future<DatabaseSnapshotInfo> restoreFromSnapshot({
    required AppDatabase currentDb,
    required File snapshotFile,
    required void Function() invalidateDatabase,
  }) async {
    final info = await validateBackupFile(snapshotFile);

    final targetFile = await _resolveDbFile();
    final walFile = File('${targetFile.path}-wal');
    final shmFile = File('${targetFile.path}-shm');
    final rollbackFile = File('${targetFile.path}.bak');
    final stagedFile = File('${targetFile.path}.restore_tmp');

    // Tutup executor langsung agar file SQLite dilepas tanpa menunggu
    // stream subscription yang sedang dipause Riverpod di layar belakang.
    // invalidateDatabase() akan membuang provider AppDatabase lama secara aman.
    await currentDb.executor.close();

    try {
      await targetFile.parent.create(recursive: true);

      if (await targetFile.exists()) {
        await targetFile.copy(rollbackFile.path);
      }

      await _deleteIfExists(walFile);
      await _deleteIfExists(shmFile);
      await _deleteIfExists(stagedFile);

      await snapshotFile.copy(stagedFile.path);
      await _deleteIfExists(targetFile);
      await stagedFile.rename(targetFile.path);

      await _deleteIfExists(rollbackFile);
    } catch (error) {
      await _deleteIfExists(stagedFile);
      if (await rollbackFile.exists()) {
        await _deleteIfExists(targetFile);
        await rollbackFile.rename(targetFile.path);
      }
      if (error is DatabaseBackupException) rethrow;
      throw DatabaseBackupException('Gagal memulihkan database: $error');
    }

    invalidateDatabase();
    return info;
  }

  Future<void> _deleteIfExists(File file) async {
    if (await file.exists()) {
      await file.delete();
    }
  }
}

class _ValidationExecutorUser implements QueryExecutorUser {
  const _ValidationExecutorUser(this.schemaVersion);

  @override
  final int schemaVersion;

  @override
  Future<void> beforeOpen(
    QueryExecutor executor,
    OpeningDetails details,
  ) async {}
}
