import 'package:finance_utils/finance_utils.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../core/widgets/category_icon_badge.dart';
import '../../../core/widgets/finance_card.dart';
import '../../../core/widgets/radial_progress_ring.dart';
import '../../../providers/finance_provider.dart';

/// Kategori bazlı bütçe kartı (animasyonlu yatay çubuk + dairesel yüzde halkası).
class CategoryBudgetCard extends StatelessWidget {
  const CategoryBudgetCard({
    super.key,
    required this.summary,
    required this.currency,
    required this.onEdit,
    required this.onDelete,
  });

  final BudgetProgressSummary summary;
  final SupportedCurrency currency;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final category = summary.category;
    final isExceeded = summary.isExceeded;
    final isWarning = summary.status == BudgetHealthStatus.warning;

    final progressColor = isExceeded
        ? AppColors.danger
        : (isWarning
            ? AppColors.warning
            : (category?.color ?? AppColors.primary));

    final remainingLabel = isExceeded
        ? '${CurrencyFormatter.formatKurus(summary.remainingKurus.abs(), currency: currency)} bütçe aşımı!'
        : '${CurrencyFormatter.formatKurus(summary.remainingKurus, currency: currency)} kaldı';

    return FinanceCard(
      onTap: onEdit,
      padding: const EdgeInsets.all(16),
      borderRadius: 22,
      glowColor: isExceeded ? AppColors.danger : category?.color,
      borderColor: isExceeded
          ? AppColors.danger.withValues(alpha: 0.52)
          : (isWarning ? AppColors.warning.withValues(alpha: 0.42) : null),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CategoryIconBadge(
                icon: category?.icon ?? Icons.category_rounded,
                color: category?.color ?? AppColors.primary,
                size: 44,
                iconSize: 21,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            category?.name ?? 'Kategori',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 15,
                                ),
                          ),
                        ),
                        if (isExceeded) ...[
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 7,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.danger.withValues(alpha: 0.20),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Text(
                              'Aşım',
                              style: TextStyle(
                                color: AppColors.danger,
                                fontSize: 10.5,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(
                      remainingLabel,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight:
                            isExceeded ? FontWeight.w700 : FontWeight.w500,
                        color: isExceeded
                            ? AppColors.danger
                            : context.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              // Mini dairesel ilerleme göstergesi
              RadialProgressRing(
                progress: summary.clampedProgress,
                size: 42,
                strokeWidth: 4,
                activeColor: progressColor,
                trackColor: progressColor.withValues(alpha: 0.16),
                centerChild: Text(
                  '%${summary.usagePercentage.toStringAsFixed(0)}',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    color: progressColor,
                  ),
                ),
              ),
              PopupMenuButton<String>(
                icon: Icon(
                  Icons.more_vert_rounded,
                  size: 20,
                  color: context.textSecondary,
                ),
                onSelected: (value) {
                  if (value == 'edit') onEdit();
                  if (value == 'delete') onDelete();
                },
                itemBuilder: (_) => const [
                  PopupMenuItem(
                    value: 'edit',
                    child: Row(
                      children: [
                        Icon(Icons.edit_rounded, size: 18),
                        SizedBox(width: 8),
                        Text('Limiti Düzenle'),
                      ],
                    ),
                  ),
                  PopupMenuItem(
                    value: 'delete',
                    child: Row(
                      children: [
                        Icon(
                          Icons.delete_outline_rounded,
                          size: 18,
                          color: AppColors.danger,
                        ),
                        SizedBox(width: 8),
                        Text(
                          'Bütçeyi Sil',
                          style: TextStyle(color: AppColors.danger),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 14),
          // Animasyonlu yatay gradient ilerleme çubuğu
          TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0, end: summary.clampedProgress),
            duration: const Duration(milliseconds: 680),
            curve: Curves.easeOutCubic,
            builder: (context, animatedProgress, _) {
              return Container(
                height: 8.5,
                decoration: BoxDecoration(
                  color: context.elevatedSurface,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: FractionallySizedBox(
                    widthFactor: animatedProgress,
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            progressColor.withValues(alpha: 0.78),
                            progressColor,
                          ],
                        ),
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: progressColor.withValues(alpha: 0.40),
                            blurRadius: 6,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Harcanan: ${CurrencyFormatter.formatKurus(summary.spentKurus, currency: currency, showDecimals: false)}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: context.textPrimary,
                        fontWeight: FontWeight.w700,
                        fontSize: 12,
                      ),
                ),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  'Limit: ${CurrencyFormatter.formatKurus(summary.budget.limitKurus, currency: currency, showDecimals: false)}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.right,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: context.textSecondary,
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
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
