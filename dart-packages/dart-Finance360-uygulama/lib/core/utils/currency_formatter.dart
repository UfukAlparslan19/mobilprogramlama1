import 'package:intl/intl.dart';

import '../constants/app_constants.dart';

/// Kuruş cinsinden tamsayı tutarları Türk Lirası ve diğer para birimlerinde
/// okunaklı şekilde biçimlendirir.
abstract final class CurrencyFormatter {
  /// Kuruş tutarını tam formatla döndürür (örnek: `1.250,50 ₺`).
  static String formatKurus(
    int amountKurus, {
    SupportedCurrency currency = SupportedCurrency.tryLira,
    bool showSign = false,
    bool showDecimals = true,
  }) {
    final isNegative = amountKurus < 0;
    final absVal = amountKurus.abs() / 100.0;

    final formatter = NumberFormat.currency(
      locale: currency.locale,
      symbol: '',
      decimalDigits: showDecimals ? 2 : 0,
    );

    final formattedNumber = formatter.format(absVal).trim();
    final prefix = isNegative
        ? '-'
        : (showSign && amountKurus > 0 ? '+' : '');

    if (currency == SupportedCurrency.tryLira) {
      return '$prefix$formattedNumber ${currency.symbol}';
    }
    return '$prefix${currency.symbol}$formattedNumber';
  }

  /// Grafik eksenleri için kompakt biçimlendirme (örnek: `12,5B`, `1,2M`).
  static String formatCompactKurus(
    int amountKurus, {
    SupportedCurrency currency = SupportedCurrency.tryLira,
  }) {
    final value = amountKurus / 100.0;
    final absVal = value.abs();
    final sign = value < 0 ? '-' : '';

    if (absVal >= 1000000) {
      final m = (absVal / 1000000).toStringAsFixed(1).replaceAll('.', ',');
      return '$sign${m}M';
    }
    if (absVal >= 1000) {
      final k = absVal >= 10000
          ? (absVal / 1000).toStringAsFixed(0)
          : (absVal / 1000).toStringAsFixed(1).replaceAll('.', ',');
      return '$sign${k}B';
    }
    return '$sign${absVal.toStringAsFixed(0)}';
  }

  /// Büyük bakiye kartı için tam kısım ve ondalık kısmı ayrı döndürür.
  static ({String sign, String whole, String decimal, String symbol})
      splitKurus(
    int amountKurus, {
    SupportedCurrency currency = SupportedCurrency.tryLira,
  }) {
    final isNegative = amountKurus < 0;
    final absKurus = amountKurus.abs();
    final wholeNumber = absKurus ~/ 100;
    final fracNumber = absKurus % 100;

    final wholeFormatted = NumberFormat('#,##0', 'tr_TR').format(wholeNumber);
    final decimalFormatted = ',${fracNumber.toString().padLeft(2, '0')}';

    return (
      sign: isNegative ? '-' : '',
      whole: wholeFormatted,
      decimal: decimalFormatted,
      symbol: currency.symbol,
    );
  }
}
