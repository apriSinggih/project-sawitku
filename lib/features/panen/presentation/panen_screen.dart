import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/models/domain_models.dart';
import '../../../core/providers/privacy_provider.dart';
import '../../../core/theme/app_motion.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/filter_blok_chips.dart';
import '../../../core/widgets/glass_widgets.dart';
import '../../blok_lahan/providers/blok_providers.dart';
import '../providers/panen_providers.dart';
import '../widgets/panen_tile.dart';
import '../widgets/rotasi_panen_tile.dart';
import 'panen_form_screen.dart';
import 'rotasi_panen_form_screen.dart';

class PanenScreen extends ConsumerStatefulWidget {
  const PanenScreen({super.key});

  @override
  ConsumerState<PanenScreen> createState() => _PanenScreenState();
}

class _PanenScreenState extends ConsumerState<PanenScreen> {
  int? _blokId;
  int _tabIndex = 0;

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
    final rotasiAsync = ref.watch(rotasiPanenListProvider);
    final allRotasi = rotasiAsync.value ?? const <RotasiPanenItem>[];
    final sembunyi = ref.watch(sembunyikanNominalProvider);
    final reduceMotion = AppMotion.reduceMotion(context);

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: const GlassAppBar(
        title: 'Panen',
        subtitle: 'Tonase TBS, rotasi transport, dan pendapatan',
        actions: [NominalPrivacyButton(), SizedBox(width: 4)],
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 100),
        child: SafeArea(
          top: false,
          child: AnimatedSwitcher(
            duration: reduceMotion ? Duration.zero : AppMotion.fast,
            child: _tabIndex == 0
                ? GlassActionButton(
                    key: const ValueKey('fab-panen'),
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
                  )
                : GlassActionButton(
                    key: const ValueKey('fab-rotasi'),
                    icon: Icons.add_rounded,
                    label: 'Buat Rotasi',
                    onPressed: () {
                      Navigator.of(context).push(
                        SawitkuPageRoute<void>(
                          builder: (_) => const RotasiPanenFormScreen(),
                        ),
                      );
                    },
                  ),
          ),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: _PanenSegmentBar(
              selectedIndex: _tabIndex,
              jumlahRotasi: allRotasi.length,
              onChanged: (index) {
                if (_tabIndex == index) return;
                setState(() => _tabIndex = index);
              },
            ),
          ),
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
            child: _tabIndex == 0
                ? _RiwayatPanenView(
                    panenAsync: panenAsync,
                    blok: blok,
                    blokTerpilih: _blokTerpilih(blok),
                    blokId: _blokId,
                    rotasiList: allRotasi,
                    sembunyikanNominal: sembunyi,
                  )
                : _RotasiPanenView(
                    rotasiAsync: rotasiAsync,
                    blokId: _blokId,
                    sembunyikanNominal: sembunyi,
                  ),
          ),
        ],
      ),
    );
  }
}

class _RiwayatPanenView extends StatelessWidget {
  const _RiwayatPanenView({
    required this.panenAsync,
    required this.blok,
    required this.blokTerpilih,
    required this.blokId,
    required this.rotasiList,
    required this.sembunyikanNominal,
  });

  final AsyncValue<List<CatatanPanen>> panenAsync;
  final List<BlokKebun> blok;
  final BlokKebun? blokTerpilih;
  final int? blokId;
  final List<RotasiPanenItem> rotasiList;
  final bool sembunyikanNominal;

