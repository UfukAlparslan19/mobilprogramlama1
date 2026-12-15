import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/app_page_routes.dart';
import '../../core/utils/app_snackbar.dart';
import '../../core/utils/currency_formatter.dart';
import '../../core/utils/date_formatter.dart';
import '../../core/widgets/category_icon_badge.dart';
import '../../core/widgets/finance_card.dart';
import '../../models/transaction_model.dart';
import '../../providers/finance_provider.dart';
import '../../providers/settings_provider.dart';
import 'add_edit_transaction_screen.dart';

/// Tek bir gelir veya gider işleminin ayrıntılı görünümü (düzenleme & silme).
class TransactionDetailScreen extends StatelessWidget {
  const TransactionDetailScreen({
    super.key,
    required this.transactionId,
  });

  final String transactionId;

  Future<void> _confirmDelete(
    BuildContext context,
    TransactionModel transaction,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('İşlemi Sil'),
        content: const Text(
          'Bu finansal işlemi kalıcı olarak silmek istediğinize emin misiniz?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Vazgeç'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.danger,
            ),
            child: const Text('Sil'),
          ),
        ],
      ),
    );

    if (confirmed == true && context.mounted) {
      final deleted =
          await context.read<FinanceProvider>().deleteTransaction(transaction.id);
      if (deleted && context.mounted) {
        Navigator.of(context).pop();
        AppSnackBar.showInfo(context, 'İşlem silindi.');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final finance = context.watch<FinanceProvider>();
    final currency = context.watch<SettingsProvider>().currency;

    TransactionModel? transaction;
    for (final tx in finance.transactions) {
      if (tx.id == transactionId) {
        transaction = tx;
        break;
      }
    }

    if (transaction == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('İşlem Detayı')),
        body: const Center(
          child: Text('İşlem bulunamadı veya silinmiş.'),
        ),
      );
    }

    final currentTx = transaction;
    final category = finance.categoryById(currentTx.categoryId);
    final isIncome = currentTx.isIncome;
    final accent = isIncome ? AppColors.success : AppColors.danger;

    return Scaffold(
      appBar: AppBar(
        title: const Text('İşlem Detayı'),
        actions: [
          IconButton(
            tooltip: 'Düzenle',
            icon: const Icon(Icons.edit_rounded),
            onPressed: () {
              Navigator.of(context).push(
                AppPageRoutes.slideUpModal<void>(
                  AddEditTransactionScreen(existingTransaction: currentTx),
                ),
              );
            },
          ),
          IconButton(
            tooltip: 'Sil',
            icon: const Icon(Icons.delete_outline_rounded, color: AppColors.danger),
            onPressed: () => _confirmDelete(context, currentTx),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppConstants.pageHorizontalPadding),
          children: [
            // Hero Özet Kartı
            FinanceCard(
              gradient: isIncome
                  ? AppColors.incomeGradient
                  : AppColors.expenseGradient,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      category?.icon ?? Icons.receipt_long_rounded,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      currentTx.type.label.toUpperCase(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.0,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    CurrencyFormatter.formatKurus(
                      isIncome ? currentTx.amountKurus : -currentTx.amountKurus,
                      currency: currency,
                      showSign: true,
                    ),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 34,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.9,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    currentTx.description.isNotEmpty
                        ? currentTx.description
                        : (category?.name ?? currentTx.type.label),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.9),
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),

            // Detay Satırları Kartı
            FinanceCard(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  _DetailRow(
                    label: 'Kategori',
                    valueWidget: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CategoryIconBadge(
                          icon: category?.icon ?? Icons.category_rounded,
                          color: category?.color ?? accent,
                          size: 30,
                          iconSize: 15,
                          borderRadius: 9,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          category?.name ?? 'Diğer',
                          style:
                              Theme.of(context).textTheme.bodyLarge?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                        ),
                      ],
                    ),
                  ),
                  Divider(color: context.subtleBorder, height: 26),
                  _DetailRow(
                    label: 'İşlem Tarihi',
                    value: DateFormatter.formatDayMonthYear(currentTx.date),
                  ),
                  Divider(color: context.subtleBorder, height: 26),
                  _DetailRow(
                    label: 'Açıklama',
                    value: currentTx.description.isNotEmpty
                        ? currentTx.description
                        : 'Açıklama eklenmemiş',
                  ),
                  Divider(color: context.subtleBorder, height: 26),
                  _DetailRow(
                    label: 'Kayıt Kaynağı',
                    value: currentTx.isDemo
                        ? 'Örnek Demo Verisi'
                        : 'Kullanıcı Kaydı',
                  ),
                  Divider(color: context.subtleBorder, height: 26),
                  _DetailRow(
                    label: 'Oluşturulma',
                    value: DateFormatter.formatDateTime(currentTx.createdAt),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Alt Aksiyon Butonları
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _confirmDelete(context, currentTx),
                    icon: const Icon(Icons.delete_outline_rounded),
                    label: const Text('Sil'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.danger,
                      side: BorderSide(
                        color: AppColors.danger.withValues(alpha: 0.45),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.of(context).push(
                        AppPageRoutes.slideUpModal<void>(
                          AddEditTransactionScreen(
                            existingTransaction: currentTx,
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.edit_rounded),
                    label: const Text('İşlemi Düzenle'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 15),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.label,
    this.value,
    this.valueWidget,
  });

  final String label;
  final String? value;
  final Widget? valueWidget;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: context.textSecondary,
              ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Align(
            alignment: Alignment.centerRight,
            child: valueWidget ??
                Text(
                  value ?? '',
                  textAlign: TextAlign.right,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
          ),
        ),
      ],
    );
  }
}
