import 'package:finance_utils/finance_utils.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/app_page_routes.dart';
import '../../core/utils/app_snackbar.dart';
import '../../core/utils/currency_formatter.dart';
import '../../core/utils/date_formatter.dart';
import '../../core/widgets/empty_state_widget.dart';
import '../../core/widgets/finance_card.dart';
import '../../core/widgets/transaction_tile.dart';
import '../../models/category_model.dart';
import '../../models/transaction_model.dart';
import '../../providers/finance_provider.dart';
import '../../providers/settings_provider.dart';
import 'add_edit_transaction_screen.dart';
import 'transaction_detail_screen.dart';

enum _DateFilter { all, thisMonth, last7Days, lastMonth, custom }

/// Tüm gelir ve gider işlemlerini listeleme, filtreleme, düzenleme ve silme ekranı.
class TransactionsScreen extends StatefulWidget {
  const TransactionsScreen({super.key});

  @override
  State<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends State<TransactionsScreen> {
  final TextEditingController _searchController = TextEditingController();

  TransactionType? _typeFilter; // null = Tümü
  String? _categoryFilterId; // null = Tüm kategoriler
  _DateFilter _dateFilter = _DateFilter.all;
  DateTimeRange? _customRange;
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _pickCustomDateRange() async {
    final now = DateTime.now();
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(now.year - 5),
      lastDate: DateTime(now.year + 1),
      initialDateRange: _customRange ??
          DateTimeRange(
            start: now.subtract(const Duration(days: 30)),
            end: now,
          ),
      helpText: 'Tarih Aralığı Seçin',
      cancelText: 'İptal',
      saveText: 'Uygula',
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: Theme.of(context).colorScheme.copyWith(
                  primary: AppColors.primary,
                  onPrimary: Colors.white,
                ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null && mounted) {
      setState(() {
        _customRange = picked;
        _dateFilter = _DateFilter.custom;
      });
    }
  }

  List<TransactionModel> _applyFilters(
    List<TransactionModel> all,
    FinanceProvider finance,
  ) {
    final now = DateTime.now();
    final todayEnd = DateTime(now.year, now.month, now.day, 23, 59, 59);
    final query = _searchQuery.trim().toLowerCase();

    return all.where((tx) {
      if (_typeFilter != null && tx.type != _typeFilter) return false;
      if (_categoryFilterId != null && tx.categoryId != _categoryFilterId) {
        return false;
      }

      switch (_dateFilter) {
        case _DateFilter.all:
          break;
        case _DateFilter.thisMonth:
          if (tx.date.year != now.year || tx.date.month != now.month) {
            return false;
          }
          break;
        case _DateFilter.last7Days:
          final sevenDaysAgo = DateTime(now.year, now.month, now.day)
              .subtract(const Duration(days: 6));
          if (tx.date.isBefore(sevenDaysAgo) || tx.date.isAfter(todayEnd)) {
            return false;
          }
          break;
        case _DateFilter.lastMonth:
          final prev = DateFormatter.previousMonth(now);
          if (tx.date.year != prev.year || tx.date.month != prev.month) {
            return false;
          }
          break;
        case _DateFilter.custom:
          final range = _customRange;
          if (range != null) {
            final start = DateTime(
              range.start.year,
              range.start.month,
              range.start.day,
            );
            final end = DateTime(
              range.end.year,
              range.end.month,
              range.end.day,
              23,
              59,
              59,
            );
            if (tx.date.isBefore(start) || tx.date.isAfter(end)) return false;
          }
          break;
      }

      if (query.isNotEmpty) {
        final categoryName =
            finance.categoryById(tx.categoryId)?.name.toLowerCase() ?? '';
        final desc = tx.description.toLowerCase();
        if (!desc.contains(query) && !categoryName.contains(query)) {
          return false;
        }
      }

      return true;
    }).toList();
  }

  Map<DateTime, List<TransactionModel>> _groupByDay(
    List<TransactionModel> items,
  ) {
    final map = <DateTime, List<TransactionModel>>{};
    for (final tx in items) {
      final dayKey = DateTime(tx.date.year, tx.date.month, tx.date.day);
      map.putIfAbsent(dayKey, () => []).add(tx);
    }
    return map;
  }

  Future<bool> _confirmSwipeDelete(TransactionModel tx) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('İşlemi Sil'),
        content: const Text('Bu işlemi silmek istediğinize emin misiniz?'),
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
    if (result == true && mounted) {
      await context.read<FinanceProvider>().deleteTransaction(tx.id);
      if (mounted) {
        AppSnackBar.showInfo(context, 'İşlem silindi.');
      }
      return true;
    }
    return false;
  }

