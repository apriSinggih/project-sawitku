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
import '../widgets/jadwal_tile.dart';
import 'jadwal_form_screen.dart';
import 'perawatan_form_screen.dart';

class PerawatanScreen extends ConsumerStatefulWidget {
  const PerawatanScreen({super.key});

  @override
  ConsumerState<PerawatanScreen> createState() => _PerawatanScreenState();
}

class _PerawatanScreenState extends ConsumerState<PerawatanScreen> {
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
    final aktivitasAsync = _blokId == null
        ? ref.watch(aktivitasListProvider)
        : ref.watch(aktivitasUntukBlokProvider(_blokId!));
    final jadwalAsync = _blokId == null
        ? ref.watch(jadwalListProvider)
        : ref.watch(jadwalUntukBlokProvider(_blokId!));
    final jadwalList = jadwalAsync.value ?? const <JadwalPerawatan>[];
    final jumlahJatuhTempo = jadwalList
        .where((item) => selisihHari(item.tanggalBerikutnya) <= 7)
        .length;
    final reduceMotion = AppMotion.reduceMotion(context);

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: const GlassAppBar(
        title: 'Perawatan',
        subtitle: 'Histori aktivitas dan jadwal rotasi kebun',
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 100),
        child: SafeArea(
          top: false,
          child: AnimatedSwitcher(
            duration: reduceMotion ? Duration.zero : AppMotion.fast,
            child: _tabIndex == 0
                ? GlassActionButton(
                    key: const ValueKey('fab-perawatan'),
                    icon: Icons.add_rounded,
                    label: 'Catat Perawatan',
                    onPressed: () {
                      Navigator.of(context).push(
                        SawitkuPageRoute<void>(
                          builder: (_) => PerawatanFormScreen(
                            blokAwal: _blokTerpilih(blok),
                          ),
                        ),
                      );
                    },
                  )
                : GlassActionButton(
                    key: const ValueKey('fab-jadwal'),
                    icon: Icons.add_rounded,
                    label: 'Tambah Jadwal',
                    onPressed: () {
                      Navigator.of(context).push(
                        SawitkuPageRoute<void>(
                          builder: (_) =>
                              JadwalFormScreen(blokAwal: _blokTerpilih(blok)),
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
            child: _PerawatanSegmentBar(
              selectedIndex: _tabIndex,
              jumlahJatuhTempo: jumlahJatuhTempo,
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
            const SizedBox(height: 10),
          Expanded(
            child: _tabIndex == 0
                ? _RiwayatView(
                    aktivitasAsync: aktivitasAsync,
                    blok: blok,
                    blokTerpilih: _blokTerpilih(blok),
                    blokId: _blokId,
                  )
                : _JadwalView(
                    jadwalAsync: jadwalAsync,
                    blok: blok,
                    blokTerpilih: _blokTerpilih(blok),
                    blokId: _blokId,
                  ),
          ),
        ],
      ),
    );
  }
}

class _PerawatanSegmentBar extends StatelessWidget {
  const _PerawatanSegmentBar({
    required this.selectedIndex,
    required this.jumlahJatuhTempo,
    required this.onChanged,
  });

  final int selectedIndex;
  final int jumlahJatuhTempo;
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
                  child: _SegmentButton(
                    icon: Icons.history_rounded,
                    label: 'Riwayat',
                    selected: selectedIndex == 0,
                    onTap: () => onChanged(0),
                  ),
                ),
                Expanded(
                  child: _SegmentButton(
                    icon: Icons.event_repeat_rounded,
                    label: 'Jadwal',
                    badgeCount: jumlahJatuhTempo,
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

class _SegmentButton extends StatelessWidget {
  const _SegmentButton({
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
            Icon(icon, size: 16, color: color),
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
                      : AppColors.dangerLight,
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                ),
                child: Text(
                  '$badgeCount',
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                    color: selected ? Colors.white : AppColors.danger,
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

class _RiwayatView extends StatelessWidget {
  const _RiwayatView({
    required this.aktivitasAsync,
    required this.blok,
    required this.blokTerpilih,
    required this.blokId,
  });

  final AsyncValue<List<Aktivitas>> aktivitasAsync;
  final List<BlokKebun> blok;
  final BlokKebun? blokTerpilih;
  final int? blokId;

  @override
  Widget build(BuildContext context) {
    return aktivitasAsync.when(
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
                        builder: (_) =>
                            PerawatanFormScreen(blokAwal: blokTerpilih),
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
          padding: const EdgeInsets.fromLTRB(16, 2, 16, 148),
          children: [
            FadeSlideIn(
              child: _RingkasanPerawatan(
                totalBiaya: totalBiaya,
                jumlah: aktivitas.length,
                blokNama: blokId == null
                    ? 'Semua blok'
                    : aktivitas.first.blok.namaBlok,
              ),
            ),
            const SizedBox(height: 22),
            const SectionHeader(
              title: 'Riwayat Perawatan',
              subtitle: 'Ketuk untuk melihat, edit, atau hapus catatan',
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
    );
  }
}

class _JadwalView extends StatelessWidget {
  const _JadwalView({
    required this.jadwalAsync,
    required this.blok,
    required this.blokTerpilih,
    required this.blokId,
  });

  final AsyncValue<List<JadwalPerawatan>> jadwalAsync;
  final List<BlokKebun> blok;
  final BlokKebun? blokTerpilih;
  final int? blokId;

  @override
  Widget build(BuildContext context) {
    return jadwalAsync.when(
      data: (jadwal) {
        if (jadwal.isEmpty) {
          return EmptyState(
            icon: Icons.event_repeat_rounded,
            title: 'Belum ada jadwal perawatan',
            message: blok.isEmpty
                ? 'Tambahkan blok lahan terlebih dahulu, lalu atur jadwal '
                      'rotasi pemupukan, semprot gulma, atau pruning.'
                : 'Buat jadwal rotasi berkala agar pengingat perawatan blok '
                      'terpantau otomatis.',
            action: blok.isEmpty
                ? null
                : FilledButton.icon(
                    onPressed: () => Navigator.of(context).push(
                      SawitkuPageRoute<void>(
                        builder: (_) =>
                            JadwalFormScreen(blokAwal: blokTerpilih),
                      ),
                    ),
                    icon: const Icon(Icons.add_rounded, size: 18),
                    label: const Text('Tambah Jadwal'),
                  ),
          );
        }

        var lewat = 0;
        var dekat = 0;
        var aman = 0;
        for (final item in jadwal) {
          final sisa = selisihHari(item.tanggalBerikutnya);
          if (sisa < 0) {
            lewat++;
          } else if (sisa <= 7) {
            dekat++;
          } else {
            aman++;
          }
        }

        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 2, 16, 148),
          children: [
            FadeSlideIn(
              child: _RingkasanJadwal(
                total: jadwal.length,
                lewat: lewat,
                dekat: dekat,
                aman: aman,
                blokNama: blokId == null
                    ? 'Semua blok'
                    : jadwal.first.blok.namaBlok,
              ),
            ),
            const SizedBox(height: 22),
            const SectionHeader(
              title: 'Daftar Jadwal Rotasi',
              subtitle: 'Ketuk untuk catat aktivitas, edit, atau hapus jadwal',
            ),
            for (var i = 0; i < jadwal.length; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: FadeSlideIn(
                  delay: i < 5
                      ? AppMotion.staggerStep * (i + 1)
                      : Duration.zero,
                  child: JadwalTile(jadwal: jadwal[i]),
                ),
              ),
          ],
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, _) => Center(
        child: EmptyState(
          icon: Icons.error_outline_rounded,
          title: 'Gagal memuat jadwal',
          message: '$error',
        ),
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

class _RingkasanJadwal extends StatelessWidget {
  const _RingkasanJadwal({
    required this.total,
    required this.lewat,
    required this.dekat,
    required this.aman,
    required this.blokNama,
  });

  final int total;
  final int lewat;
  final int dekat;
  final int aman;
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
              Icons.event_repeat_rounded,
              color: Color(0xFFBCE4D5),
              size: 22,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'JADWAL ROTASI • ${blokNama.toUpperCase()}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 10,
                    color: Colors.white70,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.8,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '$total jadwal aktif',
                  style: const TextStyle(
                    fontSize: 23,
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.4,
                  ),
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    if (lewat > 0) _DarkGlassChip(label: '$lewat terlambat'),
                    if (dekat > 0) _DarkGlassChip(label: '$dekat ≤ 7 hari'),
                    _DarkGlassChip(label: '$aman terkendali'),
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
