import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/app_page_routes.dart';
import '../../core/utils/app_snackbar.dart';
import '../../core/utils/date_formatter.dart';
import '../../core/widgets/empty_state_widget.dart';
import '../../core/widgets/finance_card.dart';
import '../../core/widgets/section_header.dart';
import '../../core/widgets/transaction_tile.dart';
import '../../models/transaction_model.dart';
import '../../providers/finance_provider.dart';
import '../../providers/settings_provider.dart';
import '../transactions/add_edit_transaction_screen.dart';
import '../transactions/transaction_detail_screen.dart';
import 'widgets/balance_hero_card.dart';
import 'widgets/category_breakdown_section.dart';
import 'widgets/income_expense_cards.dart';
import 'widgets/monthly_spending_chart.dart';
import 'widgets/quick_action_bar.dart';

/// Finans360 Ana Sayfa (Dashboard) ekranı.
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({
    super.key,
    required this.onNavigateToTab,
  });

  final ValueChanged<int> onNavigateToTab;

  void _openAddTransaction(BuildContext context, TransactionType type) {
    Navigator.of(context).push(
      AppPageRoutes.slideUpModal<void>(
        AddEditTransactionScreen(initialType: type),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final finance = context.watch<FinanceProvider>();
    final settings = context.watch<SettingsProvider>();
    final now = DateTime.now();

    if (finance.isLoading && !finance.isInitialized) {
      return const LoadingStateWidget();
    }

    final recentTransactions = finance.transactions.take(5).toList();
    final monthlySeries = finance.monthlyCashflowSeries(monthCount: 6);
    final currentMonthBreakdown = finance.expenseBreakdownForMonth(now);
    final currentMonthIncome = finance.incomeKurusForMonth(now);
    final currentMonthExpense = finance.expenseKurusForMonth(now);
    final currentMonthNet = finance.netSavingsForMonth(now);
    final incomeChangePct = finance.incomeChangeVsPreviousMonth(now);
    final expenseChangePct = finance.expenseChangeVsPreviousMonth(now);

    final greeting = DateFormatter.greetingForHour(now.hour);
    final initials = _extractInitials(settings.userName);

    return RefreshIndicator(
      color: AppColors.primary,
      onRefresh: finance.initialize,
      child: CustomScrollView(
        physics: const AlwaysScrollableScrollPhysics(
          parent: BouncingScrollPhysics(),
        ),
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
                // 1) Kullanıcıya Özel Karşılama Üst Çubuğu
                Row(
                  children: [
                    GestureDetector(
                      onTap: () => onNavigateToTab(4),
                      child: Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          gradient: AppColors.heroGradient,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primary.withValues(alpha: 0.34),
                              blurRadius: 14,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Text(
                            initials,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                              fontSize: 17,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '$greeting,',
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  color: context.textSecondary,
                                  fontSize: 12.5,
                                ),
                          ),
                          Text(
                            settings.userName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(fontWeight: FontWeight.w800),
                          ),
                        ],
                      ),
                    ),
                    _HeaderIconButton(
                      icon: Icons.pie_chart_outline_rounded,
                      tooltip: 'Raporlar',
                      onTap: () => onNavigateToTab(3),
                    ),
                    const SizedBox(width: 8),
                    _HeaderIconButton(
                      icon: Icons.settings_outlined,
                      tooltip: 'Ayarlar',
                      onTap: () => onNavigateToTab(4),
                    ),
                  ],
                ),

                // Hata durumu banner'ı (varsa)
                if (finance.errorMessage != null) ...[
                  const SizedBox(height: 14),
                  ErrorStateWidget(
                    message: finance.errorMessage!,
                    onRetry: finance.initialize,
                  ),
                ],

                // Demo veri bilgilendirme şeridi (yalnızca demo verisi aktifse)
                if (finance.hasDemoData) ...[
                  const SizedBox(height: 14),
                  FinanceCard(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                    borderRadius: 16,
                    glowColor: AppColors.turquoise,
                    borderColor: AppColors.turquoise.withValues(alpha: 0.35),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.auto_awesome_rounded,
                          size: 18,
                          color: AppColors.turquoise,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Örnek demo verileri aktif.',
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  fontSize: 12.5,
                                  color: context.textPrimary,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ),
                        TextButton(
                          onPressed: () async {
                            await finance.clearDemoData();
                            if (context.mounted) {
                              AppSnackBar.showInfo(
                                context,
                                'Demo verileri temizlendi.',
                              );
                            }
                          },
                          style: TextButton.styleFrom(
                            foregroundColor: AppColors.danger,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: const Text(
                            'Temizle',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],

                const SizedBox(height: 18),

                // 2) Büyük, Modern, Gradientli Ana Bakiye Kartı
                BalanceHeroCard(
                  totalBalanceKurus: finance.totalBalanceKurus,
                  totalIncomeKurus: finance.totalIncomeKurus,
                  totalExpenseKurus: finance.totalExpenseKurus,
                  savingsRate: finance.overallSavingsRate,
                  monthlyNetKurus: currentMonthNet,
                  currency: settings.currency,
                ),
                const SizedBox(height: 14),

                // 3) Farklı Renklerle Ayırt Edilen Aylık Gelir & Gider Kartları
                IncomeExpenseCards(
                  monthIncomeKurus: currentMonthIncome,
                  monthExpenseKurus: currentMonthExpense,
                  incomeChangePct: incomeChangePct,
                  expenseChangePct: expenseChangePct,
                  currency: settings.currency,
                  onTapIncome: () => onNavigateToTab(1),
                  onTapExpense: () => onNavigateToTab(1),
                ),
                const SizedBox(height: 14),

                // 4) Hızlı Gelir / Gider Ekleme Butonları
                QuickActionBar(
                  onAddIncome: () =>
                      _openAddTransaction(context, TransactionType.income),
                  onAddExpense: () =>
                      _openAddTransaction(context, TransactionType.expense),
                ),
                const SizedBox(height: AppConstants.sectionSpacing),

                // 5) Aylık Harcama Grafiği
                MonthlySpendingChart(
                  series: monthlySeries,
                  currency: settings.currency,
                ),
                const SizedBox(height: AppConstants.sectionSpacing),

                // 6) Kategori Bazlı Gider Dağılımı
                SectionHeader(
                  title: 'Kategori Dağılımı',
                  subtitle: DateFormatter.formatMonthYear(now),
                  actionLabel: 'Raporlar',
                  onActionTap: () => onNavigateToTab(3),
                ),
                const SizedBox(height: 12),
                CategoryBreakdownSection(
                  breakdown: currentMonthBreakdown,
                  totalExpenseKurus: currentMonthExpense,
                  currency: settings.currency,
                  onSeeReports: () => onNavigateToTab(3),
                ),
                const SizedBox(height: AppConstants.sectionSpacing),

                // 7) Son İşlemler
                SectionHeader(
                  title: 'Son İşlemler',
                  actionLabel: 'Tümünü Gör',
                  onActionTap: () => onNavigateToTab(1),
                ),
                const SizedBox(height: 12),
                if (recentTransactions.isEmpty)
                  EmptyStateWidget(
                    icon: Icons.account_balance_wallet_outlined,
                    title: 'Henüz işlem eklenmedi',
                    message:
                        'İlk gelir veya gider işleminizi ekleyerek bütçenizi takip etmeye başlayın.',
                    actionLabel: 'İlk İşlemi Ekle',
                    onAction: () =>
                        _openAddTransaction(context, TransactionType.expense),
                    secondaryLabel: 'Örnek Demo Verisi Yükle',
                    onSecondaryAction: () async {
                      await finance.loadDemoData();
                      if (context.mounted) {
                        AppSnackBar.showSuccess(
                          context,
                          'Örnek demo verileri yüklendi.',
                        );
                      }
                    },
                  )
                else
                  ...recentTransactions.map(
                    (tx) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: TransactionTile(
                        transaction: tx,
                        category: finance.categoryById(tx.categoryId),
                        currency: settings.currency,
                        onTap: () {
                          Navigator.of(context).push(
                            AppPageRoutes.fadeSlide<void>(
                              TransactionDetailScreen(transactionId: tx.id),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  String _extractInitials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return 'F';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }
}

class _HeaderIconButton extends StatelessWidget {
  const _HeaderIconButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: context.cardSurface,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14),
          child: Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: context.subtleBorder),
            ),
            child: Icon(icon, size: 20, color: context.textPrimary),
          ),
        ),
      ),
    );
  }
}
