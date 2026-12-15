import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/app_snackbar.dart';
import '../../core/utils/date_formatter.dart';
import '../../core/widgets/empty_state_widget.dart';
import '../../core/widgets/finance_card.dart';
import '../../core/widgets/section_header.dart';
import '../../models/transaction_model.dart';
import '../../providers/finance_provider.dart';
import '../../providers/settings_provider.dart';
import 'widgets/budget_editor_sheet.dart';
import 'widgets/budget_hero_card.dart';
import 'widgets/category_budget_card.dart';

/// Aylık ve kategori bazlı bütçe yönetimi ekranı.
class BudgetScreen extends StatefulWidget {
  const BudgetScreen({super.key});

  @override
  State<BudgetScreen> createState() => _BudgetScreenState();
}

class _BudgetScreenState extends State<BudgetScreen> {
  DateTime _selectedMonth = DateFormatter.monthStart(DateTime.now());

  void _changeMonth(int delta) {
    setState(() {
      _selectedMonth = DateTime(_selectedMonth.year, _selectedMonth.month + delta);
    });
  }

  Future<void> _openBudgetEditor({
    required bool isOverall,
    String? initialCategoryId,
    int? initialLimitKurus,
  }) async {
    final finance = context.read<FinanceProvider>();
    final currency = context.read<SettingsProvider>().currency;
    final expenseCategories = finance.categoriesByType(TransactionType.expense);

    final result = await showModalBottomSheet<({String? categoryId, int limitKurus})>(
      context: context,
      isScrollControlled: true,
      builder: (_) => BudgetEditorSheet(
        isOverall: isOverall,
        expenseCategories: expenseCategories,
        currency: currency,
        initialCategoryId: initialCategoryId,
        initialLimitKurus: initialLimitKurus,
      ),
    );

    if (result != null && mounted) {
      final saved = await finance.saveBudget(
        categoryId: result.categoryId,
        month: _selectedMonth,
        limitKurus: result.limitKurus,
      );
      if (saved && mounted) {
        AppSnackBar.showSuccess(
          context,
          isOverall
              ? 'Aylık bütçe güncellendi.'
              : 'Kategori bütçesi kaydedildi.',
        );
      }
    }
  }

  Future<void> _confirmDeleteBudget(BudgetProgressSummary summary) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Bütçeyi Sil'),
        content: Text(
          '${summary.category?.name ?? 'Bu'} bütçe limitini kaldırmak istediğinize emin misiniz?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Vazgeç'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.danger),
            child: const Text('Sil'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      await context.read<FinanceProvider>().deleteBudget(summary.budget.id);
      if (mounted) {
        AppSnackBar.showInfo(context, 'Bütçe silindi.');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final finance = context.watch<FinanceProvider>();
    final currency = context.watch<SettingsProvider>().currency;

    final overallBudget = finance.overallBudgetProgressForMonth(_selectedMonth);
    final categoryBudgets =
        finance.categoryBudgetProgressForMonth(_selectedMonth);
    final totalMonthExpense = finance.expenseKurusForMonth(_selectedMonth);

    final exceededCategories =
        categoryBudgets.where((b) => b.isExceeded).toList();
    final hasAnyExceeded =
        (overallBudget?.isExceeded ?? false) || exceededCategories.isNotEmpty;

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
                // Başlık & Ay Seçici
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Bütçe',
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

                // Bütçe Aşımı Uyarı Kartı
                if (hasAnyExceeded) ...[
                  FinanceCard(
                    padding: const EdgeInsets.all(14),
                    borderRadius: 16,
                    color: AppColors.danger.withValues(alpha: 0.14),
                    borderColor: AppColors.danger.withValues(alpha: 0.48),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: AppColors.danger.withValues(alpha: 0.22),
                            borderRadius: BorderRadius.circular(11),
                          ),
                          child: const Icon(
                            Icons.warning_amber_rounded,
                            color: AppColors.danger,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Bütçe Aşımı Uyarısı',
                                style: TextStyle(
                                  color: AppColors.danger,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 13.5,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                _buildExceedWarningText(
                                  overallBudget?.isExceeded ?? false,
                                  exceededCategories,
                                ),
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                      color: context.textPrimary,
                                      fontSize: 12.2,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                ],

                // Aylık Genel Bütçe Hero Kartı
                BudgetHeroCard(
                  summary: overallBudget,
                  totalMonthExpenseKurus: totalMonthExpense,
                  currency: currency,
                  onEditOverallBudget: () => _openBudgetEditor(
                    isOverall: true,
                    initialLimitKurus: overallBudget?.budget.limitKurus,
                  ),
                ),
                const SizedBox(height: AppConstants.sectionSpacing),

                // Kategori Bazlı Bütçeler
                SectionHeader(
                  title: 'Kategori Bütçeleri',
                  subtitle: '${categoryBudgets.length} aktif kategori limiti',
                  actionLabel: '+ Ekle',
                  onActionTap: () => _openBudgetEditor(isOverall: false),
                ),
                const SizedBox(height: 12),

                if (categoryBudgets.isEmpty)
                  EmptyStateWidget(
                    icon: Icons.pie_chart_outline_rounded,
                    title: 'Kategori bütçesi tanımlanmadı',
                    message:
                        'Market, ulaşım veya alışveriş gibi kategorilere özel harcama limitleri ekleyerek aşım uyarısı alabilirsiniz.',
                    actionLabel: 'Kategori Bütçesi Ekle',
                    onAction: () => _openBudgetEditor(isOverall: false),
                  )
                else
                  ...categoryBudgets.map(
                    (summary) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: CategoryBudgetCard(
                        summary: summary,
                        currency: currency,
                        onEdit: () => _openBudgetEditor(
                          isOverall: false,
                          initialCategoryId: summary.budget.categoryId,
                          initialLimitKurus: summary.budget.limitKurus,
                        ),
                        onDelete: () => _confirmDeleteBudget(summary),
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

  String _buildExceedWarningText(
    bool overallExceeded,
    List<BudgetProgressSummary> exceededCategories,
  ) {
    if (overallExceeded && exceededCategories.isNotEmpty) {
      return 'Aylık toplam bütçeniz ve ${exceededCategories.length} kategori limitiniz aşıldı.';
    }
    if (overallExceeded) {
      return 'Bu ayki toplam harcamanız belirlediğiniz aylık bütçeyi aştı.';
    }
    final names = exceededCategories
        .take(2)
        .map((e) => e.category?.name ?? 'Kategori')
        .join(', ');
    if (exceededCategories.length == 1) {
      return '$names kategorisinde bütçe limitinizi aştınız.';
    }
    return '$names ve toplam ${exceededCategories.length} kategoride bütçe aşımı mevcut.';
  }
}
