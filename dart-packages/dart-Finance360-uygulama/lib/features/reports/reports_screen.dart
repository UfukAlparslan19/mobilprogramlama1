import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/date_formatter.dart';
import '../../core/widgets/empty_state_widget.dart';
import '../../providers/finance_provider.dart';
import '../../providers/settings_provider.dart';
import 'widgets/category_pie_chart_card.dart';
import 'widgets/monthly_comparison_chart.dart';
import 'widgets/savings_comparison_section.dart';
import 'widgets/weekly_spending_chart.dart';

/// Finansal analiz ve grafikler ekranı (Raporlar).
class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  DateTime _selectedMonth = DateFormatter.monthStart(DateTime.now());

  void _changeMonth(int delta) {
    setState(() {
      _selectedMonth = DateTime(_selectedMonth.year, _selectedMonth.month + delta);
    });
  }

  @override
  Widget build(BuildContext context) {
    final finance = context.watch<FinanceProvider>();
    final currency = context.watch<SettingsProvider>().currency;

    final monthIncome = finance.incomeKurusForMonth(_selectedMonth);
    final monthExpense = finance.expenseKurusForMonth(_selectedMonth);
    final monthSavings = finance.netSavingsForMonth(_selectedMonth);
    final savingsRate = finance.savingsRateForMonth(_selectedMonth);

    final expenseChange = finance.expenseChangeVsPreviousMonth(_selectedMonth);
    final incomeChange = finance.incomeChangeVsPreviousMonth(_selectedMonth);
    final savingsChange = finance.savingsChangeVsPreviousMonth(_selectedMonth);

    final weeklySeries = finance.weeklyExpenseSeries();
    final monthlySeries = finance.monthlyCashflowSeries(
      monthCount: 6,
      anchorMonth: _selectedMonth,
    );
    final categoryBreakdown = finance.expenseBreakdownForMonth(_selectedMonth);

    return SafeArea(
      bottom: false,
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(
              AppConstants.pageHorizontalPadding,
              14,
              AppConstants.pageHorizontalPadding,
              120,
            ),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // Başlık ve Ay Seçici
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Raporlar',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context)
                            .textTheme
                            .headlineMedium
                            ?.copyWith(fontWeight: FontWeight.w800),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      flex: 0,
                      child: Container(
                        decoration: BoxDecoration(
                          color: context.cardSurface,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: context.subtleBorder),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              onPressed: () => _changeMonth(-1),
                              icon: const Icon(
                                Icons.chevron_left_rounded,
                                size: 20,
                              ),
                              constraints: const BoxConstraints(
                                minWidth: 34,
                                minHeight: 34,
                              ),
                              padding: EdgeInsets.zero,
                            ),
                            ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 118),
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  DateFormatter.formatMonthYear(_selectedMonth),
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelLarge
                                      ?.copyWith(fontWeight: FontWeight.w700),
                                ),
                              ),
                            ),
                            IconButton(
                              onPressed: () => _changeMonth(1),
                              icon: const Icon(
                                Icons.chevron_right_rounded,
                                size: 20,
                              ),
                              constraints: const BoxConstraints(
                                minWidth: 34,
                                minHeight: 34,
                              ),
                              padding: EdgeInsets.zero,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                if (finance.errorMessage != null) ...[
                  const SizedBox(height: 14),
                  ErrorStateWidget(
                    message: finance.errorMessage!,
                    onRetry: finance.initialize,
                  ),
                ],
                const SizedBox(height: 18),

                // 1) Toplam Tasarruf & Önceki Ayla Karşılaştırma
                SavingsComparisonSection(
                  monthIncomeKurus: monthIncome,
                  monthExpenseKurus: monthExpense,
                  monthSavingsKurus: monthSavings,
                  savingsRate: savingsRate,
                  expenseChangePct: expenseChange,
                  incomeChangePct: incomeChange,
                  savingsChangePct: savingsChange,
                  currency: currency,
                ),
                const SizedBox(height: 18),

                // 2) Aylık Gelir - Gider Çizgi Grafiği
                MonthlyComparisonChart(
                  series: monthlySeries,
                  currency: currency,
                ),
                const SizedBox(height: 18),

                // 3) Haftalık Harcama Grafiği
                WeeklySpendingChart(
                  series: weeklySeries,
                  currency: currency,
                ),
                const SizedBox(height: 18),

                // 4) Kategori Bazlı Pasta Grafik
                CategoryPieChartCard(
                  breakdown: categoryBreakdown,
                  totalExpenseKurus: monthExpense,
                  currency: currency,
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}
