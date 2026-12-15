import 'package:finance_utils/finance_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/category_icon_badge.dart';
import '../../../models/category_model.dart';

/// Aylık genel bütçe veya kategori bütçesi ekleme/düzenleme alt penceresi.
class BudgetEditorSheet extends StatefulWidget {
  const BudgetEditorSheet({
    super.key,
    required this.isOverall,
    required this.expenseCategories,
    required this.currency,
    this.initialCategoryId,
    this.initialLimitKurus,
  });

  final bool isOverall;
  final List<CategoryModel> expenseCategories;
  final SupportedCurrency currency;
  final String? initialCategoryId;
  final int? initialLimitKurus;

  @override
  State<BudgetEditorSheet> createState() => _BudgetEditorSheetState();
}

class _BudgetEditorSheetState extends State<BudgetEditorSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _limitController;
  String? _selectedCategoryId;

  @override
  void initState() {
    super.initState();
    _limitController = TextEditingController(
      text: widget.initialLimitKurus != null
          ? formatKurusForInput(widget.initialLimitKurus!)
          : '',
    );
    _selectedCategoryId = widget.initialCategoryId ??
        (widget.expenseCategories.isNotEmpty
            ? widget.expenseCategories.first.id
            : null);
  }

  @override
  void dispose() {
    _limitController.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final limitKurus = parseAmountToKurus(_limitController.text);
    if (limitKurus == null || !validatePositiveKurus(limitKurus)) return;

    Navigator.of(context).pop((
      categoryId: widget.isOverall ? null : _selectedCategoryId,
      limitKurus: limitKurus,
    ));
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(22, 16, 22, 24 + bottomInset),
        child: Form(
          key: _formKey,
          child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 42,
                height: 4,
                decoration: BoxDecoration(
                  color: context.textSecondary.withValues(alpha: 0.35),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 18),
            Text(
              widget.isOverall
                  ? 'Aylık Genel Bütçe'
                  : 'Kategori Bütçesi Belirle',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
            ),
            const SizedBox(height: 6),
            Text(
              widget.isOverall
                  ? 'Bu ay için toplam harcama üst limitinizi belirleyin.'
                  : 'Harcama limiti tanımlamak istediğiniz kategoriyi ve tutarı seçin.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: context.textSecondary,
                  ),
            ),
            const SizedBox(height: 18),
            if (!widget.isOverall) ...[
              Text(
                'Kategori',
                style: Theme.of(context).textTheme.labelLarge,
              ),
              const SizedBox(height: 8),
              SizedBox(
                height: 82,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: widget.expenseCategories.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 10),
                  itemBuilder: (context, index) {
                    final cat = widget.expenseCategories[index];
                    final selected = cat.id == _selectedCategoryId;
                    return GestureDetector(
                      onTap: () => setState(() => _selectedCategoryId = cat.id),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        width: 86,
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: selected
                              ? cat.color.withValues(alpha: 0.2)
                              : context.elevatedSurface,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: selected ? cat.color : context.subtleBorder,
                            width: selected ? 1.6 : 1,
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CategoryIconBadge(
                              icon: cat.icon,
                              color: cat.color,
                              size: 34,
                              iconSize: 17,
                              borderRadius: 10,
                            ),
                            const SizedBox(height: 6),
                            Text(
                              cat.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: selected
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                                color: selected
                                    ? context.textPrimary
                                    : context.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 18),
            ],
            Text(
              'Bütçe Limiti (${widget.currency.symbol})',
              style: Theme.of(context).textTheme.labelLarge,
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: _limitController,
              autofocus: true,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]')),
              ],
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
              decoration: InputDecoration(
                hintText: 'Örn: 5000',
                suffixText: widget.currency.symbol,
                suffixStyle: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
              validator: (value) => validateAmountInput(value),
            ),
            const SizedBox(height: 22),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _save,
                child: const Text('Bütçeyi Kaydet'),
              ),
            ),
          ],
        ),
        ),
      ),
    );
  }
}
