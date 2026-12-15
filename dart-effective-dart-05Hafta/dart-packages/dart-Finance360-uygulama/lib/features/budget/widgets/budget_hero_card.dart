import 'package:finance_utils/finance_utils.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/utils/currency_formatter.dart';
import '../../../core/widgets/radial_progress_ring.dart';
import '../../../providers/finance_provider.dart';

/// Aylık genel bütçe durumunu hem dairesel halka hem de yatay ilerleme
/// göstergesiyle sunan premium gradient hero kartı.
class BudgetHeroCard extends StatelessWidget {
  const BudgetHeroCard({
    super.key,
    required this.summary,
    required this.totalMonthExpenseKurus,
    required this.currency,
    required this.onEditOverallBudget,
  });

  final BudgetProgressSummary? summary;
  final int totalMonthExpenseKurus;
  final SupportedCurrency currency;
  final VoidCallback onEditOverallBudget;

  @override
  Widget build(BuildContext context) {
    final isExceeded = summary?.isExceeded ?? false;
    final gradient = isExceeded
        ? const LinearGradient(
            colors: [Color(0xFFC93152), Color(0xFFFF647C)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          )
        : const LinearGradient(
            colors: [Color(0xFF6C5CE7), Color(0xFF4783F5), Color(0xFF1FC6D5)],
            stops: [0.0, 0.58, 1.0],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          );

    final percentage = summary?.usagePercentage ?? 0.0;
    final clampedProgress = summary?.clampedProgress ?? 0.0;
    final limitKurus = summary?.budget.limitKurus ?? 0;
    final spentKurus = summary?.spentKurus ?? totalMonthExpenseKurus;
    final remainingKurus = summary?.remainingKurus ?? 0;

    final ringActiveColor = isExceeded
        ? Colors.white
        : (summary?.status == BudgetHealthStatus.warning
            ? const Color(0xFFFFD166)
            : const Color(0xFF48F0A8));

    return Container(
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.22),
          width: 1.1,
        ),
        boxShadow: [
          BoxShadow(
            color: (isExceeded ? AppColors.danger : AppColors.primary)
                .withValues(alpha: 0.38),
            blurRadius: 28,
            spreadRadius: -4,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: summary == null
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.18),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(
                          Icons.track_changes_rounded,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          'Aylık Bütçe Belirlenmedi',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Bu ay şu ana kadar ${CurrencyFormatter.formatKurus(totalMonthExpenseKurus, currency: currency)} harcama yaptınız. Harcamalarınızı kontrol altında tutmak için aylık bütçe hedefi belirleyin.',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.90),
                      fontSize: 13.5,
                      height: 1.48,
                    ),
                  ),
                  const SizedBox(height: 18),
                  ElevatedButton.icon(
                    onPressed: onEditOverallBudget,
                    icon: const Icon(Icons.add_rounded),
                    label: const Text('Aylık Bütçe Belirle'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                ],
              )
            : Column(
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.18),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                isExceeded
                                    ? Icons.warning_amber_rounded
                                    : Icons.verified_outlined,
                                color: Colors.white,
                                size: 14,
                              ),
                              const SizedBox(width: 5),
                              Flexible(
                                child: Text(
                                  _statusLabel(summary!.status),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      InkWell(
                        onTap: onEditOverallBudget,
                        borderRadius: BorderRadius.circular(12),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.18),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.edit_rounded,
                                color: Colors.white,
                                size: 14,
                              ),
                              SizedBox(width: 4),
                              Text(
                                'Düzenle',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),

                  // Dairesel ilerleme halkası (animasyonlu)
                  RadialProgressRing(
                    progress: clampedProgress,
                    size: 158,
                    strokeWidth: 11,
                    activeColor: ringActiveColor,
                    secondaryColor: Colors.white,
                    trackColor: Colors.white.withValues(alpha: 0.22),
                    showTicks: true,
                    centerChild: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '%${percentage.toStringAsFixed(0)}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 34,
                            fontWeight: FontWeight.w900,
                            letterSpacing: -1.2,
                            height: 1.0,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          isExceeded ? 'LİMİT AŞILDI' : 'KULLANILDI',
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.86),
                            fontSize: 10.5,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.0,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),

                  // Animasyonlu yatay ilerleme çubuğu
                  TweenAnimationBuilder<double>(
                    tween: Tween<double>(begin: 0, end: clampedProgress),
                    duration: const Duration(milliseconds: 700),
                    curve: Curves.easeOutCubic,
                    builder: (_, animatedVal, _) => ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: animatedVal,
                        minHeight: 8,
                        backgroundColor: Colors.black.withValues(alpha: 0.24),
                        valueColor: AlwaysStoppedAnimation<Color>(
                          ringActiveColor,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),

                  // Harcanan / Bütçe / Kalan özet şeridi
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0E1630).withValues(alpha: 0.28),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.14),
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: _BudgetMetric(
                            label: 'HARCANAN',
                            value: CurrencyFormatter.formatKurus(
                              spentKurus,
                              currency: currency,
                              showDecimals: false,
                            ),
                          ),
                        ),
                        Expanded(
                          child: _BudgetMetric(
                            label: 'BÜTÇE',
                            value: CurrencyFormatter.formatKurus(
                              limitKurus,
                              currency: currency,
                              showDecimals: false,
                            ),
                            alignCenter: true,
                          ),
                        ),
                        Expanded(
                          child: _BudgetMetric(
                            label: isExceeded ? 'AŞIM' : 'KALAN',
                            value: CurrencyFormatter.formatKurus(
                              remainingKurus.abs(),
                              currency: currency,
                              showDecimals: false,
                            ),
                            alignEnd: true,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  String _statusLabel(BudgetHealthStatus status) {
    return switch (status) {
      BudgetHealthStatus.safe => 'Kontrol Altında',
      BudgetHealthStatus.warning => 'Limite Yaklaşılıyor',
      BudgetHealthStatus.exceeded => 'Bütçe Aşıldı',
    };
  }
}

class _BudgetMetric extends StatelessWidget {
  const _BudgetMetric({
    required this.label,
    required this.value,
    this.alignCenter = false,
    this.alignEnd = false,
  });

  final String label;
  final String value;
  final bool alignCenter;
  final bool alignEnd;

  @override
  Widget build(BuildContext context) {
    final alignment = alignEnd
        ? CrossAxisAlignment.end
        : (alignCenter ? CrossAxisAlignment.center : CrossAxisAlignment.start);
    return Column(
      crossAxisAlignment: alignment,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.78),
            fontSize: 10,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.7,
          ),
        ),
        const SizedBox(height: 4),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14.5,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ],
    );
  }
}
