import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/models/domain_models.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../blok_lahan/presentation/blok_detail_screen.dart';
import '../../blok_lahan/presentation/blok_form_screen.dart';
import '../../blok_lahan/providers/blok_providers.dart';
import '../../panen/presentation/panen_form_screen.dart';
import '../../panen/widgets/panen_tile.dart';
import '../../perawatan/presentation/perawatan_form_screen.dart';
import '../../perawatan/widgets/aktivitas_tile.dart';
import '../../perawatan/widgets/jadwal_tile.dart';
import '../models/dashboard_data.dart';
import '../providers/dashboard_providers.dart';
import '../widgets/tren_chart.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filter = ref.watch(dashboardFilterProvider);
    final dataAsync = ref.watch(dashboardDataProvider);
    final blok = ref.watch(daftarBlokProvider).value ?? const <BlokKebun>[];
    BlokKebun? blokTerpilih;
    for (final item in blok) {
      if (item.id == filter.blokId) {
        blokTerpilih = item;
        break;
      }
    }

    return Scaffold(
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          _HeaderDashboard(filter: filter, blok: blok),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 18, 16, 100),
            child: dataAsync.when(
              data: (data) => _IsiDashboard(
                data: data,
                blok: blok,
                blokTerpilih: blokTerpilih,
              ),
              loading: () => const Padding(
                padding: EdgeInsets.symmetric(vertical: 60),
                child: Center(child: CircularProgressIndicator()),
              ),
              error: (error, _) => EmptyState(
                icon: Icons.error_outline,
                title: 'Gagal memuat dashboard',
                message: '$error',
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeaderDashboard extends ConsumerWidget {
  const _HeaderDashboard({required this.filter, required this.blok});

  final DashboardFilterState filter;
  final List<BlokKebun> blok;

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

    return Container(
      padding: EdgeInsets.fromLTRB(
        20,
        MediaQuery.paddingOf(context).top + 14,
        20,
        20,
      ),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primary, AppColors.primaryDark],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(26)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: const Icon(Icons.eco, color: Colors.white, size: 22),
              ),
              const SizedBox(width: 10),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Sawitku',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.2,
                    ),
                  ),
                  Text(
                    'Manajemen kebun sawit',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 10.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.calendar_today_outlined,
                      color: Colors.white70,
                      size: 13,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      formatTanggalPendek(now),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            '$sapaan, Petani',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 23,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.4,
            ),
          ),
          const SizedBox(height: 3),
          const Text(
            'Berikut ringkasan kebun Anda hari ini.',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 16),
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
          const SizedBox(height: 12),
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
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? Colors.white : Colors.white.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: selected
                ? Colors.white
                : Colors.white.withValues(alpha: 0.16),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w700,
            color: selected ? AppColors.primaryDark : Colors.white,
          ),
        ),
      ),
    );
  }
}

class _FilterBlokButton extends StatelessWidget {
  const _FilterBlokButton({
    required this.blok,
    required this.selectedId,
    required this.onChanged,
  });

  final List<BlokKebun> blok;
  final int? selectedId;
  final ValueChanged<int?> onChanged;

  @override
  Widget build(BuildContext context) {
    BlokKebun? terpilih;
    for (final item in blok) {
      if (item.id == selectedId) {
        terpilih = item;
        break;
      }
    }

    return PopupMenuButton<int>(
      tooltip: 'Pilih blok',
      onSelected: (value) => onChanged(value == -1 ? null : value),
      itemBuilder: (context) => [
        const PopupMenuItem(value: -1, child: Text('Semua Blok')),
        for (final item in blok)
          PopupMenuItem(value: item.id, child: Text(item.namaBlok)),
      ],
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white.withValues(alpha: 0.16)),
        ),
        child: Row(
          children: [
            const Icon(Icons.map_outlined, color: Colors.white70, size: 17),
            const SizedBox(width: 7),
            Expanded(
              child: Text(
                terpilih?.namaBlok ?? 'Semua Blok',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const Icon(
              Icons.keyboard_arrow_down,
              color: Colors.white70,
              size: 19,
            ),
          ],
        ),
      ),
    );
  }
}

class _IsiDashboard extends StatelessWidget {
  const _IsiDashboard({
    required this.data,
    required this.blok,
    this.blokTerpilih,
  });

