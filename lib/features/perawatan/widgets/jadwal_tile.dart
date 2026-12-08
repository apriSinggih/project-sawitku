import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_provider.dart';
import '../../../core/models/domain_models.dart';
import '../../../core/theme/app_motion.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/utils/kategori.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/glass_widgets.dart';
import '../presentation/jadwal_form_screen.dart';
import '../presentation/perawatan_form_screen.dart';

class JadwalTile extends StatelessWidget {
  const JadwalTile({
    super.key,
    required this.jadwal,
    this.tampilkanBlok = true,
    this.onTap,
  });

  final JadwalPerawatan jadwal;
  final bool tampilkanBlok;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final kategori = KategoriPerawatan.fromKode(jadwal.kategori);
    final sisaHari = selisihHari(jadwal.tanggalBerikutnya);

    final (label, warna, latar) = switch (sisaHari) {
      < 0 => (
        formatSelisihHari(sisaHari),
        AppColors.danger,
        AppColors.dangerLight,
      ),
      <= 7 => (
        formatSelisihHari(sisaHari),
        AppColors.accent,
        AppColors.accentLight,
      ),
      _ => (
        formatTanggal(jadwal.tanggalBerikutnya),
        AppColors.primary,
        AppColors.primaryLight,
      ),
    };

    return AppCard(
      padding: const EdgeInsets.all(13),
      onTap: onTap ?? () => showJadwalDetail(context, jadwal),
      child: Row(
        children: [
          Container(
            width: 3,
            height: 36,
            decoration: BoxDecoration(
              color: warna,
              borderRadius: BorderRadius.circular(AppRadius.pill),
            ),
          ),
          const SizedBox(width: 10),
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: kategori.warnaLatar,
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: Icon(kategori.icon, color: kategori.warna, size: 19),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  kategori.label,
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  [
                    if (tampilkanBlok) jadwal.blok.namaBlok,
                    'Tiap ${jadwal.intervalHari} hari',
                  ].join(' • '),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11.5,
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              StatusBadge(label: label, color: warna, background: latar),
              const SizedBox(height: 4),
              Text(
                formatTanggalPendek(jadwal.tanggalBerikutnya),
                style: const TextStyle(
                  fontSize: 10.5,
                  color: AppColors.textTertiary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

Future<void> showJadwalDetail(BuildContext context, JadwalPerawatan jadwal) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: AppColors.textPrimary.withValues(alpha: 0.28),
    builder: (context) => _JadwalSheet(jadwal: jadwal),
  );
}

class _JadwalSheet extends ConsumerWidget {
  const _JadwalSheet({required this.jadwal});

  final JadwalPerawatan jadwal;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final kategori = KategoriPerawatan.fromKode(jadwal.kategori);
    final sisaHari = selisihHari(jadwal.tanggalBerikutnya);

    final (statusLabel, statusWarna, statusLatar) = switch (sisaHari) {
      < 0 => (
        formatSelisihHari(sisaHari),
        AppColors.danger,
        AppColors.dangerLight,
      ),
      <= 7 => (
        formatSelisihHari(sisaHari),
        AppColors.accent,
        AppColors.accentLight,
      ),
      _ => (
        formatSelisihHari(sisaHari),
        AppColors.primary,
        AppColors.primaryLight,
      ),
    };

    return ClipRRect(
      borderRadius: const BorderRadius.vertical(
        top: Radius.circular(AppRadius.xl),
      ),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          decoration: const BoxDecoration(
            color: AppColors.glassSurfaceStrong,
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(AppRadius.xl),
            ),
            border: Border(top: BorderSide(color: AppColors.glassBorder)),
          ),
          child: SafeArea(
            top: false,
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 42,
                      height: 4,
                      decoration: BoxDecoration(
                        color: AppColors.border,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: kategori.warnaLatar,
                          borderRadius: BorderRadius.circular(AppRadius.md),
                        ),
                        child: Icon(
                          kategori.icon,
                          color: kategori.warna,
                          size: 22,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              kategori.label,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              jadwal.blok.namaBlok,
                              style: const TextStyle(
                                fontSize: 12.5,
                                color: AppColors.textSecondary,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      StatusBadge(
                        label: statusLabel,
                        color: statusWarna,
                        background: statusLatar,
                      ),
                      const SizedBox(width: 4),
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.close_rounded, size: 20),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  GlassSurface(
                    tone: GlassTone.tinted,
                    showShadow: false,
                    child: Column(
                      children: [
                        InfoRow(
                          label: 'Blok lahan',
                          value: jadwal.blok.namaBlok,
                        ),
                        const Divider(),
                        InfoRow(
                          label: 'Interval rotasi',
                          value: 'Tiap ${jadwal.intervalHari} hari',
                        ),
                        const Divider(),
                        InfoRow(
                          label: 'Terakhir dikerjakan',
                          value: formatTanggal(jadwal.tanggalTerakhir),
                        ),
                        const Divider(),
                        InfoRow(
                          label: 'Jadwal berikutnya',
                          value: formatTanggal(jadwal.tanggalBerikutnya),
                          valueColor: statusWarna,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  FilledButton.icon(
                    onPressed: () {
                      final navigator = Navigator.of(context);
                      navigator.pop();
                      navigator.push(
                        SawitkuPageRoute<void>(
                          builder: (_) => PerawatanFormScreen(
                            blokAwal: jadwal.blok,
                            kategoriAwal: kategori,
                          ),
                        ),
                      );
                    },
                    icon: Icon(kategori.icon, size: 18),
                    label: Text('Catat ${kategori.label}'),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            final navigator = Navigator.of(context);
                            navigator.pop();
                            navigator.push(
                              SawitkuPageRoute<void>(
                                builder: (_) =>
                                    JadwalFormScreen(jadwal: jadwal),
                              ),
                            );
                          },
                          icon: const Icon(Icons.edit_rounded, size: 17),
                          label: const Text('Edit Jadwal'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () async {
                            final yakin = await showConfirmDialog(
                              context,
                              title: 'Hapus jadwal?',
                              message:
                                  'Jadwal ${kategori.label.toLowerCase()} pada '
                                  '${jadwal.blok.namaBlok} akan dihapus.',
                            );
                            if (!yakin) return;
                            await ref
                                .read(appDatabaseProvider)
                                .perawatanDao
                                .deleteJadwal(jadwal.id);
                            if (!context.mounted) return;
                            showAppSnackBar(
                              context,
                              'Jadwal perawatan dihapus',
                            );
                            Navigator.of(context).pop();
                          },
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.danger,
                            side: const BorderSide(color: AppColors.danger),
                          ),
                          icon: const Icon(
                            Icons.delete_outline_rounded,
                            size: 17,
                          ),
                          label: const Text('Hapus'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
