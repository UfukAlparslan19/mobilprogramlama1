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

/// Dashboard üzerinde son 6 ayın animasyonlu aylık harcama grafiği (fl_chart BarChart).
class MonthlySpendingChart extends StatefulWidget {
  const MonthlySpendingChart({
    super.key,
    required this.series,
    required this.currency,
  });

  final List<MonthlyCashflowPoint> series;
  final SupportedCurrency currency;

  @override
  State<MonthlySpendingChart> createState() => _MonthlySpendingChartState();
}

class _MonthlySpendingChartState extends State<MonthlySpendingChart> {
  int _selectedIndex = -1;

  @override
  Widget build(BuildContext context) {
    final hasAnyData = widget.series.any((p) => p.expenseKurus > 0);
    final maxExpense = widget.series.fold<int>(
      0,
      (prev, el) => math.max(prev, el.expenseKurus),
    );
    final maxY = maxExpense > 0 ? (maxExpense / 100.0) * 1.25 : 1000.0;

    final activeIdx =
        _selectedIndex >= 0 && _selectedIndex < widget.series.length
            ? _selectedIndex
            : widget.series.length - 1;
    final activePoint =
        widget.series.isNotEmpty ? widget.series[activeIdx] : null;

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
                      'Aylık Harcama Grafiği',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                    const SizedBox(height: 3),
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 220),
                      child: Text(
                        activePoint != null
                            ? '${DateFormatter.formatMonthYear(activePoint.monthDate)} · ${CurrencyFormatter.formatKurus(activePoint.expenseKurus, currency: widget.currency)}'
                            : 'Son 6 aylık harcama trendi',
                        key: ValueKey(
                          '${activeIdx}_${activePoint?.expenseKurus}',
                        ),
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontSize: 12.5,
                              color: context.textSecondary,
                            ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColors.primary.withValues(alpha: 0.22),
                      AppColors.secondary.withValues(alpha: 0.14),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppColors.primary.withValues(alpha: 0.35),
                  ),
                ),
                child: const Text(
                  '6 Ay',
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          if (!hasAnyData)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 28),
              child: Center(
                child: Text(
                  'Aylık harcama grafiği gider ekledikçe otomatik oluşacaktır.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: context.textSecondary,
                      ),
                ),
              ),
            )
          else
            SizedBox(
              height: 190,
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
                    getDrawingHorizontalLine: (value) => FlLine(
                      color: context.subtleBorder,
                      strokeWidth: 1,
                      dashArray: [4, 4],
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  barTouchData: BarTouchData(
                    enabled: true,
                    touchCallback: (event, response) {
                      if (response != null &&
                          response.spot != null &&
                          event.isInterestedForInteractions) {
                        setState(() {
                          _selectedIndex = response.spot!.touchedBarGroupIndex;
                        });
                      }
                    },
                    touchTooltipData: BarTouchTooltipData(
                      getTooltipColor: (_) => AppColors.cardElevatedDark,
                      tooltipBorder: BorderSide(
                        color: AppColors.primary.withValues(alpha: 0.4),
                      ),
                      tooltipPadding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 7,
                      ),
                      getTooltipItem: (group, groupIndex, rod, rodIndex) {
                        final point = widget.series[groupIndex];
                        return BarTooltipItem(
                          '${DateFormatter.formatShortMonth(point.monthDate)}\n',
                          const TextStyle(
                            color: AppColors.textSecondaryDark,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                          children: [
                            TextSpan(
                              text: CurrencyFormatter.formatKurus(
                                point.expenseKurus,
                                currency: widget.currency,
                                showDecimals: false,
                              ),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12.5,
                                fontWeight: FontWeight.w800,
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
                        reservedSize: 42,
                        interval: maxY / 3,
                        getTitlesWidget: (value, meta) {
                          if (value == meta.max) return const SizedBox.shrink();
                          return Text(
                            CurrencyFormatter.formatCompactKurus(
                              (value * 100).round(),
                              currency: widget.currency,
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
                          if (idx < 0 || idx >= widget.series.length) {
                            return const SizedBox.shrink();
                          }
                          final isSelected = idx == activeIdx;
                          return Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Text(
                              DateFormatter.formatShortMonth(
                                widget.series[idx].monthDate,
                              ),
                              style: TextStyle(
                                fontSize: 11.5,
                                fontWeight: isSelected
                                    ? FontWeight.w800
                                    : FontWeight.w500,
                                color: isSelected
                                    ? AppColors.turquoise
                                    : context.textSecondary,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  barGroups: List.generate(widget.series.length, (i) {
                    final point = widget.series[i];
                    final isHighlighted = i == activeIdx;
                    return BarChartGroupData(
                      x: i,
                      barRods: [
                        BarChartRodData(
                          toY: point.expenseKurus / 100.0,
                          width: isHighlighted ? 23 : 19,
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(9),
                            bottom: Radius.circular(4),
                          ),
                          gradient: isHighlighted
                              ? const LinearGradient(
                                  colors: [
                                    AppColors.primary,
                                    AppColors.secondary,
                                    AppColors.turquoise,
                                  ],
                                  begin: Alignment.bottomCenter,
                                  end: Alignment.topCenter,
                                )
                              : LinearGradient(
                                  colors: [
                                    AppColors.primary.withValues(alpha: 0.28),
                                    AppColors.secondary.withValues(alpha: 0.44),
                                  ],
                                  begin: Alignment.bottomCenter,
                                  end: Alignment.topCenter,
                                ),
                          backDrawRodData: BackgroundBarChartRodData(
                            show: true,
                            toY: maxY,
                            color: context.elevatedSurface
                                .withValues(alpha: 0.42),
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
