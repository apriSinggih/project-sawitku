import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/database/database_backup_helper.dart';
import '../../../core/database/database_provider.dart';
import '../../../core/local_backup/local_backup_file_picker.dart';

class LocalBackupState {
  const LocalBackupState({
    this.isExporting = false,
    this.isValidating = false,
    this.isRestoring = false,
    this.lastBackupAt,
    this.lastBackupLocation,
    this.errorMessage,
  });

  final bool isExporting;
  final bool isValidating;
  final bool isRestoring;
  final DateTime? lastBackupAt;
  final String? lastBackupLocation;
  final String? errorMessage;

  bool get isBusy => isExporting || isValidating || isRestoring;

  LocalBackupState copyWith({
    bool? isExporting,
    bool? isValidating,
    bool? isRestoring,
    DateTime? lastBackupAt,
    bool clearLastBackupAt = false,
    String? lastBackupLocation,
    String? errorMessage,
    bool clearError = false,
  }) {
    return LocalBackupState(
      isExporting: isExporting ?? this.isExporting,
      isValidating: isValidating ?? this.isValidating,
      isRestoring: isRestoring ?? this.isRestoring,
      lastBackupAt: clearLastBackupAt
          ? null
          : (lastBackupAt ?? this.lastBackupAt),
      lastBackupLocation: lastBackupLocation ?? this.lastBackupLocation,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

final localBackupControllerProvider =
    NotifierProvider<LocalBackupController, LocalBackupState>(
      LocalBackupController.new,
    );

class LocalBackupController extends Notifier<LocalBackupState> {
  static const _lastBackupKey = 'last_local_backup_at';

  @override
  LocalBackupState build() {
    ref.watch(appDatabaseProvider);
    _loadLastBackupMeta();
    return const LocalBackupState();
  }

  Future<void> _loadLastBackupMeta() async {
    try {
      final db = ref.read(appDatabaseProvider);
      final saved = await db.getPengaturan(_lastBackupKey);
      if (!ref.mounted) return;
      final parsed = saved == null ? null : DateTime.tryParse(saved);
      if (parsed != null) {
        state = state.copyWith(lastBackupAt: parsed);
      }
    } catch (_) {
      // Abaikan jika DB belum siap atau sudah ditutup saat teardown test.
    }
  }

  Future<String?> exportBackup() async {
    if (state.isBusy) return null;
    state = state.copyWith(isExporting: true, clearError: true);

    File? snapshotFile;
    try {
      final db = ref.read(appDatabaseProvider);
      final helper = ref.read(databaseBackupHelperProvider);
      final picker = ref.read(localBackupFilePickerProvider);

      snapshotFile = await helper.createTempSnapshot(db);
      final bytes = await snapshotFile.readAsBytes();
      final suggestedName =
          'sawitku_backup_${DateFormat('yyyyMMdd_HHmmss').format(DateTime.now())}.sqlite';

      final savedPath = await picker.saveBackupFile(
        suggestedFileName: suggestedName,
        bytes: bytes,
      );
      if (!ref.mounted) return savedPath;

      if (savedPath == null) {
        state = state.copyWith(isExporting: false);
        return null;
      }

      final now = DateTime.now();
      try {
        await db.setPengaturan(_lastBackupKey, now.toIso8601String());
      } catch (_) {
        // Abaikan kegagalan mencatat metadata waktu backup lokal.
      }
      if (!ref.mounted) return savedPath;

      state = state.copyWith(
        isExporting: false,
        lastBackupAt: now,
        lastBackupLocation: savedPath,
      );
      return savedPath;
    } catch (error) {
      if (!ref.mounted) return null;
      state = state.copyWith(
        isExporting: false,
        errorMessage: _formatError(error),
      );
      return null;
    } finally {
      if (snapshotFile != null && await snapshotFile.exists()) {
        await snapshotFile.delete();
      }
    }
  }

  Future<({File file, DatabaseSnapshotInfo info})?>
  pickAndValidateBackup() async {
    if (state.isBusy) return null;
    state = state.copyWith(isValidating: true, clearError: true);

    try {
      final picker = ref.read(localBackupFilePickerProvider);
      final helper = ref.read(databaseBackupHelperProvider);

      final file = await picker.pickBackupFile();
      if (!ref.mounted) return null;

      if (file == null) {
        state = state.copyWith(isValidating: false);
        return null;
      }

      final info = await helper.validateBackupFile(file);
      if (!ref.mounted) return null;

      state = state.copyWith(isValidating: false);
      return (file: file, info: info);
    } catch (error) {
      if (!ref.mounted) return null;
      state = state.copyWith(
        isValidating: false,
        errorMessage: _formatError(error),
      );
      return null;
    }
  }

  Future<bool> restoreValidatedBackup(File snapshotFile) async {
    if (state.isBusy) return false;
    state = state.copyWith(isRestoring: true, clearError: true);

    try {
      final helper = ref.read(databaseBackupHelperProvider);
      final currentDb = ref.read(appDatabaseProvider);

      await helper.restoreFromSnapshot(
        currentDb: currentDb,
        snapshotFile: snapshotFile,
        invalidateDatabase: () => ref.invalidate(appDatabaseProvider),
      );
      if (!ref.mounted) return true;

      state = state.copyWith(isRestoring: false);
      await _loadLastBackupMeta();
      return true;
    } catch (error) {
      if (!ref.mounted) return false;
      state = state.copyWith(
        isRestoring: false,
        errorMessage: _formatError(error),
      );
      return false;
    }
  }

  String _formatError(Object error) {
    if (error is DatabaseBackupException) return error.message;
    return '$error';
  }
}
