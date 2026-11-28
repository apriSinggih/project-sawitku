import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/models/domain_models.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/filter_blok_chips.dart';
import '../../blok_lahan/providers/blok_providers.dart';
import '../providers/perawatan_providers.dart';
import '../widgets/aktivitas_tile.dart';
import 'perawatan_form_screen.dart';

class PerawatanScreen extends ConsumerStatefulWidget {
  const PerawatanScreen({super.key});

  @override
  ConsumerState<PerawatanScreen> createState() => _PerawatanScreenState();
}

class _PerawatanScreenState extends ConsumerState<PerawatanScreen> {
  int? _blokId;

  BlokKebun? _blokTerpilih(List<BlokKebun> blok) {
    for (final item in blok) {
      if (item.id == _blokId) return item;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final blokAsync = ref.watch(daftarBlokProvider);
    final blok = blokAsync.value ?? const <BlokKebun>[];
    final aktivitasAsync = _blokId == null
        ? ref.watch(aktivitasListProvider)
        : ref.watch(aktivitasUntukBlokProvider(_blokId!));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Perawatan'),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.grass, color: AppColors.primary),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'perawatan-fab',
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) =>
                  PerawatanFormScreen(blokAwal: _blokTerpilih(blok)),
            ),
          );
        },
        icon: const Icon(Icons.add_task),
        label: const Text('Catat Perawatan'),
      ),
      body: Column(
        children: [
          if (blok.isNotEmpty) ...[
            FilterBlokChips(
              blok: blok,
              selectedId: _blokId,
              onChanged: (id) => setState(() => _blokId = id),
            ),
            const SizedBox(height: 12),
          ],
          Expanded(
            child: aktivitasAsync.when(
              data: (aktivitas) {
                if (aktivitas.isEmpty) {
                  return EmptyState(
                    icon: Icons.grass,
                    title: 'Belum ada catatan perawatan',
                    message: blok.isEmpty
                        ? 'Tambahkan blok lahan terlebih dahulu, lalu catat '
                              'pemupukan, penyemprotan, atau pruning.'
                        : 'Catat aktivitas pemupukan, semprot gulma, atau '
                              'pruning pertama Anda.',
                    action: blok.isEmpty
                        ? null
                        : FilledButton.icon(
                            onPressed: () => Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => PerawatanFormScreen(
                                  blokAwal: _blokTerpilih(blok),
                                ),
                              ),
                            ),
                            icon: const Icon(Icons.add),
                            label: const Text('Catat Perawatan'),
                          ),
                  );
                }

                var totalBiaya = 0.0;
                for (final item in aktivitas) {
                  totalBiaya += item.totalBiaya;
                }

                return ListView(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
                  children: [
                    _RingkasanPerawatan(
                      totalBiaya: totalBiaya,
                      jumlah: aktivitas.length,
                      blokNama: _blokId == null
                          ? 'Semua blok'
                          : aktivitas.first.blok.namaBlok,
                    ),
                    const SizedBox(height: 20),
                    const SectionHeader(
                      title: 'Riwayat Perawatan',
                      subtitle: 'Ketuk untuk melihat rincian material',
                    ),
                    for (final item in aktivitas)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: AktivitasTile(aktivitas: item),
                      ),
                  ],
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => Center(
                child: EmptyState(
                  icon: Icons.error_outline,
                  title: 'Gagal memuat perawatan',
                  message: '$error',
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RingkasanPerawatan extends StatelessWidget {
  const _RingkasanPerawatan({
    required this.totalBiaya,
    required this.jumlah,
    required this.blokNama,
  });

  final double totalBiaya;
  final int jumlah;
  final String blokNama;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: AppColors.primaryLight,
              borderRadius: BorderRadius.circular(13),
            ),
            child: const Icon(
              Icons.receipt_long_outlined,
              color: AppColors.primary,
              size: 23,
            ),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Total biaya perawatan',
                  style: TextStyle(
                    fontSize: 11.5,
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  formatRupiah(totalBiaya),
                  style: const TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.3,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '$jumlah aktivitas • $blokNama',
                  style: const TextStyle(
                    fontSize: 11.5,
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
