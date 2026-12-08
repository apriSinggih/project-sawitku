import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_provider.dart';
import '../../../core/models/domain_models.dart';
import '../../../core/providers/privacy_provider.dart';
import '../../../core/theme/app_motion.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/glass_widgets.dart';
import '../providers/catatan_providers.dart';
import 'catatan_form_screen.dart';
import 'tabungan_form_screen.dart';

class CatatanScreen extends ConsumerStatefulWidget {
  const CatatanScreen({super.key});

  @override
  ConsumerState<CatatanScreen> createState() => _CatatanScreenState();
}

class _CatatanScreenState extends ConsumerState<CatatanScreen> {
  final _cariController = TextEditingController();
  String _kataKunci = '';
  bool _hanyaDisematkan = false;
  int _tabIndex = 0;
  JenisTabungan? _filterJenisTabungan;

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
    final tabunganAsync = ref.watch(tabunganListProvider);
    final jumlahTabungan = tabunganAsync.value?.length ?? 0;
    final reduceMotion = AppMotion.reduceMotion(context);

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: const GlassAppBar(
        title: 'Catatan',
        subtitle: 'Catatan bebas & tabungan terpisah kebun',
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
                    key: const ValueKey('fab-catatan'),
                    icon: Icons.edit_note_rounded,
                    label: 'Tulis Catatan',
                    onPressed: () {
                      Navigator.of(context).push(
                        SawitkuPageRoute<void>(
                          builder: (_) => const CatatanFormScreen(),
                        ),
                      );
                    },
                  )
                : GlassActionButton(
                    key: const ValueKey('fab-tabungan'),
                    icon: Icons.savings_rounded,
                    label: 'Catat Tabungan',
                    onPressed: () {
                      Navigator.of(context).push(
                        SawitkuPageRoute<void>(
                          builder: (_) => const TabunganFormScreen(),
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
            child: _CatatanSegmentBar(
              selectedIndex: _tabIndex,
              jumlahTabungan: jumlahTabungan,
              onChanged: (index) {
                if (_tabIndex == index) return;
                setState(() => _tabIndex = index);
              },
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: _tabIndex == 0
                ? _CatatanBebasView(
                    catatanAsync: catatanAsync,
                    cariController: _cariController,
                    kataKunci: _kataKunci,
                    hanyaDisematkan: _hanyaDisematkan,
                    onKataKunciChanged: (v) => setState(() => _kataKunci = v),
                    onFilterDisematkanChanged: (v) =>
                        setState(() => _hanyaDisematkan = v),
                    terfilter: _terfilter,
                  )
                : _TabunganView(
                    tabunganAsync: tabunganAsync,
                    filterJenis: _filterJenisTabungan,
                    onFilterChanged: (jenis) =>
                        setState(() => _filterJenisTabungan = jenis),
                  ),
          ),
        ],
      ),
    );
  }
}

class _CatatanBebasView extends StatelessWidget {
  const _CatatanBebasView({
    required this.catatanAsync,
    required this.cariController,
    required this.kataKunci,
    required this.hanyaDisematkan,
    required this.onKataKunciChanged,
    required this.onFilterDisematkanChanged,
    required this.terfilter,
  });

  final AsyncValue<List<CatatanItem>> catatanAsync;
  final TextEditingController cariController;
  final String kataKunci;
  final bool hanyaDisematkan;
  final ValueChanged<String> onKataKunciChanged;
  final ValueChanged<bool> onFilterDisematkanChanged;
  final List<CatatanItem> Function(List<CatatanItem>) terfilter;

  @override
  Widget build(BuildContext context) {
    return catatanAsync.when(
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

        final hasil = terfilter(semua);
        final disematkan = hasil.where((item) => item.disematkan).toList();
        final lainnya = hasil.where((item) => !item.disematkan).toList();

        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 2, 16, 148),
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
                controller: cariController,
                onChanged: onKataKunciChanged,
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
                  suffixIcon: kataKunci.isEmpty
                      ? null
                      : IconButton(
                          tooltip: 'Hapus pencarian',
                          onPressed: () {
                            cariController.clear();
                            onKataKunciChanged('');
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
                  selected: !hanyaDisematkan,
                  onTap: () => onFilterDisematkanChanged(false),
                ),
                const SizedBox(width: 8),
                _FilterChipPill(
                  label:
                      'Disematkan (${semua.where((e) => e.disematkan).length})',
                  selected: hanyaDisematkan,
                  onTap: () => onFilterDisematkanChanged(true),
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
    );
  }
}

class _TabunganView extends StatelessWidget {
  const _TabunganView({
    required this.tabunganAsync,
    required this.filterJenis,
    required this.onFilterChanged,
  });

  final AsyncValue<List<TabunganItem>> tabunganAsync;
  final JenisTabungan? filterJenis;
  final ValueChanged<JenisTabungan?> onFilterChanged;