  void _clearAllFilters() {
    setState(() {
      _typeFilter = null;
      _categoryFilterId = null;
      _dateFilter = _DateFilter.all;
      _customRange = null;
      _searchQuery = '';
      _searchController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final finance = context.watch<FinanceProvider>();
    final currency = context.watch<SettingsProvider>().currency;

    final filtered = _applyFilters(finance.transactions, finance);
    final filteredIncome = calculateTotalIncome(
      filtered.where((t) => t.isIncome).map((t) => t.amountKurus),
    );
    final filteredExpense = calculateTotalExpense(
      filtered.where((t) => t.isExpense).map((t) => t.amountKurus),
    );

    final filterCategories = _typeFilter == null
        ? finance.categories
        : finance.categoriesByType(_typeFilter!);

    final grouped = _groupByDay(filtered);
    final sortedDays = grouped.keys.toList()..sort((a, b) => b.compareTo(a));

    final hasActiveFilters = _typeFilter != null ||
        _categoryFilterId != null ||
        _dateFilter != _DateFilter.all ||
        _searchQuery.isNotEmpty;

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
              12,
            ),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // Başlık
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'İşlemler',
                            style: Theme.of(context)
                                .textTheme
                                .headlineMedium
                                ?.copyWith(fontWeight: FontWeight.w800),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '${filtered.length} işlem listeleniyor',
                            style:
                                Theme.of(context).textTheme.bodyMedium?.copyWith(
                                      color: context.textSecondary,
                                      fontSize: 12.5,
                                    ),
                          ),
                        ],
                      ),
                    ),
                    if (hasActiveFilters)
                      TextButton.icon(
                        onPressed: _clearAllFilters,
                        icon: const Icon(Icons.filter_alt_off_rounded, size: 17),
                        label: const Text('Sıfırla'),
                        style: TextButton.styleFrom(
                          foregroundColor: AppColors.secondary,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 16),

                // Gelir / Gider Özet Kartları
                Row(
                  children: [
                    Expanded(
                      child: _SummaryMiniCard(
                        title: 'Gelir',
                        amount: CurrencyFormatter.formatKurus(
                          filteredIncome,
                          currency: currency,
                        ),
                        accentColor: AppColors.success,
                        icon: Icons.south_west_rounded,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _SummaryMiniCard(
                        title: 'Gider',
                        amount: CurrencyFormatter.formatKurus(
                          filteredExpense,
                          currency: currency,
                        ),
                        accentColor: AppColors.danger,
                        icon: Icons.north_east_rounded,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Arama Kutusu
                TextField(
                  controller: _searchController,
                  onChanged: (val) => setState(() => _searchQuery = val),
                  decoration: InputDecoration(
                    hintText: 'Açıklama veya kategori ara...',
                    prefixIcon: const Icon(Icons.search_rounded, size: 21),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.close_rounded, size: 19),
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _searchQuery = '');
                            },
                          )
                        : null,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 13,
                    ),
                  ),
                ),
                const SizedBox(height: 14),

                // Gelir / Gider Filtre Çipleri
                Row(
                  children: [
                    _FilterPill(
                      label: 'Tümü',
                      selected: _typeFilter == null,
                      onTap: () => setState(() {
                        _typeFilter = null;
                        _categoryFilterId = null;
                      }),
                    ),
                    const SizedBox(width: 8),
                    _FilterPill(
                      label: 'Gelir',
                      selected: _typeFilter == TransactionType.income,
                      activeColor: AppColors.success,
                      onTap: () => setState(() {
                        _typeFilter = TransactionType.income;
                        _categoryFilterId = null;
                      }),
                    ),
                    const SizedBox(width: 8),
                    _FilterPill(
                      label: 'Gider',
                      selected: _typeFilter == TransactionType.expense,
                      activeColor: AppColors.danger,
                      onTap: () => setState(() {
                        _typeFilter = TransactionType.expense;
                        _categoryFilterId = null;
                      }),
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                // Tarih Filtreleri
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _FilterPill(
                        label: 'Tüm Tarihler',
                        selected: _dateFilter == _DateFilter.all,
                        onTap: () =>
                            setState(() => _dateFilter = _DateFilter.all),
                      ),
                      const SizedBox(width: 8),
                      _FilterPill(
                        label: 'Bu Ay',
                        selected: _dateFilter == _DateFilter.thisMonth,
                        onTap: () =>
                            setState(() => _dateFilter = _DateFilter.thisMonth),
                      ),
                      const SizedBox(width: 8),
                      _FilterPill(
                        label: 'Son 7 Gün',
                        selected: _dateFilter == _DateFilter.last7Days,
                        onTap: () =>
                            setState(() => _dateFilter = _DateFilter.last7Days),
                      ),
                      const SizedBox(width: 8),
                      _FilterPill(
                        label: 'Geçen Ay',
                        selected: _dateFilter == _DateFilter.lastMonth,
                        onTap: () =>
                            setState(() => _dateFilter = _DateFilter.lastMonth),
                      ),
                      const SizedBox(width: 8),
                      _FilterPill(
                        label: _dateFilter == _DateFilter.custom &&
                                _customRange != null
                            ? '${DateFormatter.formatShortDate(_customRange!.start)} - ${DateFormatter.formatShortDate(_customRange!.end)}'
                            : 'Özel Tarih',
                        icon: Icons.date_range_rounded,
                        selected: _dateFilter == _DateFilter.custom,
                        onTap: _pickCustomDateRange,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),

                // Kategori Filtreleri
                SizedBox(
                  height: 36,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: filterCategories.length + 1,
                    separatorBuilder: (_, _) => const SizedBox(width: 8),
                    itemBuilder: (context, index) {
                      if (index == 0) {
                        return _CategoryChip(
                          label: 'Tüm Kategoriler',
                          selected: _categoryFilterId == null,
                          color: AppColors.primary,
                          onTap: () => setState(() => _categoryFilterId = null),
                        );
                      }
                      final CategoryModel cat = filterCategories[index - 1];
                      return _CategoryChip(
                        label: cat.name,
                        icon: cat.icon,
                        selected: _categoryFilterId == cat.id,
                        color: cat.color,
                        onTap: () {
                          setState(() {
                            _categoryFilterId =
                                _categoryFilterId == cat.id ? null : cat.id;
                          });
                        },
                      );
                    },
                  ),
                ),
                const SizedBox(height: 14),
              ]),
            ),
          ),

          // İşlem Listesi veya Boş Durum
          if (filtered.isEmpty)
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(
                AppConstants.pageHorizontalPadding,
                8,
                AppConstants.pageHorizontalPadding,
                120,
              ),
              sliver: SliverToBoxAdapter(
                child: EmptyStateWidget(
                  icon: Icons.receipt_long_outlined,
                  title: hasActiveFilters
                      ? 'Filtreye uygun işlem yok'
                      : 'Henüz kayıtlı işlem bulunmuyor',
                  message: hasActiveFilters
                      ? 'Farklı bir tarih aralığı, tür veya kategori seçerek tekrar deneyin.'
                      : 'Gelir ve giderlerinizi kaydetmeye başlayarak tüm hareketlerinizi burada takip edin.',
                  actionLabel:
                      hasActiveFilters ? 'Filtreleri Temizle' : 'Yeni İşlem Ekle',
                  onAction: hasActiveFilters
                      ? _clearAllFilters
                      : () {
                          Navigator.of(context).push(
                            AppPageRoutes.slideUpModal<void>(
                              const AddEditTransactionScreen(),
                            ),
                          );
                        },
                ),
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(
                AppConstants.pageHorizontalPadding,
                0,
                AppConstants.pageHorizontalPadding,
                120,
              ),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final day = sortedDays[index];
                    final dayItems = grouped[day]!;
                    final dayIncome = calculateTotalIncome(
                      dayItems
                          .where((t) => t.isIncome)
                          .map((t) => t.amountKurus),
                    );
                    final dayExpense = calculateTotalExpense(
                      dayItems
                          .where((t) => t.isExpense)
                          .map((t) => t.amountKurus),
                    );
                    final dayNet = calculateNetBalance(
                      totalIncomeKurus: dayIncome,
                      totalExpenseKurus: dayExpense,
                    );
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 12, bottom: 8),
                          child: Row(
                            children: [
                              Text(
                                DateFormatter.formatGroupHeader(day),
                                style: Theme.of(context)
                                    .textTheme
                                    .labelLarge
                                    ?.copyWith(
                                      color: context.textSecondary,
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 0.2,
                                    ),
                              ),
                              const Spacer(),
                              Text(
                                CurrencyFormatter.formatKurus(
                                  dayNet,
                                  currency: currency,
                                  showSign: true,
                                  showDecimals: false,
                                ),
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: dayNet >= 0
                                      ? AppColors.success
                                      : AppColors.danger,
                                ),
                              ),
                            ],
                          ),
                        ),
                        ...dayItems.map(
                          (tx) => Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Dismissible(
                              key: ValueKey(tx.id),
                              direction: DismissDirection.endToStart,
                              confirmDismiss: (_) => _confirmSwipeDelete(tx),
                              background: Container(
                                alignment: Alignment.centerRight,
                                padding: const EdgeInsets.only(right: 22),
                                decoration: BoxDecoration(
                                  color:
                                      AppColors.danger.withValues(alpha: 0.22),
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color:
                                        AppColors.danger.withValues(alpha: 0.4),
                                  ),
                                ),
                                child: const Icon(
                                  Icons.delete_outline_rounded,
                                  color: AppColors.danger,
                                ),
                              ),
                              child: TransactionTile(
                                transaction: tx,
                                category: finance.categoryById(tx.categoryId),
                                currency: currency,
                                showDate: false,
                                onTap: () {
                                  Navigator.of(context).push(
                                    AppPageRoutes.fadeSlide<void>(
                                      TransactionDetailScreen(
                                        transactionId: tx.id,
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                  childCount: sortedDays.length,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _SummaryMiniCard extends StatelessWidget {
  const _SummaryMiniCard({
    required this.title,
    required this.amount,
    required this.accentColor,
    required this.icon,
  });

  final String title;
  final String amount;
  final Color accentColor;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    return FinanceCard(
      padding: const EdgeInsets.all(15),
      borderRadius: 20,
      glowColor: accentColor,
      borderColor: accentColor.withValues(alpha: 0.34),
      gradient: isDark
          ? LinearGradient(
              colors: [
                Color.alphaBlend(
                  accentColor.withValues(alpha: 0.16),
                  AppColors.cardDark,
                ),
                Color.alphaBlend(
                  accentColor.withValues(alpha: 0.04),
                  AppColors.cardDark,
                ),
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
                padding: const EdgeInsets.all(7),
                decoration: BoxDecoration(
                  color: accentColor.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: accentColor.withValues(alpha: 0.32),
                  ),
                ),
                child: Icon(icon, size: 15, color: accentColor),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: context.textSecondary,
                        fontWeight: FontWeight.w700,
                        fontSize: 12.5,
                      ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 11),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              amount,
              style: TextStyle(
                color: accentColor,
                fontSize: 18.5,
                fontWeight: FontWeight.w900,
                letterSpacing: -0.4,
              ),
            ),
          ),
          const SizedBox(height: 7),
          Container(
            height: 3,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              gradient: LinearGradient(
                colors: [
                  accentColor,
                  accentColor.withValues(alpha: 0.15),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterPill extends StatelessWidget {
  const _FilterPill({
    required this.label,
    required this.selected,
    required this.onTap,
    this.activeColor = AppColors.primary,
    this.icon,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final Color activeColor;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? activeColor : context.cardSurface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected ? activeColor : context.subtleBorder,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(
                icon,
                size: 14,
                color: selected ? Colors.white : context.textSecondary,
              ),
              const SizedBox(width: 5),
            ],
            Text(
              label,
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: selected ? Colors.white : context.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({
    required this.label,
    required this.selected,
    required this.color,
    required this.onTap,
    this.icon,
  });

  final String label;
  final bool selected;
  final Color color;
  final VoidCallback onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: selected
              ? color.withValues(alpha: 0.22)
              : context.cardSurface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? color : context.subtleBorder,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 15, color: selected ? color : context.textSecondary),
              const SizedBox(width: 6),
            ],
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                color: selected ? color : context.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
