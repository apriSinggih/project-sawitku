import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_provider.dart';
import '../../../core/models/domain_models.dart';
import '../../../core/theme/app_motion.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/glass_dropdown.dart';
import '../../../core/widgets/glass_widgets.dart';
import '../providers/blok_providers.dart';
import 'blok_detail_screen.dart';
import 'blok_form_screen.dart';

class BlokLahanScreen extends ConsumerWidget {
  const BlokLahanScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final blokAsync = ref.watch(daftarBlokProvider);

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: const GlassAppBar(
        title: 'Blok Lahan',
        subtitle: 'Data areal kebun dan jumlah pokok',
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 100),
        child: SafeArea(
          top: false,
          child: GlassActionButton(
            icon: Icons.add_rounded,
            label: 'Tambah Blok',
            onPressed: () => _bukaForm(context),
          ),
        ),
      ),
      body: blokAsync.when(
        data: (blok) {
          if (blok.isEmpty) {
            return EmptyState(
              icon: Icons.map_rounded,
              title: 'Belum ada blok lahan',
              message:
                  'Tambahkan blok kebun pertama untuk mulai mencatat '
                  'perawatan dan panen.',
              action: FilledButton.icon(
                onPressed: () => _bukaForm(context),
                icon: const Icon(Icons.add_rounded, size: 18),
                label: const Text('Tambah Blok Pertama'),
              ),
            );
          }

          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 148),
            children: [
              FadeSlideIn(child: _RingkasanBlok(blok: blok)),
              const SizedBox(height: 22),
              SectionHeader(
                title: 'Daftar Blok',
                subtitle: '${blok.length} blok terdaftar',
              ),
              for (var i = 0; i < blok.length; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: FadeSlideIn(
                    delay: i < 5
                        ? AppMotion.staggerStep * (i + 1)
                        : Duration.zero,
                    child: _BlokCard(blok: blok[i]),
                  ),
                ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(
          child: EmptyState(
            icon: Icons.error_outline_rounded,
            title: 'Gagal memuat blok',
            message: '$error',
          ),
        ),
      ),
    );
  }

  void _bukaForm(BuildContext context, {BlokKebun? blok}) {
    Navigator.of(
      context,
    ).push(SawitkuPageRoute<void>(builder: (_) => BlokFormScreen(blok: blok)));
  }
}

class _RingkasanBlok extends StatelessWidget {
  const _RingkasanBlok({required this.blok});

  final List<BlokKebun> blok;

  @override
  Widget build(BuildContext context) {
    var luas = 0.0;
    var pokok = 0;
    for (final item in blok) {
      luas += item.luasHektar;
      pokok += item.jumlahPokok;
    }

    return GlassSurface(
      tone: GlassTone.dark,
      blur: true,
      borderRadius: AppRadius.xl,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'TOTAL KEBUN TERDAFTAR',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.85,
            ),
          ),
          const SizedBox(height: 6),
          AnimatedMetricText(
            value: luas,
            formatter: (v) => '${formatAngka(v)} ha',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(AppRadius.md),
              border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: _StatPutih(
                    label: 'Blok',
                    value: '${blok.length}',
                    icon: Icons.map_rounded,
                  ),
                ),
                Container(
                  width: 1,
                  height: 30,
                  color: Colors.white.withValues(alpha: 0.16),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: _StatPutih(
                    label: 'Jumlah pokok',
                    value: formatAngka(pokok),
                    icon: Icons.forest_rounded,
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

class _StatPutih extends StatelessWidget {
  const _StatPutih({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: const Color(0xFFBCE4D5), size: 18),
        const SizedBox(width: 9),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 15.5,
                fontWeight: FontWeight.w800,
                fontFeatures: [FontFeature.tabularFigures()],
              ),
            ),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 11,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _BlokCard extends ConsumerWidget {
  const _BlokCard({required this.blok});

  final BlokKebun blok;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AppCard(
      padding: const EdgeInsets.all(14),
      onTap: () => Navigator.of(context).push(
        SawitkuPageRoute<void>(
          builder: (_) => BlokDetailScreen(blokId: blok.id),
        ),
      ),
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
                  Icons.forest_rounded,
                  color: AppColors.primary,
                  size: 21,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      blok.namaBlok,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${formatAngka(blok.luasHektar)} ha • '
                      '${formatAngka(blok.jumlahPokok)} pokok',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: 'Opsi blok',
                onPressed: () => _bukaOpsi(context, ref),
                icon: const Icon(
                  Icons.more_vert_rounded,
                  size: 19,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: MetricPill(
                  icon: Icons.calendar_today_rounded,
                  label: 'Tahun tanam',
                  value: '${blok.tahunTanam}',
                  color: AppColors.accent,
                ),
              ),
              Expanded(
                child: MetricPill(
                  icon: Icons.eco_rounded,
                  label: 'Umur tanaman',
                  value: '${blok.umurTanaman} th',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _bukaOpsi(BuildContext context, WidgetRef ref) async {
    final result = await showGlassPickerSheet<String>(
      context,
      title: blok.namaBlok,
      subtitle: 'Pilih tindakan untuk blok ini',
      showSelection: false,
      options: const [
        GlassSelectOption(
          value: 'edit',
          label: 'Edit blok',
          subtitle: 'Ubah nama, luas, pokok, atau tahun tanam',
          icon: Icons.edit_rounded,
        ),
        GlassSelectOption(
          value: 'hapus',
          label: 'Hapus blok',
          subtitle: 'Hapus blok beserta riwayat terkait',
          icon: Icons.delete_outline_rounded,
          destructive: true,
        ),
      ],
    );
    if (!context.mounted || !result.selected) return;
    if (result.value == 'edit') {
      Navigator.of(context).push(
        SawitkuPageRoute<void>(builder: (_) => BlokFormScreen(blok: blok)),
      );
    } else if (result.value == 'hapus') {
      await _hapus(context, ref);
    }
  }

  Future<void> _hapus(BuildContext context, WidgetRef ref) async {
    final yakin = await showConfirmDialog(
      context,
      title: 'Hapus ${blok.namaBlok}?',
      message:
          'Seluruh riwayat perawatan, jadwal rotasi, dan panen pada blok ini '
          'ikut terhapus permanen.',
    );
    if (!yakin) return;
    await ref.read(appDatabaseProvider).blokLahanDao.deleteBlok(blok.id);
    if (!context.mounted) return;
    showAppSnackBar(context, 'Blok ${blok.namaBlok} dihapus');
  }
}
