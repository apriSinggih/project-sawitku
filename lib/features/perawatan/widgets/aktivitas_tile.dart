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
import '../presentation/perawatan_form_screen.dart';
import '../providers/perawatan_providers.dart';

class AktivitasTile extends StatelessWidget {
  const AktivitasTile({
    super.key,
    required this.aktivitas,
    this.tampilkanBlok = true,
  });

  final Aktivitas aktivitas;
  final bool tampilkanBlok;

  @override
  Widget build(BuildContext context) {
    final kategori = KategoriPerawatan.fromKode(aktivitas.kategori);

    return AppCard(
      padding: const EdgeInsets.all(14),
      onTap: () => showAktivitasDetail(context, aktivitas),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: kategori.warnaLatar,
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: Icon(kategori.icon, color: kategori.warna, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  kategori.label,
                  style: const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  [
                    if (tampilkanBlok) aktivitas.blok.namaBlok,
                    formatTanggal(aktivitas.tanggal),
                  ].join(' • '),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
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
              Text(
                formatRupiah(aktivitas.totalBiaya),
                style: const TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w800,
                  fontFeatures: [FontFeature.tabularFigures()],
                ),
              ),
              const SizedBox(height: 2),
              const Text(
                'Total biaya',
                style: TextStyle(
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

Future<void> showAktivitasDetail(BuildContext context, Aktivitas aktivitas) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: AppColors.textPrimary.withValues(alpha: 0.28),
    builder: (context) => _AktivitasSheet(aktivitas: aktivitas),
  );
}

class _AktivitasSheet extends ConsumerWidget {
  const _AktivitasSheet({required this.aktivitas});

  final Aktivitas aktivitas;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final kategori = KategoriPerawatan.fromKode(aktivitas.kategori);
    final materialAsync = ref.watch(
      materialUntukAktivitasProvider(aktivitas.id),
    );

    return ClipRRect(
      borderRadius: const BorderRadius.vertical(
        top: Radius.circular(AppRadius.xl),
      ),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(context).height * 0.86,
          ),
          decoration: const BoxDecoration(
            color: AppColors.glassSurfaceStrong,
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(AppRadius.xl),
            ),
            border: Border(top: BorderSide(color: AppColors.glassBorder)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 10),
              Container(
                width: 42,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.border,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Flexible(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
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
                                  '${aktivitas.blok.namaBlok} • '
                                  '${formatTanggal(aktivitas.tanggal)}',
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    color: AppColors.textSecondary,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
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
                              label: 'Biaya tenaga kerja',
                              value: formatRupiah(aktivitas.biayaTenagaKerja),
                            ),
                            const Divider(),
                            InfoRow(
                              label: 'Biaya material',
                              value: formatRupiah(aktivitas.totalBiayaMaterial),
                            ),
                            const Divider(),
                            InfoRow(
                              label: 'Total biaya',
                              value: formatRupiah(aktivitas.totalBiaya),
                              valueColor: AppColors.primary,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      const SectionHeader(title: 'Material digunakan'),
                      materialAsync.when(
                        data: (materials) {
                          if (materials.isEmpty) {
                            return const Text(
                              'Tidak ada material yang dicatat.',
                              style: TextStyle(
                                fontSize: 13,
                                color: AppColors.textSecondary,
                              ),
                            );
                          }
                          return Column(
                            children: [
                              for (final material in materials)
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 8),
                                  child: AppCard(
                                    padding: const EdgeInsets.all(12),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                material.namaBahan,
                                                style: const TextStyle(
                                                  fontSize: 13.5,
                                                  fontWeight: FontWeight.w700,
                                                ),
                                              ),
                                              const SizedBox(height: 2),
                                              Text(
                                                [
                                                  '${formatAngka(material.jumlahTotal)} ${material.satuan}',
                                                  if (material.dosisPerPokok !=
                                                      null)
                                                    '${formatAngka(material.dosisPerPokok!)} kg/pokok',
                                                ].join(' • '),
                                                style: const TextStyle(
                                                  fontSize: 11.5,
                                                  color:
                                                      AppColors.textSecondary,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Text(
                                          formatRupiah(material.subtotal),
                                          style: const TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w800,
                                            fontFeatures: [
                                              FontFeature.tabularFigures(),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                            ],
                          );
                        },
                        loading: () => const Center(
                          child: Padding(
                            padding: EdgeInsets.all(12),
                            child: CircularProgressIndicator(),
                          ),
                        ),
                        error: (error, _) =>
                            Text('Gagal memuat material: $error'),
                      ),
                      if (aktivitas.catatan != null &&
                          aktivitas.catatan!.trim().isNotEmpty) ...[
                        const SizedBox(height: 16),
                        const SectionHeader(title: 'Catatan'),
                        Text(
                          aktivitas.catatan!,
                          style: const TextStyle(
                            fontSize: 13.5,
                            height: 1.5,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                      const SizedBox(height: 22),
                      FilledButton.icon(
                        onPressed: () {
                          final materials = materialAsync.asData?.value;
                          final navigator = Navigator.of(context);
                          navigator.pop();
                          navigator.push(
                            SawitkuPageRoute<void>(
                              builder: (_) => PerawatanFormScreen(
                                aktivitas: aktivitas,
                                materialAwal: materials,
                              ),
                            ),
                          );
                        },
                        icon: const Icon(Icons.edit_rounded, size: 18),
                        label: const Text('Edit Aktivitas'),
                      ),
                      const SizedBox(height: 10),
                      OutlinedButton.icon(
                        onPressed: () async {
                          final yakin = await showConfirmDialog(
                            context,
                            title: 'Hapus aktivitas?',
                            message:
                                'Aktivitas ${kategori.label.toLowerCase()} pada '
                                '${formatTanggal(aktivitas.tanggal)} beserta '
                                'materialnya akan dihapus permanen.',
                          );
                          if (!yakin) return;
                          await ref
                              .read(appDatabaseProvider)
                              .perawatanDao
                              .deleteAktivitas(aktivitas.id);
                          if (!context.mounted) return;
                          showAppSnackBar(
                            context,
                            'Aktivitas perawatan dihapus',
                          );
                          Navigator.of(context).pop();
                        },
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.danger,
                          side: const BorderSide(color: AppColors.danger),
                        ),
                        icon: const Icon(Icons.delete_outline_rounded, size: 18),
                        label: const Text('Hapus Aktivitas'),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
