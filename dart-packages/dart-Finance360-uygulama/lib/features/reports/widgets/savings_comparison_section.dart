import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../core/widgets/finance_card.dart';

/// Toplam tasarruf ve önceki ayla karşılaştırma özet bölümü.
class SavingsComparisonSection extends StatelessWidget {
  const SavingsComparisonSection({
    super.key,
    required this.monthIncomeKurus,
    required this.monthExpenseKurus,
    required this.monthSavingsKurus,
    required this.savingsRate,
    required this.expenseChangePct,
    required this.incomeChangePct,
    required this.savingsChangePct,
    required this.currency,
  });

  final int monthIncomeKurus;
  final int monthExpenseKurus;
  final int monthSavingsKurus;
  final double savingsRate;
  final double expenseChangePct;
  final double incomeChangePct;
  final double savingsChangePct;
  final SupportedCurrency currency;

  @override
  Widget build(BuildContext context) {
    final isPositiveSavings = monthSavingsKurus >= 0;

    return Column(
      children: [
        // Toplam Tasarruf Hero Kartı
        FinanceCard(
          gradient: AppColors.heroGradient,
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'AYLIK NET TASARRUF',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.84),
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.0,
                      ),
                    ),
                    const SizedBox(height: 8),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        CurrencyFormatter.formatKurus(
                          monthSavingsKurus,
                          currency: currency,
                          showSign: true,
                        ),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 30,
                          fontWeight: FontWeight.w900,
                          letterSpacing: -0.9,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.22),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            savingsChangePct >= 0
                                ? Icons.trending_up_rounded
                                : Icons.trending_down_rounded,
                            size: 14,
                            color: savingsChangePct >= 0
                                ? AppColors.success
                                : AppColors.danger,
                          ),
                          const SizedBox(width: 4),
                          Flexible(
                            child: Text(
                              '${savingsChangePct >= 0 ? '+' : ''}${savingsChangePct.toStringAsFixed(1)}% geçen aya göre',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 11.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 14),
              Container(
                width: 78,
                height: 78,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withValues(alpha: 0.16),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.35),
                    width: 2,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '%${savingsRate.toStringAsFixed(0)}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    Text(
                      isPositiveSavings ? 'Oran' : 'Açık',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.85),
                        fontSize: 10.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // Önceki Ayla Gelir & Gider Karşılaştırma Kartları
        Row(
          children: [
            Expanded(
              child: _ComparisonCard(
                label: 'Aylık Gelir',
                amount: CurrencyFormatter.formatKurus(
                  monthIncomeKurus,
                  currency: currency,
                  showDecimals: false,
                ),
                changePct: incomeChangePct,
                positiveIsGood: true,
                accentColor: AppColors.success,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _ComparisonCard(
                label: 'Aylık Gider',
                amount: CurrencyFormatter.formatKurus(
                  monthExpenseKurus,
                  currency: currency,
                  showDecimals: false,
                ),
                changePct: expenseChangePct,
                positiveIsGood: false,
                accentColor: AppColors.danger,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _ComparisonCard extends StatelessWidget {
  const _ComparisonCard({
    required this.label,
    required this.amount,
    required this.changePct,
    required this.positiveIsGood,
    required this.accentColor,
  });

  final String label;
  final String amount;
  final double changePct;
  final bool positiveIsGood;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    final isUp = changePct >= 0;
    final isFavorable = positiveIsGood ? isUp : !isUp;
    final deltaColor = isFavorable ? AppColors.success : AppColors.danger;

    return FinanceCard(
      padding: const EdgeInsets.all(15),
      borderRadius: 18,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: context.textSecondary,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: 6),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              amount,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    fontSize: 18,
                  ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(
                isUp ? Icons.north_east_rounded : Icons.south_east_rounded,
                size: 14,
                color: deltaColor,
              ),
              const SizedBox(width: 3),
              Flexible(
                child: Text(
                  '${isUp ? '+' : ''}${changePct.toStringAsFixed(1)}% önceki ay',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: deltaColor,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
