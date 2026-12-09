import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/extensions/sawitku_extensions.dart';
import '../../../core/models/domain_models.dart';
import '../../../core/providers/privacy_provider.dart';
import '../../../core/theme/app_motion.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../../core/widgets/glass_dropdown.dart';
import '../../../core/widgets/glass_widgets.dart';
import '../../backup/presentation/local_backup_screen.dart';
import '../../blok_lahan/presentation/blok_form_screen.dart';
import '../../blok_lahan/providers/blok_providers.dart';
import '../../catatan/presentation/catatan_form_screen.dart';
import '../../panen/presentation/panen_form_screen.dart';
import '../../panen/widgets/panen_tile.dart';
import '../../perawatan/presentation/perawatan_form_screen.dart';
import '../../perawatan/widgets/aktivitas_tile.dart';
import '../../perawatan/widgets/jadwal_tile.dart';
import '../models/dashboard_data.dart';
import '../providers/dashboard_providers.dart';
import '../widgets/tren_chart.dart';

class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  final _scrollController = ScrollController();
  bool _tergulir = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    final tergulir = _scrollController.hasClients && _scrollController.offset > 8;
    if (tergulir != _tergulir) {
      setState(() => _tergulir = tergulir);
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filter = ref.watch(dashboardFilterProvider);
    final dataAsync = ref.watch(dashboardDataProvider);
    final sembunyi = ref.watch(sembunyikanNominalProvider);
    final blok = ref.watch(daftarBlokProvider).value ?? const <BlokKebun>[];
    BlokKebun? blokTerpilih;
    for (final item in blok) {
      if (item.id == filter.blokId) {
        blokTerpilih = item;
        break;
      }
    }
    final topInset = MediaQuery.paddingOf(context).top;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          ListView(
            controller: _scrollController,
            padding: EdgeInsets.fromLTRB(0, topInset + 70, 0, 116),
            children: [
              _HeaderDashboard(
                filter: filter,
                blok: blok,
                blokTerpilih: blokTerpilih,
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                child: dataAsync.when(
                  data: (data) => _IsiDashboard(
                    data: data,
                    blok: blok,
                    blokTerpilih: blokTerpilih,
                    sembunyikanNominal: sembunyi,
                  ),
                  loading: () => const Padding(
                    padding: EdgeInsets.symmetric(vertical: 64),
                    child: Center(child: CircularProgressIndicator()),
                  ),
                  error: (error, _) => EmptyState(
                    icon: Icons.error_outline_rounded,
                    title: 'Gagal memuat dashboard',
                    message: '$error',
                  ),
                ),
              ),
            ],
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              bottom: false,
              child: _FloatingDashboardBar(
                tergulir: _tergulir,
                blokTerpilih: blokTerpilih,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FloatingDashboardBar extends ConsumerWidget {
  const _FloatingDashboardBar({
    required this.tergulir,
    this.blokTerpilih,
  });

  final bool tergulir;
  final BlokKebun? blokTerpilih;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final now = DateTime.now();
    final reduceMotion = AppMotion.reduceMotion(context);
    final duration = reduceMotion ? Duration.zero : AppMotion.fast;
    final appConfig = ref.watch(sawitkuAppConfigProvider);
    final extraActions = ref.watch(dashboardHeaderActionsProvider);

    final row = Row(
      children: [
        GlassSurface(
          tone: GlassTone.dark,
          blur: true,
          borderRadius: AppRadius.md,
          padding: const EdgeInsets.all(9),
          showShadow: false,
          child: const Icon(
            Icons.park_rounded,
            color: Colors.white,
            size: 19,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                appConfig.appTitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.4,
                ),
              ),
              Text(
                appConfig.subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        for (final builder in extraActions) ...[
          builder(context),
          const SizedBox(width: 8),
        ],
        const NominalPrivacyButton(asGlassPill: true),
        const SizedBox(width: 8),
        Tooltip(
          message: 'Catatan cepat',
          child: Semantics(
            button: true,
            label: 'Catatan cepat',
            child: GlassSurface(
              tone: GlassTone.strong,
              blur: true,
              borderRadius: AppRadius.pill,
              padding: const EdgeInsets.all(7),
              showShadow: false,
              onTap: () {
                Navigator.of(context).push(
                  SawitkuPageRoute<void>(
                    builder: (_) => CatatanFormScreen(blokAwal: blokTerpilih),
                  ),
                );
              },
              child: const Icon(
                Icons.edit_note_rounded,
                color: AppColors.primary,
                size: 17,
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        GlassSurface(
          tone: GlassTone.strong,
          blur: true,
          borderRadius: AppRadius.pill,
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
          showShadow: false,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.calendar_today_rounded,
                color: AppColors.primary,
                size: 13.5,
              ),
              const SizedBox(width: 6),
              Text(
                formatTanggalPendek(now),
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ],
    );

    final barContent = AnimatedContainer(
      duration: duration,
      curve: AppMotion.easeOut,
      padding: tergulir
          ? const EdgeInsets.symmetric(horizontal: 12, vertical: 8)
          : EdgeInsets.zero,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.xl),
        gradient: tergulir
            ? const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xD9FFFFFF), Color(0xBDFFFFFF)],
              )
            : null,
        border: tergulir
            ? Border.all(color: AppColors.glassBorder, width: 1.2)
            : null,
        boxShadow: tergulir
            ? [
                BoxShadow(
                  color: AppColors.primaryDark.withValues(alpha: 0.1),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ]
            : null,
      ),
      child: row,
    );

    return AnimatedPadding(
      duration: duration,
      curve: AppMotion.easeOut,
      padding: tergulir
          ? const EdgeInsets.fromLTRB(12, 8, 12, 0)
          : const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: tergulir
          ? ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.xl),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                child: barContent,
              ),
            )
          : barContent,
    );
  }
}

class _HeaderDashboard extends ConsumerWidget {
  const _HeaderDashboard({
    required this.filter,
    required this.blok,
    required this.blokTerpilih,
  });

  final DashboardFilterState filter;
  final List<BlokKebun> blok;
  final BlokKebun? blokTerpilih;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final now = DateTime.now();
    final jam = now.hour;
    final sapaan = jam < 11
        ? 'Selamat pagi'
        : jam < 15
        ? 'Selamat siang'
        : jam < 18
        ? 'Selamat sore'
        : 'Selamat malam';

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Text(
                  sapaan,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 25,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                    height: 1.15,
                  ),
                ),
              ),
              Tooltip(
                message: 'Cadangan & pulihkan data lokal',
                child: GlassSurface(
                  tone: GlassTone.strong,
                  blur: true,
                  borderRadius: AppRadius.pill,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 11,
                    vertical: 7,
                  ),
                  showShadow: false,
                  onTap: () {
                    Navigator.of(context).push(
                      SawitkuPageRoute<void>(
                        builder: (_) => const LocalBackupScreen(),
                      ),
                    );
                  },
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.save_alt_rounded,
                        color: AppColors.primary,
                        size: 15,
                      ),
                      SizedBox(width: 5),
                      Text(
                        'Cadangan',
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
            const SizedBox(height: 4),
            Text(
              blokTerpilih == null
                  ? 'Ringkasan performa seluruh blok • ${filter.periode.label}'
                  : 'Fokus ${blokTerpilih!.namaBlok} • ${filter.periode.label}',
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 12.5,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 14),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  for (final periode in PeriodeFilter.values)
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: _PeriodeChip(
                        label: periode.label,
                        selected: filter.periode == periode,
                        onTap: () => ref
                            .read(dashboardFilterProvider.notifier)
                            .setPeriode(periode),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            _FilterBlokButton(
              blok: blok,
              selectedId: filter.blokId,
              onChanged: (id) =>
                  ref.read(dashboardFilterProvider.notifier).setBlok(id),
            ),
          ],
      ),
    );
  }
}

