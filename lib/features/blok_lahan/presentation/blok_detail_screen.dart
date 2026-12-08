import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_provider.dart';
import '../../../core/models/domain_models.dart';
import '../../../core/theme/app_motion.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/glass_widgets.dart';
import '../../panen/presentation/panen_form_screen.dart';
import '../../panen/providers/panen_providers.dart';
import '../../panen/widgets/panen_tile.dart';
import '../../perawatan/presentation/jadwal_form_screen.dart';
import '../../perawatan/presentation/perawatan_form_screen.dart';
import '../../perawatan/providers/perawatan_providers.dart';
import '../../perawatan/widgets/aktivitas_tile.dart';
import '../../perawatan/widgets/jadwal_tile.dart';
import '../providers/blok_providers.dart';
import 'blok_form_screen.dart';

class BlokDetailScreen extends ConsumerWidget {
  const BlokDetailScreen({super.key, required this.blokId});

  final int blokId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final blokAsync = ref.watch(blokByIdProvider(blokId));

    return blokAsync.when(
      data: (blok) {
        if (blok == null) {
          return const EucalyptusBackdrop(
            child: Scaffold(
              backgroundColor: Colors.transparent,
              appBar: GlassAppBar(title: 'Blok Lahan'),
              body: EmptyState(
                icon: Icons.search_off_rounded,
                title: 'Blok tidak ditemukan',
                message: 'Blok ini mungkin sudah dihapus.',
              ),
            ),
          );
        }

        return EucalyptusBackdrop(
          child: Scaffold(
            backgroundColor: Colors.transparent,
            appBar: GlassAppBar(
              title: blok.namaBlok,
              subtitle: 'Detail blok & riwayat aktivitas',
              actions: [
                IconButton(
                  tooltip: 'Edit blok',
                  onPressed: () => Navigator.of(context).push(
                    SawitkuPageRoute<void>(
                      builder: (_) => BlokFormScreen(blok: blok),
                    ),
                  ),
                  icon: const Icon(Icons.edit_rounded, size: 19),
                ),
                IconButton(
                  tooltip: 'Hapus blok',
                  onPressed: () => _hapus(context, ref, blok),
                  icon: const Icon(
                    Icons.delete_outline_rounded,
                    size: 19,
                    color: AppColors.danger,
                  ),
                ),
                const SizedBox(width: 4),
              ],
            ),
            body: ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 36),
              children: [
                FadeSlideIn(child: _HeaderBlok(blok: blok)),
                const SizedBox(height: 14),
                FadeSlideIn(
                  delay: AppMotion.staggerStep,
                  child: Row(
                    children: [
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: () => Navigator.of(context).push(
                            SawitkuPageRoute<void>(
                              builder: (_) =>
                                  PerawatanFormScreen(blokAwal: blok),
                            ),
                          ),
                          style: FilledButton.styleFrom(
                            minimumSize: const Size.fromHeight(50),
                            backgroundColor: AppColors.primary,
                          ),
                          icon: const Icon(Icons.eco_rounded, size: 18),
                          label: const Text('Catat Perawatan'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => Navigator.of(context).push(
                            SawitkuPageRoute<void>(
                              builder: (_) => PanenFormScreen(blokAwal: blok),
                            ),
                          ),
                          style: OutlinedButton.styleFrom(
                            minimumSize: const Size.fromHeight(50),
                          ),
                          icon: const Icon(Icons.agriculture_rounded, size: 18),
                          label: const Text('Catat Panen'),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22),
                SectionHeader(
                  title: 'Jadwal Rotasi',
                  subtitle: 'Perawatan berikutnya untuk blok ini',
                  action: TextButton.icon(
                    onPressed: () => Navigator.of(context).push(
                      SawitkuPageRoute<void>(
                        builder: (_) => JadwalFormScreen(blokAwal: blok),
                      ),
                    ),
                    icon: const Icon(Icons.add_rounded, size: 17),
                    label: const Text('Tambah'),
                  ),
                ),
                ref
                    .watch(jadwalUntukBlokProvider(blokId))
                    .when(
                      data: (jadwal) {
                        if (jadwal.isEmpty) {
                          return const AppCard(
                            child: Text(
                              'Belum ada jadwal. Jadwal otomatis dibuat saat '
                              'mencatat perawatan dengan opsi "Perbarui jadwal '
                              'rotasi berikutnya".',
                              style: TextStyle(
                                fontSize: 12.5,
                                height: 1.45,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          );
                        }
                        return Column(
                          children: [
                            for (final item in jadwal)
                              Padding(
                                padding: const EdgeInsets.only(bottom: 8),
                                child: JadwalTile(
                                  jadwal: item,
                                  tampilkanBlok: false,
                                ),
                              ),
                          ],
                        );
                      },
                      loading: () => const _Loading(),
                      error: (error, _) => _Error(text: '$error'),
                    ),
                const SizedBox(height: 22),
                const SectionHeader(
                  title: 'Riwayat Perawatan',
                  subtitle: 'Aktivitas yang pernah dicatat',
                ),
                ref
                    .watch(aktivitasUntukBlokProvider(blokId))
                    .when(
                      data: (aktivitas) {
                        if (aktivitas.isEmpty) {
                          return const AppCard(
                            child: Text(
                              'Belum ada aktivitas perawatan pada blok ini.',
                              style: TextStyle(
                                fontSize: 12.5,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          );
                        }
                        return Column(
                          children: [
                            for (final item in aktivitas)
                              Padding(
                                padding: const EdgeInsets.only(bottom: 8),
                                child: AktivitasTile(
                                  aktivitas: item,
                                  tampilkanBlok: false,
                                ),
                              ),
                          ],
                        );
                      },
                      loading: () => const _Loading(),
                      error: (error, _) => _Error(text: '$error'),
                    ),
                const SizedBox(height: 22),
                const SectionHeader(
                  title: 'Riwayat Panen',
                  subtitle: 'Hasil panen dari blok ini',
                ),
                ref
                    .watch(panenUntukBlokProvider(blokId))
                    .when(
                      data: (panen) {
                        if (panen.isEmpty) {
                          return const AppCard(
                            child: Text(
                              'Belum ada catatan panen pada blok ini.',
                              style: TextStyle(
                                fontSize: 12.5,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          );
                        }
                        return Column(
                          children: [
                            for (final item in panen)
                              Padding(
                                padding: const EdgeInsets.only(bottom: 8),
                                child: PanenTile(
                                  panen: item,
                                  tampilkanBlok: false,
                                ),
                              ),
                          ],
                        );
                      },
                      loading: () => const _Loading(),
                      error: (error, _) => _Error(text: '$error'),
                    ),
              ],
            ),
          ),
        );
      },
      loading: () => const EucalyptusBackdrop(
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: GlassAppBar(title: 'Blok Lahan'),
          body: Center(child: CircularProgressIndicator()),
        ),
      ),
      error: (error, _) => EucalyptusBackdrop(
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: const GlassAppBar(title: 'Blok Lahan'),
          body: EmptyState(
            icon: Icons.error_outline_rounded,
            title: 'Gagal memuat blok',
            message: '$error',
          ),
        ),
      ),
    );
  }

  Future<void> _hapus(
    BuildContext context,
    WidgetRef ref,
    BlokKebun blok,
  ) async {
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
    Navigator.of(context).pop();
  }
}

class _HeaderBlok extends StatelessWidget {
  const _HeaderBlok({required this.blok});

  final BlokKebun blok;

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
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.18),
                  ),
                ),
                child: Text(
                  'Tanam ${blok.tahunTanam}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const Spacer(),
              const Icon(
                Icons.forest_rounded,
                color: Color(0xFFBCE4D5),
                size: 21,
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            blok.namaBlok,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 23,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.4,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${formatAngka(blok.kerapatanPokok)} pokok/ha • '
            'umur ${blok.umurTanaman} tahun',
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(AppRadius.md),
              border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: _HeaderStat(
                    label: 'Luas',
                    value: '${formatAngka(blok.luasHektar)} ha',
                  ),
                ),
                Container(
                  width: 1,
                  height: 30,
                  color: Colors.white.withValues(alpha: 0.16),
                ),
                Expanded(
                  child: _HeaderStat(
                    label: 'Jumlah pokok',
                    value: formatAngka(blok.jumlahPokok),
                  ),
                ),
                Container(
                  width: 1,
                  height: 30,
                  color: Colors.white.withValues(alpha: 0.16),
                ),
                Expanded(
                  child: _HeaderStat(
                    label: 'Umur',
                    value: '${blok.umurTanaman} th',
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

class _HeaderStat extends StatelessWidget {
  const _HeaderStat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 15.5,
            fontWeight: FontWeight.w800,
            fontFeatures: [FontFeature.tabularFigures()],
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          textAlign: TextAlign.center,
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

class _Loading extends StatelessWidget {
  const _Loading();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(20),
      child: Center(child: CircularProgressIndicator()),
    );
  }
}

class _Error extends StatelessWidget {
  const _Error({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Text(
        text,
        style: const TextStyle(fontSize: 12.5, color: AppColors.danger),
      ),
    );
  }
}
