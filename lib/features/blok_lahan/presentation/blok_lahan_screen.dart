import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_provider.dart';
import '../../../core/models/domain_models.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_widgets.dart';
import '../providers/blok_providers.dart';
import 'blok_detail_screen.dart';
import 'blok_form_screen.dart';

class BlokLahanScreen extends ConsumerWidget {
  const BlokLahanScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final blokAsync = ref.watch(daftarBlokProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Blok Lahan'),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.map_outlined, color: AppColors.primary),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'blok-lahan-fab',
        onPressed: () => _bukaForm(context),
        icon: const Icon(Icons.add),
        label: const Text('Tambah Blok'),
      ),
      body: blokAsync.when(
        data: (blok) {
          if (blok.isEmpty) {
            return EmptyState(
              icon: Icons.map_outlined,
              title: 'Belum ada blok lahan',
              message:
                  'Tambahkan blok kebun pertama untuk mulai mencatat '
                  'perawatan dan panen.',
              action: FilledButton.icon(
                onPressed: () => _bukaForm(context),
                icon: const Icon(Icons.add),
                label: const Text('Tambah Blok Pertama'),
              ),
            );
          }

          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
            children: [
              _RingkasanBlok(blok: blok),
              const SizedBox(height: 20),
              SectionHeader(
                title: 'Daftar Blok',
                subtitle: '${blok.length} blok terdaftar',
              ),
              for (final item in blok)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: _BlokCard(blok: item),
                ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(
          child: EmptyState(
            icon: Icons.error_outline,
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
    ).push(MaterialPageRoute<void>(builder: (_) => BlokFormScreen(blok: blok)));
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

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primary, AppColors.primaryDark],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Total kebun terdaftar',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${formatAngka(luas)} ha',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _StatPutih(
                  label: 'Blok',
                  value: '${blok.length}',
                  icon: Icons.map_outlined,
                ),
              ),
              Container(width: 1, height: 32, color: Colors.white24),
              Expanded(
                child: _StatPutih(
                  label: 'Jumlah pokok',
                  value: formatAngka(pokok),
                  icon: Icons.park_outlined,
                ),
              ),
            ],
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
        Icon(icon, color: Colors.white70, size: 20),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w800,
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
        MaterialPageRoute<void>(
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
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.landscape_outlined,
                  color: AppColors.primary,
                  size: 23,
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
              PopupMenuButton<String>(
                icon: const Icon(
                  Icons.more_vert,
                  color: AppColors.textSecondary,
                ),
                onSelected: (value) {
                  if (value == 'edit') {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => BlokFormScreen(blok: blok),
                      ),
                    );
                  } else if (value == 'hapus') {
                    _hapus(context, ref);
                  }
                },
                itemBuilder: (context) => const [
                  PopupMenuItem(
                    value: 'edit',
                    child: Row(
                      children: [
                        Icon(Icons.edit_outlined, size: 19),
                        SizedBox(width: 10),
                        Text('Edit blok'),
                      ],
                    ),
                  ),
                  PopupMenuItem(
                    value: 'hapus',
                    child: Row(
                      children: [
                        Icon(
                          Icons.delete_outline,
                          size: 19,
                          color: AppColors.danger,
                        ),
                        SizedBox(width: 10),
                        Text(
                          'Hapus blok',
                          style: TextStyle(color: AppColors.danger),
                        ),
                      ],
                    ),
                  ),
                ],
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
                  icon: Icons.calendar_today_outlined,
                  label: 'Tahun tanam',
                  value: '${blok.tahunTanam}',
                  color: AppColors.accent,
                ),
              ),
              Expanded(
                child: MetricPill(
                  icon: Icons.park_outlined,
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