class _PeriodeChip extends StatelessWidget {
  const _PeriodeChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return PressableScale(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: AppMotion.fast,
          curve: AppMotion.easeOut,
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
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
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              color: selected ? Colors.white : AppColors.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}

class _FilterBlokButton extends StatefulWidget {
  const _FilterBlokButton({
    required this.blok,
    required this.selectedId,
    required this.onChanged,
  });

  final List<BlokKebun> blok;
  final int? selectedId;
  final ValueChanged<int?> onChanged;

  @override
  State<_FilterBlokButton> createState() => _FilterBlokButtonState();
}

class _FilterBlokButtonState extends State<_FilterBlokButton> {
  bool _isOpen = false;

  Future<void> _openPicker() async {
    if (_isOpen) return;
    setState(() => _isOpen = true);
    final result = await showGlassPickerSheet<int?>(
      context,
      title: 'Filter Blok Kebun',
      subtitle: 'Pilih cakupan data dashboard',
      selectedValue: widget.selectedId,
      options: [
        GlassSelectOption<int?>(
          value: null,
          label: 'Semua Blok',
          subtitle: '${widget.blok.length} blok terdaftar',
          icon: Icons.map_rounded,
        ),
        for (final item in widget.blok)
          GlassSelectOption<int?>(
            value: item.id,
            label: item.namaBlok,
            subtitle:
                '${formatAngka(item.luasHektar)} ha • '
                '${formatAngka(item.jumlahPokok)} pokok',
            icon: Icons.forest_rounded,
          ),
      ],
    );
    if (!mounted) return;
    setState(() => _isOpen = false);
    if (result.selected) {
      widget.onChanged(result.value);
    }
  }

