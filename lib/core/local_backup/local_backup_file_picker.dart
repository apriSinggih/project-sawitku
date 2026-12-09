import 'dart:io';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../database/database_backup_helper.dart';

/// Abstraksi pemilih berkas lokal agar mudah diuji dan terisolasi dari plugin.
abstract interface class LocalBackupFilePicker {
  Future<String?> saveBackupFile({
    required String suggestedFileName,
    required Uint8List bytes,
  });

  Future<File?> pickBackupFile();
}

/// Implementasi pemilih berkas menggunakan `file_picker` (Android SAF / desktop).
class PlatformLocalBackupFilePicker implements LocalBackupFilePicker {
  const PlatformLocalBackupFilePicker();

  @override
  Future<String?> saveBackupFile({
    required String suggestedFileName,
    required Uint8List bytes,
  }) async {
    final savedUri = await FilePicker.saveFile(
      dialogTitle: 'Simpan cadangan Sawitku',
      fileName: suggestedFileName,
      bytes: bytes,
      mimeType: 'application/x-sqlite3',
    );
    if (savedUri == null) return null;

    if (savedUri.scheme == 'file') {
      final targetFile = File(savedUri.toFilePath());
      if (!await targetFile.exists() || await targetFile.length() == 0) {
        await targetFile.parent.create(recursive: true);
        await targetFile.writeAsBytes(bytes, flush: true);
      }
      return targetFile.path;
    }

    return savedUri.toString();
  }

  @override
  Future<File?> pickBackupFile() async {
    final picked = await FilePicker.pickFile(
      dialogTitle: 'Pilih file cadangan Sawitku',
      type: FileType.any,
    );
    if (picked == null) return null;

    final directPath = picked.path;
    if (directPath != null) {
      return File(directPath);
    }

    final tempDir = await getTemporaryDirectory();
    final safeName = p.basename(picked.name).replaceAll(RegExp(r'[^\w.\-]'), '_');
    final tempFile = File(
      p.join(
        tempDir.path,
        'sawitku_import_${DateTime.now().millisecondsSinceEpoch}_$safeName',
      ),
    );
    await tempFile.parent.create(recursive: true);
    final sink = tempFile.openWrite();
    try {
      await sink.addStream(picked.readAsByteStream());
      await sink.flush();
    } finally {
      await sink.close();
    }

    if (!await tempFile.exists()) {
      throw const DatabaseBackupException(
        'Berkas cadangan tidak dapat dibaca dari penyimpanan perangkat.',
      );
    }
    return tempFile;
  }
}

final localBackupFilePickerProvider = Provider<LocalBackupFilePicker>(
  (ref) => const PlatformLocalBackupFilePicker(),
);
