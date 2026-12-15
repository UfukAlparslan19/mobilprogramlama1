import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../core/widgets/category_icon_badge.dart';
import '../../../core/widgets/finance_card.dart';
import '../../../core/widgets/radial_progress_ring.dart';
import '../../../providers/finance_provider.dart';

/// Dashboard kategori bazlı gider dağılımı (animasyonlu halka grafik + dairesel rozetli 2 sütunlu kartlar).
class CategoryBreakdownSection extends StatelessWidget {
  const CategoryBreakdownSection({
    super.key,
    required this.breakdown,
    required this.totalExpenseKurus,
    required this.currency,
    required this.onSeeReports,
  });

  final List<CategorySpendSummary> breakdown;
  final int totalExpenseKurus;
  final SupportedCurrency currency;
  final VoidCallback onSeeReports;

  @override
  Widget build(BuildContext context) {
    if (breakdown.isEmpty) {
      return FinanceCard(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Icon(
              Icons.donut_large_rounded,
              size: 36,
              color: context.textSecondary.withValues(alpha: 0.6),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                'Bu ay henüz gider kaydı yok. Harcama eklediğinizde kategori dağılımı burada görünecektir.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: context.textSecondary,
                      height: 1.4,
                    ),
              ),
            ),
          ],
        ),
      );
    }

    final topItems = breakdown.take(4).toList();

    return Column(
      children: [
        FinanceCard(
          onTap: onSeeReports,
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              SizedBox(
                width: 118,
                height: 118,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    PieChart(
                      duration: const Duration(milliseconds: 650),
                      curve: Curves.easeOutCubic,
                      PieChartData(
                        sectionsSpace: 3.5,
                        centerSpaceRadius: 38,
                        startDegreeOffset: -90,
                        sections: breakdown.take(6).map((item) {
                          return PieChartSectionData(
                            value: item.totalKurus.toDouble(),
                            color: item.category.color,
                            radius: 15,
                            showTitle: false,
                          );
                        }).toList(),
                      ),
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Bu Ay',
                          style: TextStyle(
                            fontSize: 10,
                            color: context.textSecondary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          CurrencyFormatter.formatCompactKurus(
                            totalExpenseKurus,
                            currency: currency,
                          ),
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium
                              ?.copyWith(
                                fontSize: 14.5,
                                fontWeight: FontWeight.w800,
                              ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 18),
              Expanded(
                child: Column(
                  children: topItems.map((item) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 5),
                      child: Row(
                        children: [
                          Container(
                            width: 10,
                            height: 10,
                            decoration: BoxDecoration(
                              color: item.category.color,
                              borderRadius: BorderRadius.circular(3.5),
                              boxShadow: [
                                BoxShadow(
                                  color: item.category.color
                                      .withValues(alpha: 0.4),
                                  blurRadius: 5,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              item.category.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    color: context.textPrimary,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 12.5,
                                  ),
                            ),
                          ),
                          Text(
                            '%${item.sharePercentage.toStringAsFixed(0)}',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w800,
                              color: item.category.color,
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: topItems.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            mainAxisExtent: 114,
          ),
          itemBuilder: (context, index) {
            final item = topItems[index];
            return FinanceCard(
              onTap: onSeeReports,
              padding: const EdgeInsets.all(14),
              borderRadius: 20,
              glowColor: item.category.color,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      CategoryIconBadge(
                        icon: item.category.icon,
                        color: item.category.color,
                        size: 36,
                        iconSize: 18,
                        borderRadius: 11,
                      ),
                      const SizedBox(width: 9),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.category.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context)
                                  .textTheme
                                  .labelLarge
                                  ?.copyWith(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                            ),
                            Text(
                              '${item.transactionCount} işlem',
                              style: Theme.of(context)
                                  .textTheme
                                  .labelSmall
                                  ?.copyWith(fontSize: 10.5),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerLeft,
                          child: Text(
                            CurrencyFormatter.formatKurus(
                              item.totalKurus,
                              currency: currency,
                              showDecimals: false,
                            ),
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 15.5,
                                ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      RadialProgressRing(
                        progress: item.sharePercentage / 100.0,
                        size: 36,
                        strokeWidth: 3.4,
                        activeColor: item.category.color,
                        trackColor: item.category.color.withValues(alpha: 0.16),
                        centerChild: Text(
                          '%${item.sharePercentage.toStringAsFixed(0)}',
                          style: TextStyle(
                            fontSize: 9.5,
                            fontWeight: FontWeight.w800,
                            color: item.category.color,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}
