import 'dart:io';

/// Representasi akun pengguna pada layanan penyimpanan cadangan cloud.
class CloudAccount {
  const CloudAccount({required this.email, this.displayName, this.photoUrl});

  final String email;
  final String? displayName;
  final String? photoUrl;
}

/// Metadata satu berkas cadangan database di cloud.
class CloudBackupEntry {
  const CloudBackupEntry({
    required this.id,
    required this.fileName,
    required this.modifiedTime,
    required this.sizeBytes,
    this.schemaVersion,
  });

  final String id;
  final String fileName;
  final DateTime modifiedTime;
  final int sizeBytes;
  final int? schemaVersion;
}

/// Kesalahan terstruktur yang dilempar oleh implementasi [CloudBackupService].
class CloudBackupException implements Exception {
  const CloudBackupException(this.message, {this.cause});

  final String message;
  final Object? cause;

  @override
  String toString() =>
      cause == null ? message : 'CloudBackupException: $message ($cause)';
}

/// Kontrak layanan cadangan cloud yang diimplementasikan di aplikasi root privat.
abstract interface class CloudBackupService {
  Future<CloudAccount?> getCurrentAccount();

  Future<CloudAccount?> signIn();

  Future<void> signOut();

  Future<CloudBackupEntry> uploadBackup(
    File snapshotFile, {
    required int schemaVersion,
    String? fileName,
  });

  Future<List<CloudBackupEntry>> listBackups();

  Future<File> downloadBackup(String backupId, File destinationFile);

  Future<void> deleteBackup(String backupId);
}
