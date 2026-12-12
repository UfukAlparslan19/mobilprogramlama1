/// Uygulama genelinde kullanılan sabitler ve desteklenen para birimleri.
abstract final class AppConstants {
  static const String appName = 'Finans360';
  static const String appVersion = '1.0.0';
  static const String appTagline = 'Kişisel Finansınızı 360° Yönetin';

  static const String defaultUserName = 'Kullanıcı';
  static const String defaultUserSubtitle = 'Kişisel Finans Hesabı';
  static const String defaultCurrencyCode = 'TRY';

  static const double pageHorizontalPadding = 20.0;
  static const double cardRadius = 22.0;
  static const double smallRadius = 14.0;
  static const double sectionSpacing = 22.0;
}

/// Desteklenen para birimi seçenekleri.
enum SupportedCurrency {
  tryLira(code: 'TRY', symbol: '₺', name: 'Türk Lirası', locale: 'tr_TR'),
  usd(code: 'USD', symbol: '\$', name: 'ABD Doları', locale: 'tr_TR'),
  eur(code: 'EUR', symbol: '€', name: 'Euro', locale: 'tr_TR');

  const SupportedCurrency({
    required this.code,
    required this.symbol,
    required this.name,
    required this.locale,
  });

  final String code;
  final String symbol;
  final String name;
  final String locale;

  static SupportedCurrency fromCode(String code) {
    for (final value in SupportedCurrency.values) {
      if (value.code == code) return value;
    }
    return SupportedCurrency.tryLira;
  }
}
