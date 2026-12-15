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

/// Aylık gelir ve gider karşılaştırması için çift eğrili çizgi grafiği.
class MonthlyComparisonChart extends StatelessWidget {
  const MonthlyComparisonChart({
    super.key,
    required this.series,
    required this.currency,
  });

  final List<MonthlyCashflowPoint> series;
  final SupportedCurrency currency;

  @override
  Widget build(BuildContext context) {
    final hasData =
        series.any((p) => p.incomeKurus > 0 || p.expenseKurus > 0);
    final maxKurus = series.fold<int>(
      0,
      (prev, p) => math.max(prev, math.max(p.incomeKurus, p.expenseKurus)),
    );
    final maxY = maxKurus > 0 ? (maxKurus / 100.0) * 1.2 : 1000.0;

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
                      'Aylık Gelir - Gider Grafiği',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      'Son 6 aylık nakit akışı karşılaştırması',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: context.textSecondary,
                            fontSize: 12.5,
                          ),
                    ),
                  ],
                ),
              ),
              Row(
                children: const [
                  _LegendDot(label: 'Gelir', color: AppColors.success),
                  SizedBox(width: 10),
                  _LegendDot(label: 'Gider', color: AppColors.danger),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          if (!hasData)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 28),
              child: Center(
                child: Text(
                  'Gelir ve gider kayıtlarınız arttıkça 6 aylık karşılaştırma burada gösterilecektir.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: context.textSecondary,
                      ),
                ),
              ),
            )
          else
            SizedBox(
              height: 210,
              child: LineChart(
                duration: const Duration(milliseconds: 700),
                curve: Curves.easeOutCubic,
                LineChartData(
                  minY: 0,
                  maxY: maxY,
                  minX: 0,
                  maxX: math.max(0, series.length - 1).toDouble(),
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
                  lineTouchData: LineTouchData(
                    touchTooltipData: LineTouchTooltipData(
                      getTooltipColor: (_) => AppColors.cardElevatedDark,
                      getTooltipItems: (touchedSpots) {
                        return touchedSpots.map((spot) {
                          final isIncomeLine = spot.barIndex == 0;
                          final label = isIncomeLine ? 'Gelir' : 'Gider';
                          return LineTooltipItem(
                            '$label: ${CurrencyFormatter.formatKurus((spot.y * 100).round(), currency: currency, showDecimals: false)}',
                            TextStyle(
                              color: isIncomeLine
                                  ? AppColors.success
                                  : AppColors.danger,
                              fontWeight: FontWeight.w700,
                              fontSize: 12,
                            ),
                          );
                        }).toList();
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
                        reservedSize: 44,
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
                        interval: 1,
                        reservedSize: 28,
                        getTitlesWidget: (value, meta) {
                          final idx = value.toInt();
                          if (idx < 0 || idx >= series.length) {
                            return const SizedBox.shrink();
                          }
                          return Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Text(
                              DateFormatter.formatShortMonth(
                                series[idx].monthDate,
                              ),
                              style: TextStyle(
                                fontSize: 11,
                                color: context.textSecondary,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  lineBarsData: [
                    // Gelir serisi
                    LineChartBarData(
                      isCurved: true,
                      curveSmoothness: 0.32,
                      color: AppColors.success,
                      barWidth: 3,
                      dotData: FlDotData(
                        show: true,
                        getDotPainter: (spot, percent, barData, index) =>
                            FlDotCirclePainter(
                          radius: 3.5,
                          color: AppColors.success,
                          strokeWidth: 2,
                          strokeColor: AppColors.cardDark,
                        ),
                      ),
                      belowBarData: BarAreaData(
                        show: true,
                        gradient: LinearGradient(
                          colors: [
                            AppColors.success.withValues(alpha: 0.24),
                            AppColors.success.withValues(alpha: 0.0),
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                      spots: List.generate(
                        series.length,
                        (i) => FlSpot(
                          i.toDouble(),
                          series[i].incomeKurus / 100.0,
                        ),
                      ),
                    ),
                    // Gider serisi
                    LineChartBarData(
                      isCurved: true,
                      curveSmoothness: 0.32,
                      color: AppColors.danger,
                      barWidth: 3,
                      dotData: FlDotData(
                        show: true,
                        getDotPainter: (spot, percent, barData, index) =>
                            FlDotCirclePainter(
                          radius: 3.5,
                          color: AppColors.danger,
                          strokeWidth: 2,
                          strokeColor: AppColors.cardDark,
                        ),
                      ),
                      belowBarData: BarAreaData(
                        show: true,
                        gradient: LinearGradient(
                          colors: [
                            AppColors.danger.withValues(alpha: 0.20),
                            AppColors.danger.withValues(alpha: 0.0),
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                      spots: List.generate(
                        series.length,
                        (i) => FlSpot(
                          i.toDouble(),
                          series[i].expenseKurus / 100.0,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  const _LegendDot({
    required this.label,
    required this.color,
  });

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w600,
            color: context.textSecondary,
          ),
        ),
      ],
    );
  }
}
