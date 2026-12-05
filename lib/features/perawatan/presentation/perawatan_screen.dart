import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/models/domain_models.dart';
import '../../../core/theme/app_motion.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/filter_blok_chips.dart';
import '../../../core/widgets/glass_widgets.dart';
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
      backgroundColor: Colors.transparent,
      appBar: const GlassAppBar(
        title: 'Perawatan',
        subtitle: 'Pemupukan, gulma, dan pruning',
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 82),
        child: SafeArea(
          top: false,
          child: GlassActionButton(
            icon: Icons.add_rounded,
            label: 'Catat Perawatan',
            onPressed: () {
              Navigator.of(context).push(
                SawitkuPageRoute<void>(
                  builder: (_) =>
                      PerawatanFormScreen(blokAwal: _blokTerpilih(blok)),
                ),
              );
            },
          ),
        ),
      ),
      body: Column(
        children: [
          if (blok.isNotEmpty) ...[
            const SizedBox(height: 10),
            FilterBlokChips(
              blok: blok,
              selectedId: _blokId,
              onChanged: (id) => setState(() => _blokId = id),
            ),
            const SizedBox(height: 12),
          ] else
            const SizedBox(height: 8),
          Expanded(
            child: aktivitasAsync.when(
              data: (aktivitas) {
                if (aktivitas.isEmpty) {
                  return EmptyState(
                    icon: Icons.eco_rounded,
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
                              SawitkuPageRoute<void>(
                                builder: (_) => PerawatanFormScreen(
                                  blokAwal: _blokTerpilih(blok),
                                ),
                              ),
                            ),
                            icon: const Icon(Icons.add_rounded, size: 18),
                            label: const Text('Catat Perawatan'),
                          ),
                  );
                }

                var totalBiaya = 0.0;
                for (final item in aktivitas) {
                  totalBiaya += item.totalBiaya;
                }

                return ListView(
                  padding: const EdgeInsets.fromLTRB(16, 2, 16, 128),
                  children: [
                    FadeSlideIn(
                      child: _RingkasanPerawatan(
                        totalBiaya: totalBiaya,
                        jumlah: aktivitas.length,
                        blokNama: _blokId == null
                            ? 'Semua blok'
                            : aktivitas.first.blok.namaBlok,
                      ),
                    ),
                    const SizedBox(height: 22),
                    const SectionHeader(
                      title: 'Riwayat Perawatan',
                      subtitle: 'Ketuk untuk melihat rincian material',
                    ),
                    for (var i = 0; i < aktivitas.length; i++)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: FadeSlideIn(
                          delay: i < 5
                              ? AppMotion.staggerStep * (i + 1)
                              : Duration.zero,
                          child: AktivitasTile(aktivitas: aktivitas[i]),
                        ),
                      ),
                  ],
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => Center(
                child: EmptyState(
                  icon: Icons.error_outline_rounded,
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
    return GlassSurface(
      tone: GlassTone.dark,
      blur: true,
      borderRadius: AppRadius.xl,
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(AppRadius.md),
              border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
            ),
            child: const Icon(
              Icons.receipt_long_rounded,
              color: Color(0xFFBCE4D5),
              size: 22,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'TOTAL BIAYA PERAWATAN',
                  style: TextStyle(
                    fontSize: 10,
                    color: Colors.white70,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.8,
                  ),
                ),
                const SizedBox(height: 4),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: AnimatedMetricText(
                    value: totalBiaya,
                    formatter: formatRupiah,
                    style: const TextStyle(
                      fontSize: 24,
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.4,
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    _DarkGlassChip(label: '$jumlah aktivitas'),
                    _DarkGlassChip(label: blokNama),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DarkGlassChip extends StatelessWidget {
  const _DarkGlassChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(AppRadius.pill),
        border: Border.all(color: Colors.white.withValues(alpha: 0.16)),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 10.5,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