  final DashboardData data;
  final List<BlokKebun> blok;
  final BlokKebun? blokTerpilih;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (blok.isEmpty) ...[
          const _OnboardingCard(),
          const SizedBox(height: 16),
        ],
        Row(
          children: [
            Expanded(
              child: _QuickAction(
                icon: Icons.add_task,
                label: 'Catat Perawatan',
                color: AppColors.primary,
                background: AppColors.primaryLight,
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => PerawatanFormScreen(blokAwal: blokTerpilih),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _QuickAction(
                icon: Icons.agriculture_outlined,
                label: 'Catat Panen',
                color: AppColors.accent,
                background: AppColors.accentLight,
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => PanenFormScreen(blokAwal: blokTerpilih),
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        const SectionHeader(
          title: 'Ringkasan Kinerja',
          subtitle: 'Dihitung dari filter periode dan blok aktif',
        ),
        _KpiGrid(kpi: data.kpi),
        const SizedBox(height: 22),
        SectionHeader(
          title: 'Pengingat Jadwal',
          subtitle: 'Perawatan yang jatuh tempo 7 hari ke depan',
          action: data.alerts.isEmpty
              ? null
              : StatusBadge(
                  label: '${data.alerts.length}',
                  color: AppColors.danger,
                ),
        ),
        if (data.alerts.isEmpty)
          AppCard(
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: const BoxDecoration(
                    color: AppColors.primaryLight,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.check_circle_outline,
                    color: AppColors.primary,
                    size: 21,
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
              child: JadwalTile(
                jadwal: jadwal,
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => BlokDetailScreen(blokId: jadwal.blok.id),
                  ),
                ),
              ),
            ),
          if (data.alerts.length > 3)
            Padding(
              padding: const EdgeInsets.only(top: 2),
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
        const SizedBox(height: 22),
        const SectionHeader(
          title: 'Tren 6 Bulan',
          subtitle: 'Perbandingan pengeluaran dan pemasukan panen',
        ),
        AppCard(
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
                    formatRupiahCompact(data.nilaiChartTertinggi),
                    style: const TextStyle(
                      fontSize: 10.5,
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              TrenChart(points: data.chart),
            ],
          ),
        ),
        const SizedBox(height: 22),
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
          const SizedBox(height: 22),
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

class _KpiGrid extends StatelessWidget {
  const _KpiGrid({required this.kpi});

  final DashboardKpi kpi;

  @override
  Widget build(BuildContext context) {
    final kartu = [
      _KpiCard(
        label: 'Biaya Perawatan',
        value: formatRupiah(kpi.totalBiayaPerawatan),
        footer: '${kpi.jumlahAktivitas} aktivitas',
        icon: Icons.receipt_long_outlined,
        color: AppColors.primary,
      ),
      _KpiCard(
        label: 'Pendapatan Panen',
        value: formatRupiah(kpi.totalPendapatan),
        footer: '${kpi.jumlahPanen} catatan panen',
        icon: Icons.trending_up,
        color: AppColors.accent,
      ),
      _KpiCard(
        label: 'Estimasi Profit',
        value: formatRupiah(kpi.estimasiProfit),
        footer: 'Setelah semua biaya',
        icon: Icons.account_balance_wallet_outlined,
        color: AppColors.primary,
        highlight: true,
        valueColor: kpi.estimasiProfit < 0 ? const Color(0xFFFFCDD2) : null,
      ),
      _KpiCard(
        label: 'Total Tonase',
        value: '${formatAngka(kpi.totalTonase)} ton',
        footer: 'Berat TBS tercatat',
        icon: Icons.scale_outlined,
        color: AppColors.info,
      ),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: kartu.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        mainAxisExtent: 118,
      ),
      itemBuilder: (context, index) => kartu[index],
    );
  }
}

class _KpiCard extends StatelessWidget {
  const _KpiCard({
    required this.label,
    required this.value,
    required this.footer,
    required this.icon,
    required this.color,
    this.highlight = false,
    this.valueColor,
  });

  final String label;
  final String value;
  final String footer;
  final IconData icon;
  final Color color;
  final bool highlight;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final teksUtama = highlight ? Colors.white : AppColors.textPrimary;
    final teksKecil = highlight ? Colors.white70 : AppColors.textSecondary;

    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: highlight ? null : AppColors.card,
        gradient: highlight
            ? const LinearGradient(
                colors: [AppColors.primary, AppColors.primaryDark],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              )
            : null,
        borderRadius: BorderRadius.circular(16),
        border: highlight ? null : Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: highlight
                      ? Colors.white.withValues(alpha: 0.16)
                      : color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  icon,
                  size: 16,
                  color: highlight ? Colors.white : color,
                ),
              ),
              const SizedBox(width: 7),
              Expanded(
                child: Text(
                  label,
                  maxLines: 2,
                  style: TextStyle(
                    fontSize: 10.5,
                    height: 1.15,
                    fontWeight: FontWeight.w700,
                    color: teksKecil,
                  ),
                ),
              ),
            ],
          ),
          const Spacer(),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              value,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.4,
                color: valueColor ?? teksUtama,
              ),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            footer,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w500,
              color: teksKecil,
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
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 5),
        Text(
          label,
          style: const TextStyle(
            fontSize: 10.5,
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
    required this.background,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final Color background;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: background,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          height: 54,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            children: [
              Icon(icon, color: color, size: 21),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                    color: color,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OnboardingCard extends StatelessWidget {
  const _OnboardingCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.accentLight,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.accent.withValues(alpha: 0.28)),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.accent.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.landscape_outlined,
              color: AppColors.accent,
              size: 23,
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
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const BlokFormScreen()),
            ),
            style: IconButton.styleFrom(
              backgroundColor: AppColors.accent,
              foregroundColor: Colors.white,
            ),
            icon: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}
