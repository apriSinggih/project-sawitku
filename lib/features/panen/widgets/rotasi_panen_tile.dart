import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_provider.dart';
import '../../../core/models/domain_models.dart';
import '../../../core/providers/privacy_provider.dart';
import '../../../core/theme/app_motion.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/glass_widgets.dart';
import '../presentation/rotasi_panen_form_screen.dart';

class RotasiPanenTile extends ConsumerWidget {
  const RotasiPanenTile({super.key, required this.rotasi});

  final RotasiPanenItem rotasi;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sembunyi = ref.watch(sembunyikanNominalProvider);
    final awal = formatTanggalPendek(rotasi.tanggalAwalEfektif);
    final akhir = formatTanggalPendek(rotasi.tanggalAkhirEfektif);
    final rentang = awal == akhir ? awal : '$awal – $akhir';

    return AppCard(
      padding: const EdgeInsets.all(14),
      onTap: () => showRotasiPanenDetail(context, rotasi),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppColors.primaryLight,
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: const Icon(
                  Icons.local_shipping_rounded,
                  color: AppColors.primary,
                  size: 21,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            rotasi.nama,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 7,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primaryLight,
                            borderRadius: BorderRadius.circular(AppRadius.pill),
                          ),
                          child: Text(
                            '${rotasi.daftarPanen.length} panen',
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${rotasi.labelBlok} • $rentang',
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
                  const Text(
                    'Transport',
                    style: TextStyle(
                      fontSize: 10,
                      color: AppColors.textTertiary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    formatRupiah(rotasi.biayaTransport),
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w800,
                      color: AppColors.accent,
                      fontFeatures: [FontFeature.tabularFigures()],
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Divider(),
          const SizedBox(height: 8),
          Row(
            children: [
              _InfoRotasiKecil(
                label: 'Total tonase',
                value: '${formatAngka(rotasi.totalTonase)} ton',
              ),
              const SizedBox(width: 18),
              _InfoRotasiKecil(
                label: 'Transport/kg',
                value: '${formatRupiah(rotasi.biayaTransportPerKg)}/kg',
              ),
              const Spacer(),
              Text(
                'Profit ${formatRupiahCompactPrivasi(rotasi.profitBersih, tersembunyi: sembunyi)}',
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w800,
                  fontFeatures: const [FontFeature.tabularFigures()],
                  color: rotasi.profitBersih >= 0
                      ? AppColors.primary
                      : AppColors.danger,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _InfoRotasiKecil extends StatelessWidget {
  const _InfoRotasiKecil({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 10.5,
            color: AppColors.textTertiary,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 1),
        Text(
          value,
          style: const TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w700,
            fontFeatures: [FontFeature.tabularFigures()],
          ),
        ),
      ],
    );
  }
}

Future<void> showRotasiPanenDetail(
  BuildContext context,
  RotasiPanenItem rotasi,
) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: AppColors.textPrimary.withValues(alpha: 0.28),
    builder: (context) => _RotasiPanenSheet(rotasi: rotasi),
  );
}

class _RotasiPanenSheet extends ConsumerWidget {
  const _RotasiPanenSheet({required this.rotasi});

  final RotasiPanenItem rotasi;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sembunyi = ref.watch(sembunyikanNominalProvider);
    final awal = formatTanggal(rotasi.tanggalAwalEfektif);
    final akhir = formatTanggal(rotasi.tanggalAkhirEfektif);
    final rentang = awal == akhir ? awal : '$awal – $akhir';

    return DraggableScrollableSheet(
      initialChildSize: 0.72,
      minChildSize: 0.45,
      maxChildSize: 0.94,
      expand: false,
      builder: (context, scrollController) => ClipRRect(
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
              child: ListView(
                controller: scrollController,
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 24),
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
                          color: AppColors.primaryLight,
                          borderRadius: BorderRadius.circular(AppRadius.md),
                        ),
                        child: const Icon(
                          Icons.local_shipping_rounded,
                          color: AppColors.primary,
                          size: 22,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              rotasi.nama,
                              style: const TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              rentang,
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
                          label: 'Blok tercakup',
                          value: rotasi.semuaBlok.isEmpty
                              ? '-'
                              : rotasi.labelBlokLengkap,
                        ),
                        const Divider(),
                        InfoRow(
                          label: 'Jumlah catatan panen',
                          value:
                              '${rotasi.daftarPanen.length} catatan '
                              '(${rotasi.jumlahTanggalPanen} tanggal)',
                        ),
                        const Divider(),
                        InfoRow(
                          label: 'Total tonase Nett 2',
                          value:
                              '${formatAngka(rotasi.totalBeratNett2Kg)} kg '
                              '(${formatAngka(rotasi.totalTonase)} ton)',
                        ),
                        const Divider(),
                        InfoRow(
                          label: 'Total pendapatan',
                          value: formatRupiahPrivasi(
                            rotasi.totalPendapatan,
                            tersembunyi: sembunyi,
                          ),
                          valueColor: AppColors.primary,
                        ),
                        const Divider(),
                        InfoRow(
                          label: 'Biaya panen per catatan',
                          value: formatRupiah(rotasi.totalBiayaPanen),
                        ),
                        const Divider(),
                        InfoRow(
                          label: 'Biaya transport total rotasi',
                          value: formatRupiah(rotasi.biayaTransport),
                          valueColor: AppColors.accent,
                        ),
                        const Divider(),
                        InfoRow(
                          label: 'Biaya transport per kg',
                          value: '${formatRupiah(rotasi.biayaTransportPerKg)}/kg',
                        ),
                        const Divider(),
                        InfoRow(
                          label: 'Profit bersih rotasi',
                          value: formatRupiahPrivasi(
                            rotasi.profitBersih,
                            tersembunyi: sembunyi,
                          ),
                          valueColor: rotasi.profitBersih >= 0
                              ? AppColors.primary
                              : AppColors.danger,
                        ),
                        if (rotasi.catatan != null &&
                            rotasi.catatan!.trim().isNotEmpty) ...[
                          const Divider(),
                          InfoRow(label: 'Catatan', value: rotasi.catatan!),
                        ],
                      ],
                    ),
                  ),
                  if (rotasi.daftarPanen.isNotEmpty) ...[
                    const SizedBox(height: 16),
                    const SectionHeader(
                      title: 'Daftar Panen dalam Rotasi',
                      subtitle: 'Catatan panen yang terhubung',
                    ),
                    GlassSurface(
                      tone: GlassTone.tinted,
                      showShadow: false,
                      child: Column(
                        children: [
                          for (var i = 0; i < rotasi.daftarPanen.length; i++) ...[
                            InfoRow(
                              label:
                                  '${rotasi.daftarPanen[i].labelBlok} • '
                                  '${formatTanggalPendek(rotasi.daftarPanen[i].tanggal)}',
                              value:
                                  '${formatAngka(rotasi.daftarPanen[i].beratNett2Kg)} kg',
                            ),
                            if (i < rotasi.daftarPanen.length - 1)
                              const Divider(),
                          ],
                        ],
                      ),
                    ),
                  ],
                  const SizedBox(height: 20),
                  FilledButton.icon(
                    onPressed: () {
                      final navigator = Navigator.of(context);
                      navigator.pop();
                      navigator.push(
                        SawitkuPageRoute<void>(
                          builder: (_) =>
                              RotasiPanenFormScreen(rotasi: rotasi),
                        ),
                      );
                    },
                    icon: const Icon(Icons.edit_rounded, size: 18),
                    label: const Text('Edit Rotasi & Transport'),
                  ),
                  const SizedBox(height: 10),
                  OutlinedButton.icon(
                    onPressed: () async {
                      final yakin = await showConfirmDialog(
                        context,
                        title: 'Hapus rotasi panen?',
                        message:
                            'Rotasi "${rotasi.nama}" akan dihapus. Catatan panen '
                            'yang terhubung tetap tersimpan tanpa ikatan rotasi.',
                      );
                      if (!yakin) return;
                      await ref
                          .read(appDatabaseProvider)
                          .panenDao
                          .deleteRotasiPanen(rotasi.id);
                      if (!context.mounted) return;
                      showAppSnackBar(context, 'Rotasi panen dihapus');
                      Navigator.of(context).pop();
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.danger,
                      side: const BorderSide(color: AppColors.danger),
                    ),
                    icon: const Icon(Icons.delete_outline_rounded, size: 18),
                    label: const Text('Hapus Rotasi'),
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
