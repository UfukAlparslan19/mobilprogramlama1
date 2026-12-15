import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../core/widgets/finance_card.dart';

/// Gelir ve giderleri farklı renk kimlikleriyle (yeşil / kırmızı-mercan)
/// net şekilde ayırt eden yan yana aylık özet kartları.
class IncomeExpenseCards extends StatelessWidget {
  const IncomeExpenseCards({
    super.key,
    required this.monthIncomeKurus,
    required this.monthExpenseKurus,
    required this.incomeChangePct,
    required this.expenseChangePct,
    required this.currency,
    required this.onTapIncome,
    required this.onTapExpense,
  });

  final int monthIncomeKurus;
  final int monthExpenseKurus;
  final double incomeChangePct;
  final double expenseChangePct;
  final SupportedCurrency currency;
  final VoidCallback onTapIncome;
  final VoidCallback onTapExpense;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _FlowStatCard(
            title: 'Aylık Gelir',
            amountKurus: monthIncomeKurus,
            changePct: incomeChangePct,
            currency: currency,
            accentColor: AppColors.success,
            gradientColors: [
              AppColors.success.withValues(alpha: 0.18),
              AppColors.success.withValues(alpha: 0.04),
            ],
            icon: Icons.south_west_rounded,
            isIncome: true,
            onTap: onTapIncome,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _FlowStatCard(
            title: 'Aylık Gider',
            amountKurus: monthExpenseKurus,
            changePct: expenseChangePct,
            currency: currency,
            accentColor: AppColors.danger,
            gradientColors: [
              AppColors.danger.withValues(alpha: 0.18),
              AppColors.danger.withValues(alpha: 0.04),
            ],
            icon: Icons.north_east_rounded,
            isIncome: false,
            onTap: onTapExpense,
          ),
        ),
      ],
    );
  }
}

class _FlowStatCard extends StatelessWidget {
  const _FlowStatCard({
    required this.title,
    required this.amountKurus,
    required this.changePct,
    required this.currency,
    required this.accentColor,
    required this.gradientColors,
    required this.icon,
    required this.isIncome,
    required this.onTap,
  });

  final String title;
  final int amountKurus;
  final double changePct;
  final SupportedCurrency currency;
  final Color accentColor;
  final List<Color> gradientColors;
  final IconData icon;
  final bool isIncome;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final sign = changePct >= 0 ? '+' : '';

    return FinanceCard(
      onTap: onTap,
      padding: const EdgeInsets.all(16),
      borderRadius: 22,
      glowColor: accentColor,
      borderColor: accentColor.withValues(alpha: 0.34),
      gradient: isDark
          ? LinearGradient(
              colors: [
                Color.alphaBlend(gradientColors.first, AppColors.cardDark),
                Color.alphaBlend(gradientColors.last, AppColors.cardDark),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            )
          : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: accentColor.withValues(alpha: 0.20),
                  borderRadius: BorderRadius.circular(11),
                  border: Border.all(
                    color: accentColor.withValues(alpha: 0.35),
                  ),
                ),
                child: Icon(icon, size: 17, color: accentColor),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                decoration: BoxDecoration(
                  color: accentColor.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Text(
                  '$sign${changePct.toStringAsFixed(0)}%',
                  style: TextStyle(
                    color: accentColor,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            title,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: context.textSecondary,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: 4),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              CurrencyFormatter.formatKurus(
                amountKurus,
                currency: currency,
                showDecimals: false,
              ),
              style: TextStyle(
                color: accentColor,
                fontSize: 19,
                fontWeight: FontWeight.w900,
                letterSpacing: -0.4,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Container(
            height: 3.5,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              gradient: LinearGradient(
                colors: [
                  accentColor,
                  accentColor.withValues(alpha: 0.18),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
