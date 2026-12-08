import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_provider.dart';
import '../../../core/models/domain_models.dart';
import '../../../core/theme/app_motion.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/glass_widgets.dart';
import '../providers/catatan_providers.dart';
import 'catatan_form_screen.dart';

class CatatanScreen extends ConsumerStatefulWidget {
  const CatatanScreen({super.key});

  @override
  ConsumerState<CatatanScreen> createState() => _CatatanScreenState();
}

class _CatatanScreenState extends ConsumerState<CatatanScreen> {
  final _cariController = TextEditingController();
  String _kataKunci = '';
  bool _hanyaDisematkan = false;

  @override
  void dispose() {
    _cariController.dispose();
    super.dispose();
  }

  List<CatatanItem> _terfilter(List<CatatanItem> semua) {
    final q = _kataKunci.trim().toLowerCase();
    return semua.where((item) {
      if (_hanyaDisematkan && !item.disematkan) return false;
      if (q.isEmpty) return true;
      return item.judul.toLowerCase().contains(q) ||
          item.isi.toLowerCase().contains(q) ||
          (item.blok?.namaBlok.toLowerCase().contains(q) ?? false);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final catatanAsync = ref.watch(catatanListProvider);

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: const GlassAppBar(
        title: 'Catatan',
        subtitle: 'Catat cepat kejadian lapangan atau pengingat',
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 82),
        child: SafeArea(
          top: false,
          child: GlassActionButton(
            icon: Icons.edit_note_rounded,
            label: 'Tulis Catatan',
            onPressed: () {
              Navigator.of(context).push(
                SawitkuPageRoute<void>(
                  builder: (_) => const CatatanFormScreen(),
                ),
              );
            },
          ),
        ),
      ),
      body: catatanAsync.when(
        data: (semua) {
          if (semua.isEmpty) {
            return EmptyState(
              icon: Icons.sticky_note_2_rounded,
              title: 'Belum ada catatan',
              message:
                  'Catat temuan lapangan, stok pupuk, nomor kontak, atau '
                  'hal mendadak kapan saja.',
              action: FilledButton.icon(
                onPressed: () {
                  Navigator.of(context).push(
                    SawitkuPageRoute<void>(
                      builder: (_) => const CatatanFormScreen(),
                    ),
                  );
                },
                icon: const Icon(Icons.edit_note_rounded, size: 18),
                label: const Text('Tulis Catatan'),
              ),
            );
          }

          final hasil = _terfilter(semua);
          final disematkan = hasil.where((item) => item.disematkan).toList();
          final lainnya = hasil.where((item) => !item.disematkan).toList();

          return ListView(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 128),
            children: [
              GlassSurface(
                tone: GlassTone.strong,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                borderRadius: AppRadius.md,
                showShadow: false,
                child: TextField(
                  controller: _cariController,
                  onChanged: (value) => setState(() => _kataKunci = value),
                  decoration: InputDecoration(
                    hintText: 'Cari catatan...',
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    filled: false,
                    prefixIcon: const Icon(
                      Icons.search_rounded,
                      size: 19,
                      color: AppColors.textSecondary,
                    ),
                    suffixIcon: _kataKunci.isEmpty
                        ? null
                        : IconButton(
                            tooltip: 'Hapus pencarian',
                            onPressed: () {
                              _cariController.clear();
                              setState(() => _kataKunci = '');
                            },
                            icon: const Icon(Icons.close_rounded, size: 18),
                          ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  _FilterChipPill(
                    label: 'Semua (${semua.length})',
                    selected: !_hanyaDisematkan,
                    onTap: () => setState(() => _hanyaDisematkan = false),
                  ),
                  const SizedBox(width: 8),
                  _FilterChipPill(
                    label:
                        'Disematkan (${semua.where((e) => e.disematkan).length})',
                    selected: _hanyaDisematkan,
                    onTap: () => setState(() => _hanyaDisematkan = true),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              if (hasil.isEmpty)
                const AppCard(
                  child: Text(
                    'Tidak ada catatan yang cocok dengan pencarian.',
                    style: TextStyle(
                      fontSize: 13,
                      color: AppColors.textSecondary,
                    ),
                  ),
                )
              else ...[
                if (disematkan.isNotEmpty) ...[
                  const SectionHeader(
                    title: 'Disematkan',
                    subtitle: 'Catatan penting di bagian atas',
                  ),
                  for (var i = 0; i < disematkan.length; i++)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: FadeSlideIn(
                        delay: i < 5
                            ? AppMotion.staggerStep * (i + 1)
                            : Duration.zero,
                        child: _CatatanCard(
                          catatan: disematkan[i],
                          pinnedHighlight: true,
                        ),
                      ),
                    ),
                  if (lainnya.isNotEmpty) const SizedBox(height: 12),
                ],
                if (lainnya.isNotEmpty) ...[
                  const SectionHeader(
                    title: 'Semua Catatan',
                    subtitle: 'Ketuk untuk membaca atau mengedit',
                  ),
                  for (var i = 0; i < lainnya.length; i++)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: FadeSlideIn(
                        delay: i < 5
                            ? AppMotion.staggerStep * (i + 1)
                            : Duration.zero,
                        child: _CatatanCard(catatan: lainnya[i]),
                      ),
                    ),
                ],
              ],
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(
          child: EmptyState(
            icon: Icons.error_outline_rounded,
            title: 'Gagal memuat catatan',
            message: '$error',
          ),
        ),
      ),
    );
  }
}

class _CatatanCard extends ConsumerWidget {
  const _CatatanCard({required this.catatan, this.pinnedHighlight = false});

  final CatatanItem catatan;
  final bool pinnedHighlight;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bodyPreview = catatan.punyaJudul
        ? catatan.isi.trim()
        : (catatan.isi.trim().contains('\n')
              ? catatan.isi.trim().split('\n').skip(1).join('\n').trim()
              : '');

    final cardContent = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Text(
                catatan.judulTampil,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(width: 6),
            IconButton(
              tooltip: catatan.disematkan ? 'Lepas sematan' : 'Sematkan',
              visualDensity: VisualDensity.compact,
              onPressed: () {
                ref
                    .read(appDatabaseProvider)
                    .catatanDao
                    .toggleSematkan(catatan.id, !catatan.disematkan);
              },
              icon: Icon(
                catatan.disematkan
                    ? Icons.push_pin_rounded
                    : Icons.push_pin_outlined,
                size: 18,
                color: catatan.disematkan
                    ? AppColors.accent
                    : AppColors.textTertiary,
              ),
            ),
            IconButton(
              tooltip: 'Hapus catatan',
              visualDensity: VisualDensity.compact,
              onPressed: () async {
                final yakin = await showConfirmDialog(
                  context,
                  title: 'Hapus catatan?',
                  message:
                      'Catatan "${catatan.judulTampil}" akan dihapus permanen.',
                );
                if (!yakin) return;
                await ref
                    .read(appDatabaseProvider)
                    .catatanDao
                    .deleteCatatan(catatan.id);
                if (!context.mounted) return;
                showAppSnackBar(context, 'Catatan dihapus');
              },
              icon: const Icon(
                Icons.delete_outline_rounded,
                size: 18,
                color: AppColors.danger,
              ),
            ),
          ],
        ),
        if (bodyPreview.isNotEmpty) ...[
          const SizedBox(height: 4),
          Text(
            bodyPreview,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 12.5,
              height: 1.45,
              color: AppColors.textSecondary,
            ),
          ),
        ],
        const SizedBox(height: 10),
        Row(
          children: [
            if (catatan.blok != null) ...[
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.primaryLight,
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.forest_rounded,
                      size: 11,
                      color: AppColors.primary,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      catatan.blok!.namaBlok,
                      style: const TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
            ],
            const Spacer(),
            Text(
              formatTanggalPendek(catatan.updatedAt),
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: AppColors.textTertiary,
              ),
            ),
          ],
        ),
      ],
    );

    void bukaEditor() {
      Navigator.of(context).push(
        SawitkuPageRoute<void>(
          builder: (_) => CatatanFormScreen(catatan: catatan),
        ),
      );
    }

    if (pinnedHighlight) {
      return GlassSurface(
        tone: GlassTone.warm,
        padding: const EdgeInsets.all(14),
        onTap: bukaEditor,
        child: cardContent,
      );
    }

    return AppCard(
      padding: const EdgeInsets.all(14),
      onTap: bukaEditor,
      child: cardContent,
    );
  }
}

class _FilterChipPill extends StatelessWidget {
  const _FilterChipPill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final reduceMotion = AppMotion.reduceMotion(context);
    return PressableScale(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: reduceMotion ? Duration.zero : AppMotion.fast,
          curve: AppMotion.easeOut,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
            color: selected ? AppColors.primaryDark : AppColors.glassSurface,
            borderRadius: BorderRadius.circular(AppRadius.pill),
            border: Border.all(
              color: selected ? AppColors.primaryDark : AppColors.border,
            ),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: selected ? Colors.white : AppColors.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}
