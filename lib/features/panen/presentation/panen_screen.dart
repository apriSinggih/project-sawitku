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
import '../providers/panen_providers.dart';
import '../widgets/panen_tile.dart';
import 'panen_form_screen.dart';

class PanenScreen extends ConsumerStatefulWidget {
  const PanenScreen({super.key});

  @override
  ConsumerState<PanenScreen> createState() => _PanenScreenState();
}

class _PanenScreenState extends ConsumerState<PanenScreen> {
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
    final panenAsync = _blokId == null
        ? ref.watch(panenListProvider)
        : ref.watch(panenUntukBlokProvider(_blokId!));

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: const GlassAppBar(
        title: 'Panen',
        subtitle: 'Tonase TBS, BJR, dan pendapatan',
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 82),
        child: SafeArea(
          top: false,
          child: GlassActionButton(
            icon: Icons.add_rounded,
            label: 'Catat Panen',
            onPressed: () {
              Navigator.of(context).push(
                SawitkuPageRoute<void>(
                  builder: (_) =>
                      PanenFormScreen(blokAwal: _blokTerpilih(blok)),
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
            child: panenAsync.when(
              data: (panen) {
                if (panen.isEmpty) {
                  return EmptyState(
                    icon: Icons.agriculture_rounded,
                    title: 'Belum ada catatan panen',
                    message: blok.isEmpty
                        ? 'Tambahkan blok lahan terlebih dahulu untuk mulai '
                              'mencatat hasil panen TBS.'
                        : 'Catat hasil timbangan TBS, harga, dan biaya panen '
                              'untuk melihat profitabilitas kebun.',
                    action: blok.isEmpty
                        ? null
                        : FilledButton.icon(
                            onPressed: () => Navigator.of(context).push(
                              SawitkuPageRoute<void>(
                                builder: (_) => PanenFormScreen(
                                  blokAwal: _blokTerpilih(blok),
                                ),
                              ),
                            ),
                            icon: const Icon(Icons.add_rounded, size: 18),
                            label: const Text('Catat Panen'),
                          ),
                  );
                }

                var tonase = 0.0;
                var pendapatan = 0.0;
                var biaya = 0.0;
                var beratNett1 = 0.0;
                var potonganGrading = 0.0;
                var janjang = 0;
                for (final item in panen) {
                  tonase += item.tonase;
                  pendapatan += item.pendapatan;
                  biaya += item.biayaPanen;
                  beratNett1 += item.beratNett1Kg;
                  potonganGrading += item.potonganGradingKg;
                  janjang += item.jumlahJanjang;
                }
                final rataGrading = beratNett1 > 0
                    ? (potonganGrading / beratNett1) * 100
                    : 0.0;
                final jumlahGabungan = panen
                    .where((item) => item.isGabungan)
                    .length;

                return ListView(
                  padding: const EdgeInsets.fromLTRB(16, 2, 16, 128),
                  children: [
                    FadeSlideIn(
                      child: _RingkasanPanen(
                        tonase: tonase,
                        pendapatan: pendapatan,
                        biaya: biaya,
                        profit: pendapatan - biaya,
                        bjr: janjang > 0 ? beratNett1 / janjang : 0,
                        rataGrading: rataGrading,
                        jumlah: panen.length,
                        jumlahGabungan: _blokId != null ? jumlahGabungan : 0,
                      ),
                    ),
                    const SizedBox(height: 22),
                    const SectionHeader(
                      title: 'Riwayat Panen',
                      subtitle: 'Ketuk untuk melihat, edit, atau hapus catatan',
                    ),
                    for (var i = 0; i < panen.length; i++)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: FadeSlideIn(
                          delay: i < 5
                              ? AppMotion.staggerStep * (i + 1)
                              : Duration.zero,
                          child: PanenTile(panen: panen[i]),
                        ),
                      ),
                  ],
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => Center(
                child: EmptyState(
                  icon: Icons.error_outline_rounded,
                  title: 'Gagal memuat panen',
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

class _RingkasanPanen extends StatelessWidget {
  const _RingkasanPanen({
    required this.tonase,
    required this.pendapatan,
    required this.biaya,
    required this.profit,
    required this.bjr,
    required this.rataGrading,
    required this.jumlah,
    this.jumlahGabungan = 0,
  });

  final double tonase;
  final double pendapatan;
  final double biaya;
  final double profit;
  final double bjr;
  final double rataGrading;
  final int jumlah;
  final int jumlahGabungan;

  @override
  Widget build(BuildContext context) {
    return GlassSurface(
      tone: GlassTone.dark,
      blur: true,
      borderRadius: AppRadius.xl,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text(
                'TOTAL PENDAPATAN PANEN',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.85,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.accent.withValues(alpha: 0.25),
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                  border: Border.all(
                    color: const Color(0xFFF0BE7C).withValues(alpha: 0.45),
                  ),
                ),
                child: Text(
                  '$jumlah catatan',
                  style: const TextStyle(
                    color: Color(0xFFF7D4A1),
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: AnimatedMetricText(
              value: pendapatan,
              formatter: formatRupiah,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.5,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(AppRadius.md),
              border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: _StatPanen(
                    label: 'Tonase',
                    value: '${formatAngka(tonase)} ton',
                  ),
                ),
                Expanded(
                  child: _StatPanen(
                    label: 'BJR rata-rata',
                    value: '${formatAngka(bjr)} kg',
                  ),
                ),
                Expanded(
                  child: _StatPanen(
                    label: 'Profit',
                    value: formatRupiahCompact(profit),
                    accent: const Color(0xFFF0BE7C),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.receipt_long_rounded, color: Colors.white70, size: 14),
              const SizedBox(width: 6),
              Text(
                rataGrading > 0
                    ? 'Biaya panen ${formatRupiah(biaya)} • '
                          'Grading rata-rata ${formatAngka(rataGrading)}%'
                    : 'Biaya panen & angkut ${formatRupiah(biaya)}',
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          if (jumlahGabungan > 0) ...[
            const SizedBox(height: 6),
            Text(
              'Termasuk $jumlahGabungan panen gabungan (berat tidak dipisah per blok)',
              style: const TextStyle(
                color: Color(0xFFBCE4D5),
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _StatPanen extends StatelessWidget {
  const _StatPanen({required this.label, required this.value, this.accent});

  final String label;
  final String value;
  final Color? accent;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: accent ?? Colors.white,
            fontSize: 14.5,
            fontWeight: FontWeight.w800,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 10.5,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
