import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_provider.dart';
import '../../../core/models/domain_models.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_widgets.dart';

class PanenTile extends StatelessWidget {
  const PanenTile({super.key, required this.panen, this.tampilkanBlok = true});

  final CatatanPanen panen;
  final bool tampilkanBlok;

  @override
  Widget build(BuildContext context) {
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
                  color: AppColors.accentLight,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.agriculture_outlined,
                  color: AppColors.accent,
                  size: 23,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      [
                        if (tampilkanBlok) panen.blok.namaBlok,
                        formatTanggal(panen.tanggal),
                      ].join(' • '),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${formatAngka(panen.beratKg)} kg • '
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
                formatRupiah(panen.pendapatan),
                style: const TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w800,
                  color: AppColors.primary,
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
                label: 'Tonase',
                value: '${formatAngka(panen.tonase)} ton',
              ),
              const SizedBox(width: 18),
              _InfoKecil(
                label: 'Biaya panen',
                value: formatRupiah(panen.biayaPanen),
              ),
              const Spacer(),
              Text(
                'Profit ${formatRupiahCompact(panen.profit)}',
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w800,
                  color: panen.profit >= 0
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
            color: AppColors.textSecondary,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 1),
        Text(
          value,
          style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700),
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
    builder: (context) => _PanenSheet(panen: panen),
  );
}

class _PanenSheet extends ConsumerWidget {
  const _PanenSheet({required this.panen});

  final CatatanPanen panen;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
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
                      color: AppColors.accentLight,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(
                      Icons.agriculture_outlined,
                      color: AppColors.accent,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          panen.blok.namaBlok,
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
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              AppCard(
                color: AppColors.background,
                child: Column(
                  children: [
                    InfoRow(
                      label: 'Jumlah janjang',
                      value: '${panen.jumlahJanjang} janjang',
                    ),
                    const Divider(),
                    InfoRow(
                      label: 'Berat timbangan',
                      value: '${formatAngka(panen.beratKg)} kg',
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
                    const Divider(),
                    InfoRow(
                      label: 'Pendapatan',
                      value: formatRupiah(panen.pendapatan),
                      valueColor: AppColors.primary,
                    ),
                    const Divider(),
                    InfoRow(
                      label: 'Biaya panen & angkut',
                      value: formatRupiah(panen.biayaPanen),
                    ),
                    const Divider(),
                    InfoRow(
                      label: 'Profit panen',
                      value: formatRupiah(panen.profit),
                      valueColor: panen.profit >= 0
                          ? AppColors.primary
                          : AppColors.danger,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              OutlinedButton.icon(
                onPressed: () async {
                  final yakin = await showConfirmDialog(
                    context,
                    title: 'Hapus catatan panen?',
                    message:
                        'Catatan panen ${panen.blok.namaBlok} tanggal '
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
                icon: const Icon(Icons.delete_outline),
                label: const Text('Hapus Catatan Panen'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
