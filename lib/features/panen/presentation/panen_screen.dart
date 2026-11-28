import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/models/domain_models.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/filter_blok_chips.dart';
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
      appBar: AppBar(
        title: const Text('Panen'),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.agriculture_outlined, color: AppColors.accent),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'panen-fab',
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => PanenFormScreen(blokAwal: _blokTerpilih(blok)),
            ),
          );
        },
        icon: const Icon(Icons.add),
        label: const Text('Catat Panen'),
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
            child: panenAsync.when(
              data: (panen) {
                if (panen.isEmpty) {
                  return EmptyState(
                    icon: Icons.agriculture_outlined,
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
                              MaterialPageRoute<void>(
                                builder: (_) => PanenFormScreen(
                                  blokAwal: _blokTerpilih(blok),
                                ),
                              ),
                            ),
                            icon: const Icon(Icons.add),
                            label: const Text('Catat Panen'),
                          ),
                  );
                }

                var tonase = 0.0;
                var pendapatan = 0.0;
                var biaya = 0.0;
                var berat = 0.0;
                var janjang = 0;
                for (final item in panen) {
                  tonase += item.tonase;
                  pendapatan += item.pendapatan;
                  biaya += item.biayaPanen;
                  berat += item.beratKg;
                  janjang += item.jumlahJanjang;
                }

                return ListView(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
                  children: [
                    _RingkasanPanen(
                      tonase: tonase,
                      pendapatan: pendapatan,
                      biaya: biaya,
                      profit: pendapatan - biaya,
                      bjr: janjang > 0 ? berat / janjang : 0,
                      jumlah: panen.length,
                    ),
                    const SizedBox(height: 20),
                    const SectionHeader(
                      title: 'Riwayat Panen',
                      subtitle: 'Ketuk untuk melihat rincian timbangan',
                    ),
                    for (final item in panen)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: PanenTile(panen: item),
                      ),
                  ],
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => Center(
                child: EmptyState(
                  icon: Icons.error_outline,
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
    required this.jumlah,
  });

  final double tonase;
  final double pendapatan;
  final double biaya;
  final double profit;
  final double bjr;
  final int jumlah;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.accent, Color(0xFFD96800)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text(
                'Total pendapatan panen',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  '$jumlah catatan',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            formatRupiah(pendapatan),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 27,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 16),
          Row(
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
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(
                Icons.receipt_long_outlined,
                color: Colors.white70,
                size: 14,
              ),
              const SizedBox(width: 5),
              Text(
                'Biaya panen ${formatRupiah(biaya)}',
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 11,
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

class _StatPanen extends StatelessWidget {
  const _StatPanen({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14.5,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 1),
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