  @override
  Widget build(BuildContext context) {
    return panenAsync.when(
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
                        builder: (_) =>
                            PanenFormScreen(blokAwal: blokTerpilih),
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
        var biayaTransportRotasi = 0.0;
        for (final rotasi in rotasiList) {
          if (blokId == null || rotasi.mencakupBlok(blokId!)) {
            biayaTransportRotasi += rotasi.biayaTransport;
          }
        }
        final rataGrading = beratNett1 > 0
            ? (potonganGrading / beratNett1) * 100
            : 0.0;
        final jumlahGabungan = panen.where((item) => item.isGabungan).length;

        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 2, 16, 148),
          children: [
            FadeSlideIn(
              child: _RingkasanPanen(
                tonase: tonase,
                pendapatan: pendapatan,
                biaya: biaya,
                biayaTransport: biayaTransportRotasi,
                profit: pendapatan - biaya - biayaTransportRotasi,
                bjr: janjang > 0 ? beratNett1 / janjang : 0,
                rataGrading: rataGrading,
                jumlah: panen.length,
                jumlahGabungan: blokId != null ? jumlahGabungan : 0,
                sembunyikanNominal: sembunyikanNominal,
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
    );
  }
}

class _RotasiPanenView extends StatelessWidget {
  const _RotasiPanenView({
    required this.rotasiAsync,
    required this.blokId,
    required this.sembunyikanNominal,
  });

  final AsyncValue<List<RotasiPanenItem>> rotasiAsync;
  final int? blokId;
  final bool sembunyikanNominal;

  @override
  Widget build(BuildContext context) {
    return rotasiAsync.when(
      data: (semuaRotasi) {
        final list = blokId == null
            ? semuaRotasi
            : semuaRotasi
                  .where((item) => item.mencakupBlok(blokId!))
                  .toList();
        if (list.isEmpty) {
          return EmptyState(
            icon: Icons.local_shipping_rounded,
            title: 'Belum ada rotasi panen',
            message:
                'Kelompokkan panen dari beberapa blok dan tanggal ke dalam satu '
                'rotasi untuk mencatat biaya transport total.',
            action: FilledButton.icon(
              onPressed: () => Navigator.of(context).push(
                SawitkuPageRoute<void>(
                  builder: (_) => const RotasiPanenFormScreen(),
                ),
              ),
              icon: const Icon(Icons.add_rounded, size: 18),
              label: const Text('Buat Rotasi'),
            ),
          );
        }

        var totalTransport = 0.0;
        var totalTonase = 0.0;
        var totalBeratKg = 0.0;
        var totalProfit = 0.0;
        for (final item in list) {
          totalTransport += item.biayaTransport;
          totalTonase += item.totalTonase;
          totalBeratKg += item.totalBeratNett2Kg;
          totalProfit += item.profitBersih;
        }
        final transportPerKg = totalBeratKg > 0
            ? totalTransport / totalBeratKg
            : 0.0;

        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 2, 16, 148),
          children: [
            FadeSlideIn(
              child: _RingkasanRotasi(
                totalTransport: totalTransport,
                totalTonase: totalTonase,
                transportPerKg: transportPerKg,
                totalProfit: totalProfit,
                jumlahRotasi: list.length,
                sembunyikanNominal: sembunyikanNominal,
              ),
            ),
            const SizedBox(height: 22),
            const SectionHeader(
              title: 'Daftar Rotasi Panen',
              subtitle: 'Ketuk untuk rincian blok, tanggal, dan transport',
            ),
            for (var i = 0; i < list.length; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: FadeSlideIn(
                  delay: i < 5
                      ? AppMotion.staggerStep * (i + 1)
                      : Duration.zero,
                  child: RotasiPanenTile(rotasi: list[i]),
                ),
              ),
          ],
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, _) => Center(
        child: EmptyState(
          icon: Icons.error_outline_rounded,
          title: 'Gagal memuat rotasi',
          message: '$error',
        ),
      ),
    );
  }
}

class _PanenSegmentBar extends StatelessWidget {
  const _PanenSegmentBar({
    required this.selectedIndex,
    required this.jumlahRotasi,
    required this.onChanged,
  });

  final int selectedIndex;
  final int jumlahRotasi;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final reduceMotion = AppMotion.reduceMotion(context);
    final duration = reduceMotion ? Duration.zero : AppMotion.medium;

