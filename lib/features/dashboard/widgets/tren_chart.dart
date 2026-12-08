import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../core/theme/app_motion.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/formatters.dart';
import '../models/dashboard_data.dart';

class TrenChart extends StatelessWidget {
  const TrenChart({
    super.key,
    required this.points,
    this.sembunyikanNominal = false,
  });

  final List<ChartPoint> points;
  final bool sembunyikanNominal;

  @override
  Widget build(BuildContext context) {
    final nilaiTertinggi = points.fold<double>(
      0,
      (max, point) => [
        max,
        point.pengeluaran,
        point.pemasukan,
      ].reduce((a, b) => a > b ? a : b),
    );

    if (nilaiTertinggi <= 0) {
      return Container(
        height: 184,
        alignment: Alignment.center,
        child: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.bar_chart_rounded,
              size: 40,
              color: AppColors.textTertiary,
            ),
            SizedBox(height: 10),
            Text(
              'Belum ada data untuk grafik',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: AppColors.textSecondary,
              ),
            ),
            SizedBox(height: 2),
            Text(
              'Catat perawatan dan panen untuk melihat tren.',
              style: TextStyle(fontSize: 11.5, color: AppColors.textTertiary),
            ),
          ],
        ),
      );
    }

    final maxY = nilaiTertinggi * 1.25;
    final interval = maxY / 4;
    final reduceMotion = AppMotion.reduceMotion(context);

    return SizedBox(
      height: 224,
      child: BarChart(
        duration: reduceMotion ? Duration.zero : AppMotion.slow,
        curve: AppMotion.easeOut,
        BarChartData(
          maxY: maxY,
          minY: 0,
          alignment: BarChartAlignment.spaceAround,
          barGroups: [
            for (var i = 0; i < points.length; i++)
              BarChartGroupData(
                x: i,
                barsSpace: 5,
                barRods: [
                  BarChartRodData(
                    toY: points[i].pengeluaran,
                    gradient: const LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [AppColors.primary, AppColors.eucalyptusMid],
                    ),
                    width: 11,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(6),
                    ),
                  ),
                  BarChartRodData(
                    toY: points[i].pemasukan,
                    gradient: const LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [AppColors.accent, Color(0xFFD99442)],
                    ),
                    width: 11,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(6),
                    ),
                  ),
                ],
              ),
          ],
          titlesData: FlTitlesData(
            topTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            rightTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 48,
                interval: interval,
                getTitlesWidget: (value, meta) {
                  if (value == 0) return const SizedBox.shrink();
                  return Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: Text(
                      sembunyikanNominal ? '•••' : formatRupiahCompact(value),
                      textAlign: TextAlign.right,
                      style: const TextStyle(
                        fontSize: 9.5,
                        color: AppColors.textTertiary,
                        fontWeight: FontWeight.w600,
                        fontFeatures: [FontFeature.tabularFigures()],
                      ),
                    ),
                  );
                },
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 28,
                interval: 1,
                getTitlesWidget: (value, meta) {
                  final index = value.toInt();
                  if (index < 0 || index >= points.length) {
                    return const SizedBox.shrink();
                  }
                  return Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      formatNamaBulan(points[index].bulan),
                      style: const TextStyle(
                        fontSize: 10.5,
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            horizontalInterval: interval,
            getDrawingHorizontalLine: (value) => const FlLine(
              color: AppColors.border,
              strokeWidth: 1,
              dashArray: [4, 4],
            ),
          ),
          borderData: FlBorderData(show: false),
          barTouchData: BarTouchData(
            touchTooltipData: BarTouchTooltipData(
              getTooltipColor: (group) => AppColors.primaryDark,
              tooltipBorderRadius: BorderRadius.circular(AppRadius.sm),
              tooltipPadding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 7,
              ),
              getTooltipItem: (group, groupIndex, rod, rodIndex) {
                final label = rodIndex == 0 ? 'Pengeluaran' : 'Pemasukan';
                final nominalTeks = (rodIndex == 1 && sembunyikanNominal)
                    ? kNominalTersembunyi
                    : formatRupiah(rod.toY);
                return BarTooltipItem(
                  '$label\n$nominalTeks',
                  const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    height: 1.35,
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
