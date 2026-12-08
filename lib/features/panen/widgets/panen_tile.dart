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
import '../presentation/panen_form_screen.dart';

class PanenTile extends ConsumerWidget {
  const PanenTile({super.key, required this.panen, this.tampilkanBlok = true});

  final CatatanPanen panen;
  final bool tampilkanBlok;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sembunyi = ref.watch(sembunyikanNominalProvider);
    return AppCard(
      padding: const EdgeInsets.all(14),
      onTap: () => showPanenDetail(context, panen),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: panen.isGabungan
                      ? AppColors.primaryLight
                      : AppColors.accentLight,
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: Icon(
                  panen.isGabungan
                      ? Icons.layers_rounded
                      : Icons.agriculture_rounded,
                  color: panen.isGabungan
                      ? AppColors.primary
                      : AppColors.accent,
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
                            [
                              if (tampilkanBlok || panen.isGabungan)
                                panen.labelBlok,
                              formatTanggal(panen.tanggal),
                            ].join(' • '),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        if (panen.isGabungan) ...[
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.primaryLight,
                              borderRadius: BorderRadius.circular(
                                AppRadius.pill,
                              ),
                            ),
                            child: const Text(
                              'Gabungan',
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Nett 1 ${formatAngka(panen.beratNett1Kg)} kg • '
                      '${panen.jumlahJanjang} janjang • '
                      'BJR ${formatAngka(panen.bjr)} kg',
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
              Text(
                formatRupiahPrivasi(
                  panen.pendapatan,
                  tersembunyi: sembunyi,
                ),
                style: const TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w800,
                  color: AppColors.primary,
                  fontFeatures: [FontFeature.tabularFigures()],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Divider(),
          const SizedBox(height: 8),
          Row(
            children: [
              _InfoKecil(
                label: (panen.gradingPersen > 0 || panen.adaPotonganBeratLain)
                    ? (panen.adaPotonganBeratLain
                          ? 'Nett 2'
                          : 'Nett 2 (-${formatAngka(panen.gradingPersen)}%)')
                    : 'Tonase',
                value: (panen.gradingPersen > 0 || panen.adaPotonganBeratLain)
                    ? '${formatAngka(panen.beratNett2Kg)} kg'
                    : '${formatAngka(panen.tonase)} ton',
              ),
              const SizedBox(width: 18),
              _InfoKecil(
                label: 'Biaya panen',
                value: formatRupiah(panen.biayaPanen),
              ),
              const Spacer(),
              Text(
                'Profit ${formatRupiahCompactPrivasi(panen.profit, tersembunyi: sembunyi)}',
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w800,
                  fontFeatures: const [FontFeature.tabularFigures()],
                  color: panen.profit >= 0
                      ? AppColors.primary
                      : AppColors.danger,
                ),
              ),
            ],
          ),
          if (panen.adaPotonganLain) ...[
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                '${panen.potonganLain.length} potongan lain: '
                '${panen.potonganLain.map((item) => item.nama).join(', ')}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 11,
                  color: AppColors.accent,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
          if (panen.namaRotasi != null) ...[
            const SizedBox(height: 6),
            Row(
              children: [
                const Icon(
                  Icons.local_shipping_rounded,
                  size: 13,
                  color: AppColors.primary,
                ),
                const SizedBox(width: 5),
                Expanded(
                  child: Text(
                    'Rotasi: ${panen.namaRotasi}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _InfoKecil extends StatelessWidget {
  const _InfoKecil({required this.label, required this.value});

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

Future<void> showPanenDetail(BuildContext context, CatatanPanen panen) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: AppColors.textPrimary.withValues(alpha: 0.28),
    builder: (context) => _PanenSheet(panen: panen),
  );
}

class _PanenSheet extends ConsumerWidget {
  const _PanenSheet({required this.panen});

  final CatatanPanen panen;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sembunyi = ref.watch(sembunyikanNominalProvider);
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
                          color: panen.isGabungan
                              ? AppColors.primaryLight
                              : AppColors.accentLight,
                          borderRadius: BorderRadius.circular(AppRadius.md),
                        ),
                        child: Icon(
                          panen.isGabungan
                              ? Icons.layers_rounded
                              : Icons.agriculture_rounded,
                          color: panen.isGabungan
                              ? AppColors.primary
                              : AppColors.accent,
                          size: 22,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              panen.isGabungan
                                  ? 'Panen Gabungan (${panen.semuaBlok.length} Blok)'
                                  : panen.blok.namaBlok,
                              style: const TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              formatTanggal(panen.tanggal),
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
                        if (panen.isGabungan) ...[
                          InfoRow(
                            label: 'Blok tergabung',
                            value: panen.labelBlokLengkap,
                          ),
                          const Divider(),
                          InfoRow(
                            label: 'Total luas blok',
                            value: '${formatAngka(panen.totalLuasHektar)} ha',
                          ),
                          const Divider(),
                        ],
                        if (panen.namaRotasi != null) ...[
                          InfoRow(
                            label: 'Rotasi panen',
                            value: panen.namaRotasi!,
                            valueColor: AppColors.primary,
                          ),
                          const Divider(),
                        ],
                        InfoRow(
                          label: 'Jumlah janjang',
                          value: '${panen.jumlahJanjang} janjang',
                        ),
                        const Divider(),
                        InfoRow(
                          label: 'Berat Nett 1',
                          value: '${formatAngka(panen.beratNett1Kg)} kg',
                        ),
                        const Divider(),
                        InfoRow(
                          label: 'Potongan grading',
                          value: panen.gradingPersen > 0
                              ? '${formatAngka(panen.gradingPersen)}% '
                                    '(-${formatAngka(panen.potonganGradingKg)} kg)'
                              : '0%',
                          valueColor: panen.gradingPersen > 0
                              ? AppColors.accent
                              : null,
                        ),
                        if (panen.adaPotonganBeratLain) ...[
                          const Divider(),
                          InfoRow(
                            label: 'Potongan berat lain',
                            value:
                                '-${formatAngka(panen.totalPotonganBeratLainKg)} kg',
                            valueColor: AppColors.accent,
                          ),
                        ],
                        const Divider(),
                        InfoRow(
                          label: 'Berat Nett 2 (dibayar)',
                          value: '${formatAngka(panen.beratNett2Kg)} kg',
                          valueColor: AppColors.primary,
                        ),
                        const Divider(),
                        InfoRow(
                          label: 'BJR (berat per janjang)',
                          value: '${formatAngka(panen.bjr)} kg',
                        ),
                        const Divider(),
                        InfoRow(
                          label: 'Harga TBS',
                          value: '${formatRupiah(panen.hargaPerKg)}/kg',
                        ),
                        if (panen.adaPotonganNominalLain) ...[
                          const Divider(),
                          InfoRow(
                            label: 'Pendapatan kotor',
                            value: formatRupiahPrivasi(
                              panen.pendapatanKotor,
                              tersembunyi: sembunyi,
                            ),
                          ),
                          const Divider(),
                          InfoRow(
                            label: 'Potongan biaya lain',
                            value:
                                '-${formatRupiah(panen.totalPotonganNominalRp)}',
                            valueColor: AppColors.accent,
                          ),
                        ],
                        const Divider(),
                        InfoRow(
                          label: 'Pendapatan',
                          value: formatRupiahPrivasi(
                            panen.pendapatan,
                            tersembunyi: sembunyi,
                          ),
                          valueColor: AppColors.primary,
                        ),
                        const Divider(),
                        InfoRow(
                          label: 'Biaya panen',
                          value:
                              panen.biayaPanenPerKg != null &&
                                  panen.biayaPanenPerKg! > 0
                              ? '${formatRupiah(panen.biayaPanen)} '
                                    '(${formatRupiah(panen.biayaPanenPerKg!)}/kg)'
                              : formatRupiah(panen.biayaPanen),
                        ),
                        const Divider(),
                        InfoRow(
                          label: 'Profit panen',
                          value: formatRupiahPrivasi(
                            panen.profit,
                            tersembunyi: sembunyi,
                          ),
                          valueColor: panen.profit >= 0
                              ? AppColors.primary
                              : AppColors.danger,
                        ),
                      ],
                    ),
                  ),
                  if (panen.adaPotonganLain) ...[
                    const SizedBox(height: 16),
                    const SectionHeader(
                      title: 'Rincian Potongan Lain',
                      subtitle: 'Setelah grading atau setelah Nett 2',
                    ),
                    GlassSurface(
                      tone: GlassTone.tinted,
                      showShadow: false,
                      child: Column(
                        children: [
                          for (var i = 0; i < panen.potonganLain.length; i++) ...[
                            _PotonganDetailRow(
                              item: panen.potonganLain[i],
                              beratSetelahGradingKg:
                                  panen.beratSetelahGradingKg,
                            ),
                            if (i < panen.potonganLain.length - 1)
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
                          builder: (_) => PanenFormScreen(panen: panen),
                        ),
                      );
                    },
                    icon: const Icon(Icons.edit_rounded, size: 18),
                    label: const Text('Edit Catatan Panen'),
                  ),
                  const SizedBox(height: 10),
                  OutlinedButton.icon(
                    onPressed: () async {
                      final label = panen.isGabungan
                          ? 'panen gabungan (${panen.labelBlokLengkap})'
                          : panen.blok.namaBlok;
                      final yakin = await showConfirmDialog(
                        context,
                        title: 'Hapus catatan panen?',
                        message:
                            'Catatan panen $label tanggal '
                            '${formatTanggal(panen.tanggal)} akan dihapus permanen.',
                      );
                      if (!yakin) return;
                      await ref
                          .read(appDatabaseProvider)
                          .panenDao
                          .deletePanen(panen.id);
                      if (!context.mounted) return;
                      showAppSnackBar(context, 'Catatan panen dihapus');
                      Navigator.of(context).pop();
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.danger,
                      side: const BorderSide(color: AppColors.danger),
                    ),
                    icon: const Icon(Icons.delete_outline_rounded, size: 18),
                    label: const Text('Hapus Catatan Panen'),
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

class _PotonganDetailRow extends StatelessWidget {
  const _PotonganDetailRow({
    required this.item,
    required this.beratSetelahGradingKg,
  });

  final PotonganPanenItem item;
  final double beratSetelahGradingKg;

  @override
  Widget build(BuildContext context) {
    final tahap = item.jenis.isPotonganBerat
        ? 'Setelah grading'
        : 'Setelah Nett 2';
    final nilaiTeks = switch (item.jenis) {
      JenisPotonganPanen.kg => '-${formatAngka(item.nilai)} kg',
      JenisPotonganPanen.persen =>
        '${formatAngka(item.nilai)}% '
            '(-${formatAngka(item.hitungPotonganBeratKg(beratSetelahGradingKg))} kg)',
      JenisPotonganPanen.rupiah =>
        '-${formatRupiah(item.hitungPotonganNominalRp())}',
    };

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.nama,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 1),
                Text(
                  tahap,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Text(
            nilaiTeks,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: AppColors.accent,
              fontFeatures: [FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
    );
  }
}