    return GlassSurface(
      tone: GlassTone.strong,
      borderRadius: AppRadius.pill,
      padding: const EdgeInsets.all(4),
      showShadow: false,
      child: SizedBox(
        height: 40,
        child: Stack(
          children: [
            AnimatedAlign(
              alignment: selectedIndex == 0
                  ? Alignment.centerLeft
                  : Alignment.centerRight,
              duration: duration,
              curve: AppMotion.easeOut,
              child: FractionallySizedBox(
                widthFactor: 0.5,
                heightFactor: 1,
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.primaryDark,
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                  ),
                ),
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: _PanenSegmentButton(
                    icon: Icons.agriculture_rounded,
                    label: 'Riwayat',
                    selected: selectedIndex == 0,
                    onTap: () => onChanged(0),
                  ),
                ),
                Expanded(
                  child: _PanenSegmentButton(
                    icon: Icons.local_shipping_rounded,
                    label: 'Rotasi',
                    badgeCount: jumlahRotasi,
                    selected: selectedIndex == 1,
                    onTap: () => onChanged(1),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _PanenSegmentButton extends StatelessWidget {
  const _PanenSegmentButton({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
    this.badgeCount = 0,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;
  final int badgeCount;

  @override
  Widget build(BuildContext context) {
    final color = selected ? Colors.white : AppColors.textSecondary;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 15, color: color),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
            if (badgeCount > 0) ...[
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                decoration: BoxDecoration(
                  color: selected
                      ? Colors.white.withValues(alpha: 0.22)
                      : AppColors.primaryLight,
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                ),
                child: Text(
                  '$badgeCount',
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                    color: selected ? Colors.white : AppColors.primary,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _RingkasanRotasi extends StatelessWidget {
  const _RingkasanRotasi({
    required this.totalTransport,
    required this.totalTonase,
    required this.transportPerKg,
    required this.totalProfit,
    required this.jumlahRotasi,
    required this.sembunyikanNominal,
  });

  final double totalTransport;
  final double totalTonase;
  final double transportPerKg;
  final double totalProfit;
  final int jumlahRotasi;
  final bool sembunyikanNominal;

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
                'TOTAL TRANSPORT ROTASI',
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
                  '$jumlahRotasi rotasi',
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
              value: totalTransport,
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
                    label: 'Tonase tercakup',
                    value: '${formatAngka(totalTonase)} ton',
                  ),
                ),
                Expanded(
                  child: _StatPanen(
                    label: 'Transport/kg',
                    value: '${formatRupiah(transportPerKg)}/kg',
                  ),
                ),
                Expanded(
                  child: _StatPanen(
                    label: 'Profit bersih',
                    value: formatRupiahCompactPrivasi(
                      totalProfit,
                      tersembunyi: sembunyikanNominal,
                    ),
                    accent: const Color(0xFFF0BE7C),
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

class _RingkasanPanen extends StatelessWidget {
  const _RingkasanPanen({
    required this.tonase,
    required this.pendapatan,
    required this.biaya,
    this.biayaTransport = 0,
    required this.profit,
    required this.bjr,
    required this.rataGrading,
    required this.jumlah,
    this.jumlahGabungan = 0,
    required this.sembunyikanNominal,
  });

  final double tonase;
  final double pendapatan;
  final double biaya;
  final double biayaTransport;
  final double profit;
  final double bjr;
  final double rataGrading;
  final int jumlah;
  final int jumlahGabungan;
  final bool sembunyikanNominal;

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
              formatter: (v) => formatRupiahPrivasi(
                v,
                tersembunyi: sembunyikanNominal,
              ),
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
                    value: formatRupiahCompactPrivasi(
                      profit,
                      tersembunyi: sembunyikanNominal,
                    ),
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
              Expanded(
                child: Text(
                  [
                    if (biayaTransport > 0)
                      'Panen ${formatRupiah(biaya)} • Transport ${formatRupiah(biayaTransport)}'
                    else
                      'Biaya panen ${formatRupiah(biaya)}',
                    if (rataGrading > 0)
                      'Grading rata-rata ${formatAngka(rataGrading)}%',
                  ].join(' • '),
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                  ),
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
