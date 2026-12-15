import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../core/widgets/category_icon_badge.dart';
import '../../../core/widgets/finance_card.dart';
import '../../../providers/finance_provider.dart';

/// Raporlar ekranındaki etkileşimli kategori bazlı pasta/halka grafik.
class CategoryPieChartCard extends StatefulWidget {
  const CategoryPieChartCard({
    super.key,
    required this.breakdown,
    required this.totalExpenseKurus,
    required this.currency,
  });

  final List<CategorySpendSummary> breakdown;
  final int totalExpenseKurus;
  final SupportedCurrency currency;

  @override
  State<CategoryPieChartCard> createState() => _CategoryPieChartCardState();
}

class _CategoryPieChartCardState extends State<CategoryPieChartCard> {
  int _touchedIndex = -1;

  @override
  Widget build(BuildContext context) {
    final activeIndex =
        _touchedIndex >= 0 && _touchedIndex < widget.breakdown.length
            ? _touchedIndex
            : -1;
    final selectedItem =
        activeIndex >= 0 ? widget.breakdown[activeIndex] : null;

    return FinanceCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Kategori Bazlı Gider Dağılımı',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 3),
          Text(
            'Dilime dokunarak kategori detayını inceleyin',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: context.textSecondary,
                  fontSize: 12.5,
                ),
          ),
          const SizedBox(height: 18),
          if (widget.breakdown.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 28),
              child: Center(
                child: Text(
                  'Seçili ay için gider verisi bulunmuyor.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: context.textSecondary,
                      ),
                ),
              ),
            )
          else ...[
            SizedBox(
              height: 230,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 214,
                    height: 214,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: context.subtleBorder,
                        width: 1,
                      ),
                    ),
                  ),
                  PieChart(
                    duration: const Duration(milliseconds: 650),
                    curve: Curves.easeOutCubic,
                    PieChartData(
                      sectionsSpace: 3,
                      centerSpaceRadius: 64,
                      startDegreeOffset: -90,
                      pieTouchData: PieTouchData(
                        touchCallback: (event, response) {
                          if (!event.isInterestedForInteractions ||
                              response == null ||
                              response.touchedSection == null) {
                            return;
                          }
                          final idx =
                              response.touchedSection!.touchedSectionIndex;
                          setState(() {
                            _touchedIndex = _touchedIndex == idx ? -1 : idx;
                          });
                        },
                      ),
                      sections: List.generate(widget.breakdown.length, (i) {
                        final item = widget.breakdown[i];
                        final isTouched = i == activeIndex;
                        return PieChartSectionData(
                          value: item.totalKurus.toDouble(),
                          color: item.category.color,
                          radius: isTouched ? 32 : 24,
                          showTitle: false,
                        );
                      }),
                    ),
                  ),
                  SizedBox(
                    width: 118,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          selectedItem != null
                              ? selectedItem.category.name
                              : 'Toplam Gider',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                            color: selectedItem != null
                                ? selectedItem.category.color
                                : context.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            CurrencyFormatter.formatKurus(
                              selectedItem?.totalKurus ??
                                  widget.totalExpenseKurus,
                              currency: widget.currency,
                              showDecimals: false,
                            ),
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 18,
                                ),
                          ),
                        ),
                        if (selectedItem != null) ...[
                          const SizedBox(height: 2),
                          Text(
                            '%${selectedItem.sharePercentage.toStringAsFixed(1)}',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: selectedItem.category.color,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            ...List.generate(widget.breakdown.length, (i) {
              final item = widget.breakdown[i];
              final isSelected = i == activeIndex;
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _touchedIndex = _touchedIndex == i ? -1 : i;
                  });
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? item.category.color.withValues(alpha: 0.14)
                        : context.elevatedSurface.withValues(alpha: 0.55),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: isSelected
                          ? item.category.color
                          : Colors.transparent,
                    ),
                  ),
                  child: Row(
                    children: [
                      CategoryIconBadge(
                        icon: item.category.icon,
                        color: item.category.color,
                        size: 36,
                        iconSize: 17,
                        borderRadius: 10,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.category.name,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                            Text(
                              '${item.transactionCount} işlem',
                              style: Theme.of(context)
                                  .textTheme
                                  .labelSmall
                                  ?.copyWith(fontSize: 11),
                            ),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            CurrencyFormatter.formatKurus(
                              item.totalKurus,
                              currency: widget.currency,
                            ),
                            style: Theme.of(context)
                                .textTheme
                                .bodyLarge
                                ?.copyWith(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w700,
                                ),
                          ),
                          Text(
                            '%${item.sharePercentage.toStringAsFixed(1)}',
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: item.category.color,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            }),
          ],
        ],
      ),
    );
  }
}
