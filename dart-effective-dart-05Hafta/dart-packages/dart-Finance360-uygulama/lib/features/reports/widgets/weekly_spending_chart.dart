import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../core/utils/date_formatter.dart';
import '../../../core/widgets/finance_card.dart';
import '../../../providers/finance_provider.dart';

/// Son 7 günlük harcamaları gösteren haftalık çubuk grafik.
class WeeklySpendingChart extends StatelessWidget {
  const WeeklySpendingChart({
    super.key,
    required this.series,
    required this.currency,
  });

  final List<DailySpendPoint> series;
  final SupportedCurrency currency;

  @override
  Widget build(BuildContext context) {
    final totalWeekKurus = series.fold<int>(0, (sum, p) => sum + p.expenseKurus);
    final maxKurus =
        series.fold<int>(0, (prev, p) => math.max(prev, p.expenseKurus));
    final maxY = maxKurus > 0 ? (maxKurus / 100.0) * 1.25 : 500.0;

    return FinanceCard(
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Haftalık Harcama Grafiği',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      'Son 7 gün toplamı: ${CurrencyFormatter.formatKurus(totalWeekKurus, currency: currency)}',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: context.textSecondary,
                            fontSize: 12.5,
                          ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                decoration: BoxDecoration(
                  color: AppColors.turquoise.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  '7 Gün',
                  style: TextStyle(
                    color: AppColors.turquoise,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          if (totalWeekKurus == 0)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 26),
              child: Center(
                child: Text(
                  'Son 7 günde gider kaydı bulunmuyor.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: context.textSecondary,
                      ),
                ),
              ),
            )
          else
            SizedBox(
              height: 185,
              child: BarChart(
                duration: const Duration(milliseconds: 650),
                curve: Curves.easeOutCubic,
                BarChartData(
                  maxY: maxY,
                  minY: 0,
                  alignment: BarChartAlignment.spaceAround,
                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: false,
                    horizontalInterval: maxY / 3,
                    getDrawingHorizontalLine: (_) => FlLine(
                      color: context.subtleBorder,
                      strokeWidth: 1,
                      dashArray: [4, 4],
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  barTouchData: BarTouchData(
                    touchTooltipData: BarTouchTooltipData(
                      getTooltipColor: (_) => AppColors.cardElevatedDark,
                      getTooltipItem: (group, groupIndex, rod, rodIndex) {
                        final point = series[groupIndex];
                        return BarTooltipItem(
                          '${DateFormatter.formatShortDate(point.date)}\n',
                          const TextStyle(
                            color: AppColors.textSecondaryDark,
                            fontSize: 11,
                          ),
                          children: [
                            TextSpan(
                              text: CurrencyFormatter.formatKurus(
                                point.expenseKurus,
                                currency: currency,
                                showDecimals: false,
                              ),
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontSize: 12.5,
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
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
                        reservedSize: 40,
                        interval: maxY / 3,
                        getTitlesWidget: (value, meta) {
                          if (value == meta.max) return const SizedBox.shrink();
                          return Text(
                            CurrencyFormatter.formatCompactKurus(
                              (value * 100).round(),
                              currency: currency,
                            ),
                            style: TextStyle(
                              fontSize: 10.5,
                              color: context.textSecondary,
                            ),
                          );
                        },
                      ),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 28,
                        getTitlesWidget: (value, meta) {
                          final idx = value.toInt();
                          if (idx < 0 || idx >= series.length) {
                            return const SizedBox.shrink();
                          }
                          final isToday = idx == series.length - 1;
                          return Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Text(
                              DateFormatter.formatShortWeekday(
                                series[idx].date,
                              ),
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: isToday
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                                color: isToday
                                    ? AppColors.turquoise
                                    : context.textSecondary,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  barGroups: List.generate(series.length, (i) {
                    final point = series[i];
                    final isPeak =
                        point.expenseKurus == maxKurus && maxKurus > 0;
                    return BarChartGroupData(
                      x: i,
                      barRods: [
                        BarChartRodData(
                          toY: point.expenseKurus / 100.0,
                          width: 16,
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(7),
                            bottom: Radius.circular(3),
                          ),
                          gradient: isPeak
                              ? const LinearGradient(
                                  colors: [
                                    AppColors.primary,
                                    AppColors.turquoise,
                                  ],
                                  begin: Alignment.bottomCenter,
                                  end: Alignment.topCenter,
                                )
                              : LinearGradient(
                                  colors: [
                                    AppColors.secondary.withValues(alpha: 0.45),
                                    AppColors.turquoise.withValues(alpha: 0.72),
                                  ],
                                  begin: Alignment.bottomCenter,
                                  end: Alignment.topCenter,
                                ),
                          backDrawRodData: BackgroundBarChartRodData(
                            show: true,
                            toY: maxY,
                            color: context.elevatedSurface
                                .withValues(alpha: 0.45),
                          ),
                        ),
                      ],
                    );
                  }),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
