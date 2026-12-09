import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:path/path.dart' as p;

import '../../../core/database/app_database.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/glass_widgets.dart';
import '../providers/local_backup_controller.dart';

class LocalBackupScreen extends ConsumerWidget {
  const LocalBackupScreen({super.key});

  Future<void> _handleExport(BuildContext context, WidgetRef ref) async {
    final saved = await ref
        .read(localBackupControllerProvider.notifier)
        .exportBackup();
    if (!context.mounted) return;
    if (saved != null) {
      showAppSnackBar(context, 'Cadangan lokal berhasil disimpan.');
    } else {
      final err = ref.read(localBackupControllerProvider).errorMessage;
      if (err != null) {
        showAppSnackBar(context, err, isError: true);
      }
    }
  }

  Future<void> _handleRestore(BuildContext context, WidgetRef ref) async {
    final controller = ref.read(localBackupControllerProvider.notifier);
    final picked = await controller.pickAndValidateBackup();
    if (!context.mounted) return;
    if (picked == null) {
      final err = ref.read(localBackupControllerProvider).errorMessage;
      if (err != null) {
        showAppSnackBar(context, err, isError: true);
      }
      return;
    }

    final fileName = p.basename(picked.file.path);
    final sizeText = _formatFileSize(picked.info.sizeBytes);
    final confirm = await showConfirmDialog(
      context,
      title: 'Pulihkan cadangan ini?',
      message:
          'File "$fileName" ($sizeText, skema v${picked.info.schemaVersion}) '
          'akan menggantikan seluruh data lokal saat ini (blok, perawatan, '
          'panen, catatan, dan tabungan).',
      confirmLabel: 'Pulihkan',
      destructive: true,
    );
    if (!confirm || !context.mounted) return;

    final ok = await controller.restoreValidatedBackup(picked.file);
    if (!context.mounted) return;
    if (ok) {
      showAppSnackBar(
        context,
        'Data berhasil dipulihkan dari cadangan lokal.',
      );
    } else {
      final err = ref.read(localBackupControllerProvider).errorMessage;
      if (err != null) {
        showAppSnackBar(context, err, isError: true);
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(localBackupControllerProvider);

    return EucalyptusBackdrop(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: const GlassAppBar(
          title: 'Cadangan Lokal',
          subtitle: 'Simpan & pulihkan di penyimpanan HP',
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
          children: [
            if (state.errorMessage != null) ...[
              _LocalErrorBanner(message: state.errorMessage!),
              const SizedBox(height: 12),
            ],
            _ExportBackupCard(
              state: state,
              onExport: () => _handleExport(context, ref),
            ),
            const SizedBox(height: 16),
            _ImportBackupCard(
              state: state,
              onImport: () => _handleRestore(context, ref),
            ),
            const SizedBox(height: 16),
            const _LocalBackupTipsCard(),
          ],
        ),
      ),
    );
  }
}

class _ExportBackupCard extends StatelessWidget {
  const _ExportBackupCard({required this.state, required this.onExport});

  final LocalBackupState state;
  final VoidCallback onExport;

  @override
  Widget build(BuildContext context) {
    final lastBackupText = state.lastBackupAt == null
        ? null
        : DateFormat('d MMM yyyy, HH:mm', 'id_ID').format(state.lastBackupAt!);

    return GlassSurface(
      tone: GlassTone.tinted,
      blur: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Simpan ke Perangkat',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              StatusBadge(
                label: 'Skema v${AppDatabase.currentSchemaVersion}',
                color: AppColors.info,
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            'Ekspor snapshot utuh database (.sqlite) ke folder pilihan Anda '
            '(Download, Dokumen, kartu SD, atau penyimpanan lokal) tanpa perlu '
            'koneksi internet maupun akun Google.',
            style: TextStyle(
              fontSize: 13,
              height: 1.45,
              color: AppColors.textSecondary,
            ),
          ),
          if (lastBackupText != null) ...[
            const SizedBox(height: 10),
            Row(
              children: [
                const Icon(
                  Icons.history_rounded,
                  size: 15,
                  color: AppColors.primary,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    'Cadangan terakhir: $lastBackupText',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryDark,
                    ),
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: 14),
          FilledButton.icon(
            onPressed: state.isBusy ? null : onExport,
            icon: state.isExporting
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : const Icon(Icons.save_alt_rounded),
            label: Text(
              state.isExporting
                  ? 'Menyiapkan Cadangan...'
                  : 'Simpan Cadangan ke Perangkat',
            ),
          ),
        ],
      ),
    );
  }
}

class _ImportBackupCard extends StatelessWidget {
  const _ImportBackupCard({required this.state, required this.onImport});

  final LocalBackupState state;
  final VoidCallback onImport;

  @override
  Widget build(BuildContext context) {
    final busyImport = state.isValidating || state.isRestoring;
    final buttonLabel = state.isValidating
        ? 'Memeriksa File...'
        : state.isRestoring
        ? 'Memulihkan Data...'
        : 'Pilih File & Pulihkan';

    return GlassSurface(
      tone: GlassTone.strong,
      blur: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(
                Icons.restore_page_rounded,
                color: AppColors.primary,
                size: 20,
              ),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Pulihkan dari Perangkat',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            'Pilih file cadangan Sawitku (.sqlite) dari penyimpanan HP. File '
            'akan divalidasi integritas dan versi skemanya terlebih dahulu '
            'sebelum menggantikan data lokal.',
            style: TextStyle(
              fontSize: 13,
              height: 1.45,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 14),
          OutlinedButton.icon(
            onPressed: state.isBusy ? null : onImport,
            icon: busyImport
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.folder_open_rounded),
            label: Text(buttonLabel),
          ),
        ],
      ),
    );
  }
}

class _LocalBackupTipsCard extends StatelessWidget {
  const _LocalBackupTipsCard();

  @override
  Widget build(BuildContext context) {
    return const GlassSurface(
      tone: GlassTone.light,
      padding: EdgeInsets.all(14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.info_outline_rounded,
            size: 18,
            color: AppColors.textSecondary,
          ),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              'Tips: Anda dapat menyimpan salinan file .sqlite ke folder '
              'Download atau memindahkannya secara manual ke perangkat lain '
              'lewat kabel USB, microSD, atau aplikasi kirim file.',
              style: TextStyle(
                fontSize: 12,
                height: 1.45,
                color: AppColors.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LocalErrorBanner extends StatelessWidget {
  const _LocalErrorBanner({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return GlassSurface(
      tone: GlassTone.light,
      color: AppColors.dangerLight,
      borderColor: AppColors.danger.withValues(alpha: 0.35),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      showShadow: false,
      child: Row(
        children: [
          const Icon(
            Icons.error_outline_rounded,
            color: AppColors.danger,
            size: 18,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(
                fontSize: 12.5,
                color: AppColors.danger,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

String _formatFileSize(int bytes) {
  if (bytes <= 0) return '0 B';
  if (bytes < 1024) return '$bytes B';
  final kb = bytes / 1024;
  if (kb < 1024) return '${kb.toStringAsFixed(1)} KB';
  final mb = kb / 1024;
  return '${mb.toStringAsFixed(2)} MB';
}