  @override
  Widget build(BuildContext context) {
    return tabunganAsync.when(
      data: (semua) {
        if (semua.isEmpty) {
          return EmptyState(
            icon: Icons.savings_rounded,
            title: 'Belum ada catatan tabungan',
            message:
                'Catat uang yang disisihkan atau diambil secara terpisah '
                'tanpa memengaruhi data penghasilan kebun.',
            action: FilledButton.icon(
              onPressed: () {
                Navigator.of(context).push(
                  SawitkuPageRoute<void>(
                    builder: (_) => const TabunganFormScreen(),
                  ),
                );
              },
              icon: const Icon(Icons.savings_rounded, size: 18),
              label: const Text('Catat Tabungan'),
            ),
          );
        }

        final ringkasan = RingkasanTabungan.hitung(semua);
        final list = filterJenis == null
            ? semua
            : semua.where((item) => item.jenis == filterJenis).toList();

        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 2, 16, 148),
          children: [
            FadeSlideIn(child: _RingkasanTabunganCard(ringkasan: ringkasan)),
            const SizedBox(height: 14),
            Row(
              children: [
                _FilterChipPill(
                  label: 'Semua (${semua.length})',
                  selected: filterJenis == null,
                  onTap: () => onFilterChanged(null),
                ),
                const SizedBox(width: 8),
                _FilterChipPill(
                  label: 'Setor',
                  selected: filterJenis == JenisTabungan.setor,
                  onTap: () => onFilterChanged(JenisTabungan.setor),
                ),
                const SizedBox(width: 8),
                _FilterChipPill(
                  label: 'Tarik',
                  selected: filterJenis == JenisTabungan.tarik,
                  onTap: () => onFilterChanged(JenisTabungan.tarik),
                ),
              ],
            ),
            const SizedBox(height: 18),
            const SectionHeader(
              title: 'Riwayat Tabungan',
              subtitle: 'Ketuk untuk edit atau hapus • hanya catatan mandiri',
            ),
            if (list.isEmpty)
              const AppCard(
                child: Text(
                  'Belum ada transaksi untuk filter ini.',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
              )
            else
              for (var i = 0; i < list.length; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: FadeSlideIn(
                    delay: i < 5
                        ? AppMotion.staggerStep * (i + 1)
                        : Duration.zero,
                    child: _TabunganCard(item: list[i]),
                  ),
                ),
          ],
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, _) => Center(
        child: EmptyState(
          icon: Icons.error_outline_rounded,
          title: 'Gagal memuat tabungan',
          message: '$error',
        ),
      ),
    );
  }
}

class _CatatanSegmentBar extends StatelessWidget {
  const _CatatanSegmentBar({
    required this.selectedIndex,
    required this.jumlahTabungan,
    required this.onChanged,
  });

  final int selectedIndex;
  final int jumlahTabungan;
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
                  child: _CatatanSegmentButton(
                    icon: Icons.sticky_note_2_rounded,
                    label: 'Catatan Bebas',
                    selected: selectedIndex == 0,
                    onTap: () => onChanged(0),
                  ),
                ),
                Expanded(
                  child: _CatatanSegmentButton(
                    icon: Icons.savings_rounded,
                    label: 'Tabungan',
                    badgeCount: jumlahTabungan,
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

class _CatatanSegmentButton extends StatelessWidget {
  const _CatatanSegmentButton({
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

class _RingkasanTabunganCard extends ConsumerWidget {
  const _RingkasanTabunganCard({required this.ringkasan});

  final RingkasanTabungan ringkasan;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sembunyi = ref.watch(sembunyikanNominalProvider);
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
                'SALDO CATATAN TABUNGAN',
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
                child: const Text(
                  'Catatan mandiri',
                  style: TextStyle(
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
              value: ringkasan.saldo,
              formatter: (v) => formatRupiahPrivasi(v, tersembunyi: sembunyi),
              style: TextStyle(
                color: ringkasan.saldo >= 0
                    ? Colors.white
                    : const Color(0xFFFFCDD2),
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
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Total Setor',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 10.5,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        formatRupiahPrivasi(
                          ringkasan.totalSetor,
                          tersembunyi: sembunyi,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Color(0xFFBCE4D5),
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          fontFeatures: [FontFeature.tabularFigures()],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Total Tarik',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 10.5,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        formatRupiahPrivasi(
                          ringkasan.totalTarik,
                          tersembunyi: sembunyi,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Color(0xFFF0BE7C),
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          fontFeatures: [FontFeature.tabularFigures()],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Hanya catatan pribadi • tidak memengaruhi penghasilan',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _TabunganCard extends ConsumerWidget {
  const _TabunganCard({required this.item});

  final TabunganItem item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sembunyi = ref.watch(sembunyikanNominalProvider);
    final isSetor = item.jenis.isSetor;
    final warna = isSetor ? AppColors.primary : AppColors.accent;
    final latar = isSetor ? AppColors.primaryLight : AppColors.accentLight;

    return AppCard(
      padding: const EdgeInsets.all(14),
      onTap: () {
        Navigator.of(context).push(
          SawitkuPageRoute<void>(
            builder: (_) => TabunganFormScreen(item: item),
          ),
        );
      },
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: latar,
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: Icon(
              isSetor ? Icons.south_west_rounded : Icons.north_east_rounded,
              color: warna,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.labelTampil,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  [
                    formatTanggal(item.tanggal),
                    if (item.catatan != null && item.catatan!.trim().isNotEmpty)
                      item.catatan!.trim(),
                  ].join(' • '),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11.5,
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                sembunyi
                    ? '${isSetor ? '+' : '-'}$kNominalTersembunyi'
                    : '${isSetor ? '+' : '-'}${formatRupiah(item.nominal)}',
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w800,
                  color: warna,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
              IconButton(
                tooltip: 'Hapus tabungan',
                visualDensity: VisualDensity.compact,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
                onPressed: () async {
                  final yakin = await showConfirmDialog(
                    context,
                    title: 'Hapus catatan tabungan?',
                    message:
                        'Catatan "${item.labelTampil}" (${formatRupiah(item.nominal)}) '
                        'akan dihapus permanen.',
                  );
                  if (!yakin) return;
                  await ref
                      .read(appDatabaseProvider)
                      .catatanDao
                      .deleteTabungan(item.id);
                  if (!context.mounted) return;
                  showAppSnackBar(context, 'Catatan tabungan dihapus');
                },
                icon: const Icon(
                  Icons.delete_outline_rounded,
                  size: 17,
                  color: AppColors.danger,
                ),
              ),
            ],
          ),
        ],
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