  @override
  Widget build(BuildContext context) {
    BlokKebun? terpilih;
    for (final item in widget.blok) {
      if (item.id == widget.selectedId) {
        terpilih = item;
        break;
      }
    }
    final reduceMotion = AppMotion.reduceMotion(context);

    return GlassSurface(
      tone: GlassTone.strong,
      blur: true,
      borderRadius: AppRadius.md,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
      showShadow: false,
      onTap: _openPicker,
      child: Row(
        children: [
          const Icon(Icons.place_rounded, color: AppColors.primary, size: 16),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              terpilih?.namaBlok ?? 'Semua Blok',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          AnimatedRotation(
            turns: _isOpen ? 0.5 : 0.0,
            duration: reduceMotion ? Duration.zero : AppMotion.fast,
            curve: AppMotion.easeOut,
            child: const Icon(
              Icons.keyboard_arrow_down_rounded,
              color: AppColors.textSecondary,
              size: 17,
            ),
          ),
        ],
      ),
    );
  }
}

class _IsiDashboard extends StatelessWidget {
  const _IsiDashboard({
    required this.data,
    required this.blok,
    this.blokTerpilih,
    required this.sembunyikanNominal,
  });

  final DashboardData data;
  final List<BlokKebun> blok;
  final BlokKebun? blokTerpilih;
  final bool sembunyikanNominal;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (blok.isEmpty) ...[
          const FadeSlideIn(child: _OnboardingCard()),
          const SizedBox(height: 14),
        ],
        FadeSlideIn(
          delay: AppMotion.staggerStep,
          child: _RingkasanKinerja(
            kpi: data.kpi,
            sembunyikanNominal: sembunyikanNominal,
          ),
        ),
        const SizedBox(height: 14),
        FadeSlideIn(
          delay: AppMotion.staggerStep * 2,
          child: Row(
            children: [
              Expanded(
                child: _QuickAction(
                  icon: Icons.eco_rounded,
                  label: 'Catat Perawatan',
                  color: AppColors.primary,
                  onTap: () => Navigator.of(context).push(
                    SawitkuPageRoute<void>(
                      builder: (_) =>
                          PerawatanFormScreen(blokAwal: blokTerpilih),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _QuickAction(
                  icon: Icons.agriculture_rounded,
                  label: 'Catat Panen',
                  color: AppColors.accent,
                  onTap: () => Navigator.of(context).push(
                    SawitkuPageRoute<void>(
                      builder: (_) => PanenFormScreen(blokAwal: blokTerpilih),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        FadeSlideIn(
          delay: AppMotion.staggerStep * 3,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SectionHeader(
                title: 'Pengingat Jadwal',
                subtitle: 'Perawatan yang jatuh tempo 7 hari ke depan',
                action: data.alerts.isEmpty
                    ? null
                    : StatusBadge(
                        label: '${data.alerts.length} perlu aksi',
                        color: AppColors.danger,
                      ),
              ),
              if (data.alerts.isEmpty)
                GlassSurface(
                  tone: GlassTone.tinted,
                  blur: true,
                  child: Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: AppColors.glassSurfaceStrong,
                          borderRadius: BorderRadius.circular(AppRadius.md),
                        ),
                        child: const Icon(
                          Icons.check_circle_outline_rounded,
                          color: AppColors.primary,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Semua jadwal terkendali',
                              style: TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            SizedBox(height: 2),
                            Text(
                              'Tidak ada perawatan yang mendekati jatuh tempo.',
                              style: TextStyle(
                                fontSize: 11.5,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                )
              else ...[
                for (final jadwal in data.alerts.take(3))
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: JadwalTile(jadwal: jadwal),
                  ),
                if (data.alerts.length > 3)
                  Padding(
                    padding: const EdgeInsets.only(top: 2, left: 4),
                    child: Text(
                      '+${data.alerts.length - 3} jadwal lainnya',
                      style: const TextStyle(
                        fontSize: 11.5,
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 24),
        FadeSlideIn(
          delay: AppMotion.staggerStep * 4,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeader(
                title: 'Tren 6 Bulan',
                subtitle: 'Perbandingan pengeluaran dan pemasukan panen',
              ),
              GlassSurface(
                tone: GlassTone.strong,
                blur: true,
                child: Column(
                  children: [
                    Row(
                      children: [
                        const _LegendaChart(
                          color: AppColors.primary,
                          label: 'Pengeluaran',
                        ),
                        const SizedBox(width: 16),
                        const _LegendaChart(
                          color: AppColors.accent,
                          label: 'Pemasukan',
                        ),
                        const Spacer(),
                        Text(
                          formatRupiahCompactPrivasi(
                            data.nilaiChartTertinggi,
                            tersembunyi: sembunyikanNominal,
                          ),
                          style: const TextStyle(
                            fontSize: 10.5,
                            color: AppColors.textSecondary,
                            fontWeight: FontWeight.w700,
                            fontFeatures: [FontFeature.tabularFigures()],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    TrenChart(
                      points: data.chart,
                      sembunyikanNominal: sembunyikanNominal,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        const SectionHeader(
          title: 'Aktivitas Terbaru',
          subtitle: 'Catatan perawatan terakhir',
        ),
        if (data.aktivitasTerbaru.isEmpty)
          const AppCard(
            child: Text(
              'Belum ada aktivitas pada periode dan blok yang dipilih.',
              style: TextStyle(fontSize: 12.5, color: AppColors.textSecondary),
            ),
          )
        else
          for (final aktivitas in data.aktivitasTerbaru)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: AktivitasTile(aktivitas: aktivitas),
            ),
        if (data.panenTerbaru.isNotEmpty) ...[
          const SizedBox(height: 24),
          const SectionHeader(
            title: 'Panen Terbaru',
            subtitle: 'Hasil timbangan terakhir',
          ),
          for (final panen in data.panenTerbaru)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: PanenTile(panen: panen),
            ),
        ],
      ],
    );
  }
}

class _RingkasanKinerja extends StatelessWidget {
  const _RingkasanKinerja({
    required this.kpi,
    required this.sembunyikanNominal,
  });

  final DashboardKpi kpi;
  final bool sembunyikanNominal;

  @override
  Widget build(BuildContext context) {
    final surplus = kpi.estimasiProfit >= 0;
    final totalKeluar = kpi.totalPengeluaran;
    final totalArus = kpi.totalPendapatan + totalKeluar;
    final rasioMasuk = totalArus > 0
        ? (kpi.totalPendapatan / totalArus).clamp(0.0, 1.0)
        : 0.5;

    return Column(
      children: [
        GlassSurface(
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
                    'ESTIMASI PROFIT BERSIH',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.9,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: surplus
                          ? Colors.white.withValues(alpha: 0.14)
                          : const Color(0x40FFCDD2),
                      borderRadius: BorderRadius.circular(AppRadius.pill),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.18),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          surplus
                              ? Icons.trending_up_rounded
                              : Icons.trending_down_rounded,
                          size: 12,
                          color: surplus
                              ? const Color(0xFFAEE2CE)
                              : const Color(0xFFFFCDD2),
                        ),
                        const SizedBox(width: 5),
                        Text(
                          surplus ? 'Surplus' : 'Defisit',
                          style: TextStyle(
                            color: surplus
                                ? const Color(0xFFD5F2E6)
                                : const Color(0xFFFFCDD2),
                            fontSize: 10.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: AnimatedMetricText(
                  value: kpi.estimasiProfit,
                  formatter: (v) => formatRupiahPrivasi(
                    v,
                    tersembunyi: sembunyikanNominal,
                  ),
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.7,
                    color: surplus ? Colors.white : const Color(0xFFFFCDD2),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(AppRadius.pill),
                child: Container(
                  height: 5,
                  color: Colors.white.withValues(alpha: 0.16),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: AnimatedFractionallySizedBox(
                      duration: AppMotion.reduceMotion(context)
                          ? Duration.zero
                          : AppMotion.slow,
                      curve: AppMotion.easeOut,
                      widthFactor: rasioMasuk,
                      heightFactor: 1,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: const Color(0xFF9CD8C3),
                          borderRadius: BorderRadius.circular(AppRadius.pill),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Divider(color: Colors.white.withValues(alpha: 0.14), height: 1),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: _HeroLedgerItem(
                      label: 'Pendapatan Panen',
                      value: kpi.totalPendapatan,
                      subtext: '${kpi.jumlahPanen} catatan panen',
                      accent: const Color(0xFFF0BE7C),
                      sembunyikanNominal: sembunyikanNominal,
                    ),
                  ),
                  Container(
                    width: 1,
                    height: 36,
                    color: Colors.white.withValues(alpha: 0.14),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: _HeroLedgerItem(
                      label: 'Biaya Perawatan',
                      value: kpi.totalBiayaPerawatan,
                      subtext: '${kpi.jumlahAktivitas} aktivitas',
                      accent: const Color(0xFFBCE4D5),
                      sembunyikanNominal: false,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              flex: 6,
              child: _SupportingMetricCard(
                icon: Icons.scale_rounded,
                label: 'Total Tonase TBS',
                value: kpi.totalTonase,
                formatter: (v) => '${formatAngka(v)} ton',
                footer: 'Berat TBS tercatat',
                color: AppColors.info,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              flex: 5,
              child: _SupportingMetricCard(
                icon: Icons.receipt_long_rounded,
                label: 'Biaya Panen',
                value: kpi.totalBiayaPanen + kpi.totalBiayaTransport,
                formatter: formatRupiahCompact,
                footer: kpi.totalBiayaTransport > 0
                    ? 'Termasuk transport ${formatRupiahCompact(kpi.totalBiayaTransport)}'
                    : 'Upah & langsir',
                color: AppColors.accent,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _HeroLedgerItem extends StatelessWidget {
  const _HeroLedgerItem({
    required this.label,
    required this.value,
    required this.subtext,
    required this.accent,
    required this.sembunyikanNominal,
  });

  final String label;
  final double value;
  final String subtext;
  final Color accent;
  final bool sembunyikanNominal;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 10.5,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 3),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: AnimatedMetricText(
            value: value,
            formatter: (v) => formatRupiahPrivasi(
              v,
              tersembunyi: sembunyikanNominal,
            ),
            style: TextStyle(
              color: accent,
              fontSize: 15.5,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.2,
            ),
          ),
        ),
        const SizedBox(height: 2),
        Text(
          subtext,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: Colors.white60,
            fontSize: 10,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class _SupportingMetricCard extends StatelessWidget {
  const _SupportingMetricCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.formatter,
    required this.footer,
    required this.color,
  });

  final IconData icon;
  final String label;
  final double value;
  final String Function(double) formatter;
  final String footer;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return GlassSurface(
      tone: GlassTone.strong,
      blur: true,
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                ),
                child: Icon(icon, size: 15, color: color),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: AnimatedMetricText(
              value: value,
              formatter: formatter,
              style: const TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.35,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            footer,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 10.5,
              color: AppColors.textTertiary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _LegendaChart extends StatelessWidget {
  const _LegendaChart({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 9,
          height: 9,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(
            fontSize: 11,
            color: AppColors.textSecondary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _QuickAction extends StatelessWidget {
  const _QuickAction({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GlassSurface(
      tone: GlassTone.strong,
      borderRadius: AppRadius.md,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(AppRadius.sm),
            ),
            child: Icon(icon, color: color, size: 17),
          ),
          const SizedBox(width: 9),
          Expanded(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          Icon(
            Icons.north_east_rounded,
            size: 15,
            color: color.withValues(alpha: 0.85),
          ),
        ],
      ),
    );
  }
}

class _OnboardingCard extends StatelessWidget {
  const _OnboardingCard();

  @override
  Widget build(BuildContext context) {
    return GlassSurface(
      tone: GlassTone.warm,
      blur: true,
      borderRadius: AppRadius.lg,
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.accent.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: const Icon(
              Icons.forest_rounded,
              color: AppColors.accent,
              size: 21,
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Mulai dari blok kebun Anda',
                  style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w800),
                ),
                SizedBox(height: 2),
                Text(
                  'Tambahkan blok lahan agar perawatan dan panen bisa dicatat.',
                  style: TextStyle(
                    fontSize: 11.5,
                    height: 1.35,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          IconButton.filled(
            onPressed: () => Navigator.of(
              context,
            ).push(SawitkuPageRoute<void>(builder: (_) => const BlokFormScreen())),
            style: IconButton.styleFrom(
              backgroundColor: AppColors.accent,
              foregroundColor: Colors.white,
            ),
            icon: const Icon(Icons.add_rounded, size: 19),
          ),
        ],
      ),
    );
  }
}
