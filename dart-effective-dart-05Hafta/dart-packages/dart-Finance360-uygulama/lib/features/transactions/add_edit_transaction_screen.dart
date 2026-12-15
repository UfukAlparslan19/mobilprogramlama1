import 'package:finance_utils/finance_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/app_snackbar.dart';
import '../../core/utils/date_formatter.dart';
import '../../core/widgets/category_icon_badge.dart';
import '../../core/widgets/finance_card.dart';
import '../../models/category_model.dart';
import '../../models/transaction_model.dart';
import '../../providers/finance_provider.dart';
import '../../providers/settings_provider.dart';

/// Premium görünümlü gelir ve gider işlemi ekleme / düzenleme ekranı.
class AddEditTransactionScreen extends StatefulWidget {
  const AddEditTransactionScreen({
    super.key,
    this.initialType = TransactionType.expense,
    this.existingTransaction,
  });

  final TransactionType initialType;
  final TransactionModel? existingTransaction;

  bool get isEditing => existingTransaction != null;

  @override
  State<AddEditTransactionScreen> createState() =>
      _AddEditTransactionScreenState();
}

class _AddEditTransactionScreenState extends State<AddEditTransactionScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _amountController;
  late final TextEditingController _descriptionController;

  late TransactionType _selectedType;
  late DateTime _selectedDate;
  String? _selectedCategoryId;
  bool _isSaving = false;

  static const List<int> _quickAmountsTl = [100, 250, 500, 1000];

  @override
  void initState() {
    super.initState();
    final existing = widget.existingTransaction;
    _selectedType = existing?.type ?? widget.initialType;
    _selectedDate = existing?.date ?? DateTime.now();
    _selectedCategoryId = existing?.categoryId;
    _amountController = TextEditingController(
      text: existing != null ? formatKurusForInput(existing.amountKurus) : '',
    );
    _descriptionController = TextEditingController(
      text: existing?.description ?? '',
    );
  }

  @override
  void dispose() {
    _amountController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _onTypeChanged(TransactionType newType, List<CategoryModel> categories) {
    if (_selectedType == newType) return;
    HapticFeedback.selectionClick();
    setState(() {
      _selectedType = newType;
      final validIds = categories.map((c) => c.id).toSet();
      if (_selectedCategoryId == null ||
          !validIds.contains(_selectedCategoryId)) {
        _selectedCategoryId = categories.isNotEmpty ? categories.first.id : null;
      }
    });
  }

  void _addQuickAmount(int tlAmount) {
    HapticFeedback.lightImpact();
    final currentKurus = parseAmountToKurus(_amountController.text) ?? 0;
    final nextKurus = currentKurus + (tlAmount * 100);
    _amountController.text = formatKurusForInput(nextKurus);
    _amountController.selection = TextSelection.fromPosition(
      TextPosition(offset: _amountController.text.length),
    );
  }

  void _setQuickDate(int daysAgo) {
    HapticFeedback.selectionClick();
    final now = DateTime.now();
    setState(() {
      _selectedDate = DateTime(
        now.year,
        now.month,
        now.day,
        now.hour,
        now.minute,
      ).subtract(Duration(days: daysAgo));
    });
  }

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(now.year - 5),
      lastDate: DateTime(now.year + 1),
      helpText: 'İşlem Tarihi Seçin',
      cancelText: 'İptal',
      confirmText: 'Seç',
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
        _selectedDate = DateTime(
          picked.year,
          picked.month,
          picked.day,
          _selectedDate.hour,
          _selectedDate.minute,
        );
      });
    }
  }

  Future<void> _submit(List<CategoryModel> availableCategories) async {
    if (!_formKey.currentState!.validate()) return;

    final amountKurus = parseAmountToKurus(_amountController.text);
    if (amountKurus == null || !validatePositiveKurus(amountKurus)) {
      AppSnackBar.showError(
        context,
        'Lütfen sıfırdan büyük geçerli bir tutar girin.',
      );
      return;
    }

    final categoryId = _selectedCategoryId ??
        (availableCategories.isNotEmpty ? availableCategories.first.id : null);
    if (categoryId == null) {
      AppSnackBar.showError(context, 'Lütfen bir kategori seçin.');
      return;
    }

    setState(() => _isSaving = true);
    final financeProvider = context.read<FinanceProvider>();
    bool success;

    if (widget.isEditing) {
      final updated = widget.existingTransaction!.copyWith(
        type: _selectedType,
        amountKurus: amountKurus,
        categoryId: categoryId,
        date: _selectedDate,
        description: _descriptionController.text.trim(),
      );
      success = await financeProvider.updateTransaction(updated);
    } else {
      success = await financeProvider.addTransaction(
        type: _selectedType,
        amountKurus: amountKurus,
        categoryId: categoryId,
        date: _selectedDate,
        description: _descriptionController.text.trim(),
      );
    }

    if (!mounted) return;
    setState(() => _isSaving = false);

    if (success) {
      HapticFeedback.mediumImpact();
      Navigator.of(context).pop(true);
      AppSnackBar.showSuccess(
        context,
        widget.isEditing
            ? 'İşlem başarıyla güncellendi.'
            : '${_selectedType.label} işlemi kaydedildi.',
      );
    } else {
      AppSnackBar.showError(
        context,
        financeProvider.errorMessage ?? 'İşlem kaydedilirken hata oluştu.',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final finance = context.watch<FinanceProvider>();
    final currency = context.watch<SettingsProvider>().currency;
    final availableCategories = finance.categoriesByType(_selectedType);
    final now = DateTime.now();

    final effectiveCategoryId =
        availableCategories.any((c) => c.id == _selectedCategoryId)
            ? _selectedCategoryId
            : (availableCategories.isNotEmpty
                ? availableCategories.first.id
                : null);

    final isIncome = _selectedType == TransactionType.income;
    final accentColor = isIncome ? AppColors.success : AppColors.danger;
    final isToday = _isSameDay(_selectedDate, now);
    final isYesterday =
        _isSameDay(_selectedDate, now.subtract(const Duration(days: 1)));

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isEditing ? 'İşlemi Düzenle' : 'Yeni İşlem Ekle'),
        leading: IconButton(
          icon: const Icon(Icons.close_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Stack(
        children: [
          // Üst bölümde seçili işlem türüne göre yumuşak ambient parlama
          Positioned(
            top: -120,
            left: -40,
            right: -40,
            child: IgnorePointer(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 350),
                height: 240,
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    colors: [
                      accentColor.withValues(alpha: 0.16),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ),
          SafeArea(
            child: Form(
              key: _formKey,
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  AppConstants.pageHorizontalPadding,
                  8,
                  AppConstants.pageHorizontalPadding,
                  32,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // 1) Gelir / Gider Tür Seçici
                    _TypeSegmentToggle(
                      selected: _selectedType,
                      onChanged: (type) => _onTypeChanged(
                        type,
                        finance.categoriesByType(type),
                      ),
                    ),
                    const SizedBox(height: 18),

                    // 2) Premium Tutar Giriş Kartı
                    FinanceCard(
                      padding: const EdgeInsets.all(20),
                      borderRadius: 24,
                      glowColor: accentColor,
                      borderColor: accentColor.withValues(alpha: 0.42),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                isIncome ? 'GELİR TUTARI' : 'GİDER TUTARI',
                                style: TextStyle(
                                  color: context.textSecondary,
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 1.0,
                                ),
                              ),
                              const Spacer(),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: accentColor.withValues(alpha: 0.16),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  '${currency.name} (${currency.symbol})',
                                  style: TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w700,
                                    color: accentColor,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          TextFormField(
                            controller: _amountController,
                            onChanged: (_) => setState(() {}),
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'[0-9.,]'),
                              ),
                            ],
                            style: TextStyle(
                              fontSize: 36,
                              fontWeight: FontWeight.w900,
                              color: accentColor,
                              letterSpacing: -1.0,
                            ),
                            decoration: InputDecoration(
                              hintText: '0,00',
                              hintStyle: TextStyle(
                                fontSize: 36,
                                fontWeight: FontWeight.w700,
                                color: context.textSecondary
                                    .withValues(alpha: 0.35),
                              ),
                              suffixText: currency.symbol,
                              suffixStyle: TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.w800,
                                color: accentColor,
                              ),
                              filled: false,
                              border: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              errorBorder: InputBorder.none,
                              focusedErrorBorder: InputBorder.none,
                              contentPadding: EdgeInsets.zero,
                              errorStyle: const TextStyle(
                                color: AppColors.danger,
                                fontSize: 12.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            validator: (value) => validateAmountInput(value),
                          ),
                          const SizedBox(height: 14),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              ..._quickAmountsTl.map(
                                (tl) => _QuickAmountChip(
                                  label: '+$tl ${currency.symbol}',
                                  accentColor: accentColor,
                                  onTap: () => _addQuickAmount(tl),
                                ),
                              ),
                              if (_amountController.text.isNotEmpty)
                                _QuickAmountChip(
                                  label: 'Temizle',
                                  accentColor: context.textSecondary,
                                  onTap: () => setState(
                                    () => _amountController.clear(),
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 22),

                    // 3) Kategori Seçimi
                    Row(
                      children: [
                        Text(
                          'Kategori Seçin',
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w800,
                                  ),
                        ),
                        const Spacer(),
                        Text(
                          '${availableCategories.length} seçenek',
                          style: Theme.of(context).textTheme.labelSmall,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: availableCategories.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        mainAxisSpacing: 10,
                        crossAxisSpacing: 10,
                        mainAxisExtent: 98,
                      ),
                      itemBuilder: (context, index) {
                        final category = availableCategories[index];
                        final isSelected = category.id == effectiveCategoryId;
                        return _CategorySelectTile(
                          category: category,
                          isSelected: isSelected,
                          onTap: () {
                            HapticFeedback.selectionClick();
                            setState(() => _selectedCategoryId = category.id);
                          },
                        );
                      },
                    ),
                    const SizedBox(height: 22),

                    // 4) Tarih Seçimi (Bugün / Dün / Takvim)
                    Text(
                      'İşlem Tarihi',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: _QuickDatePill(
                            label: 'Bugün',
                            selected: isToday,
                            onTap: () => _setQuickDate(0),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _QuickDatePill(
                            label: 'Dün',
                            selected: isYesterday,
                            onTap: () => _setQuickDate(1),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _QuickDatePill(
                            label: 'Takvim',
                            icon: Icons.calendar_today_rounded,
                            selected: !isToday && !isYesterday,
                            onTap: _pickDate,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    FinanceCard(
                      onTap: _pickDate,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      borderRadius: 18,
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: AppColors.primary.withValues(alpha: 0.16),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.event_rounded,
                              color: AppColors.primary,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  DateFormatter.formatDayMonthYear(
                                    _selectedDate,
                                  ),
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyLarge
                                      ?.copyWith(fontWeight: FontWeight.w700),
                                ),
                                Text(
                                  'Farklı tarih seçmek için dokunun',
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelSmall
                                      ?.copyWith(color: context.textSecondary),
                                ),
                              ],
                            ),
                          ),
                          Icon(
                            Icons.chevron_right_rounded,
                            color: context.textSecondary,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 22),

                    // 5) Açıklama
                    Text(
                      'Açıklama',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      controller: _descriptionController,
                      maxLength: 120,
                      textCapitalization: TextCapitalization.sentences,
                      decoration: const InputDecoration(
                        hintText:
                            'Örn: Haftalık market alışverişi, kira ödemesi...',
                        prefixIcon: Icon(Icons.notes_rounded),
                      ),
                      validator: (value) => validateDescription(value),
                    ),
                    const SizedBox(height: 24),

                    // 6) Kaydet Butonu
                    Container(
                      decoration: BoxDecoration(
                        gradient: isIncome
                            ? AppColors.incomeGradient
                            : AppColors.heroGradient,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color:
                                (isIncome ? AppColors.success : AppColors.primary)
                                    .withValues(alpha: 0.42),
                            blurRadius: 22,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: ElevatedButton.icon(
                        onPressed: _isSaving
                            ? null
                            : () => _submit(availableCategories),
                        icon: _isSaving
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.4,
                                  color: Colors.white,
                                ),
                              )
                            : const Icon(
                                Icons.check_circle_outline_rounded,
                                color: Colors.white,
                              ),
                        label: Text(
                          widget.isEditing
                              ? 'Değişiklikleri Kaydet'
                              : '${_selectedType.label} İşlemini Kaydet',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          padding: const EdgeInsets.symmetric(vertical: 17),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickAmountChip extends StatelessWidget {
  const _QuickAmountChip({
    required this.label,
    required this.accentColor,
    required this.onTap,
  });

  final String label;
  final Color accentColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: accentColor.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: accentColor.withValues(alpha: 0.28)),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: accentColor,
            ),
          ),
        ),
      ),
    );
  }
}

class _QuickDatePill extends StatelessWidget {
  const _QuickDatePill({
    required this.label,
    required this.selected,
    required this.onTap,
    this.icon,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          gradient: selected ? AppColors.primaryGradient : null,
          color: selected ? null : context.cardSurface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected ? Colors.transparent : context.subtleBorder,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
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
                fontWeight: FontWeight.w700,
                color: selected ? Colors.white : context.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TypeSegmentToggle extends StatelessWidget {
  const _TypeSegmentToggle({
    required this.selected,
    required this.onChanged,
  });

  final TransactionType selected;
  final ValueChanged<TransactionType> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: context.cardSurface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: context.subtleBorder),
      ),
      child: Row(
        children: [
          Expanded(
            child: _SegmentButton(
              label: 'Gider',
              icon: Icons.north_east_rounded,
              isSelected: selected == TransactionType.expense,
              activeGradient: AppColors.expenseGradient,
              glowColor: AppColors.danger,
              onTap: () => onChanged(TransactionType.expense),
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: _SegmentButton(
              label: 'Gelir',
              icon: Icons.south_west_rounded,
              isSelected: selected == TransactionType.income,
              activeGradient: AppColors.incomeGradient,
              glowColor: AppColors.success,
              onTap: () => onChanged(TransactionType.income),
            ),
          ),
        ],
      ),
    );
  }
}

class _SegmentButton extends StatelessWidget {
  const _SegmentButton({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.activeGradient,
    required this.glowColor,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool isSelected;
  final Gradient activeGradient;
  final Color glowColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeOutCubic,
        padding: const EdgeInsets.symmetric(vertical: 13),
        decoration: BoxDecoration(
          gradient: isSelected ? activeGradient : null,
          borderRadius: BorderRadius.circular(15),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: glowColor.withValues(alpha: 0.34),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 18,
              color: isSelected ? Colors.white : context.textSecondary,
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 14.5,
                fontWeight: FontWeight.w800,
                color: isSelected ? Colors.white : context.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategorySelectTile extends StatelessWidget {
  const _CategorySelectTile({
    required this.category,
    required this.isSelected,
    required this.onTap,
  });

  final CategoryModel category;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedScale(
        scale: isSelected ? 1.02 : 1.0,
        duration: const Duration(milliseconds: 160),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
          decoration: BoxDecoration(
            color: isSelected
                ? category.color.withValues(alpha: 0.22)
                : context.cardSurface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: isSelected ? category.color : context.subtleBorder,
              width: isSelected ? 1.8 : 1,
            ),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: category.color.withValues(alpha: 0.24),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : null,
          ),
          child: Stack(
            children: [
              if (isSelected)
                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    width: 18,
                    height: 18,
                    decoration: BoxDecoration(
                      color: category.color,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.check_rounded,
                      size: 12,
                      color: Colors.white,
                    ),
                  ),
                ),
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CategoryIconBadge(
                      icon: category.icon,
                      color: category.color,
                      size: 40,
                      iconSize: 20,
                      borderRadius: 12,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      category.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight:
                            isSelected ? FontWeight.w800 : FontWeight.w500,
                        color: isSelected
                            ? context.textPrimary
                            : context.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
