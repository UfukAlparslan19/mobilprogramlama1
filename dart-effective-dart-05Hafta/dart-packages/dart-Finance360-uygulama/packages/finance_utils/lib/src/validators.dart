/// Tutar ve form girisleri icin dogrulama ve kurus donusum fonksiyonlari.
library;

/// Varsayilan maksimum tek islem tutari: 999.999.999,99 TL (kurus cinsinden).
const int defaultMaxAmountKurus = 99999999999;

/// Kullanici metnini kurus cinsinden pozitif tamsayiya donusturur.
///
/// Desteklenen formatlar:
/// - `"1250,50"` -> `125050`
/// - `"1.250,50"` -> `125050`
/// - `"1250.50"` -> `125050`
/// - `"1250"` -> `125000`
/// - `"1250,5"` -> `125050`
///
/// Gecersiz, bos, negatif veya ikiden fazla ondalik basamakli degerler icin
/// `null` dondurur.
int? parseAmountToKurus(String? rawInput) {
  if (rawInput == null) return null;
  var cleaned = rawInput.trim();
  if (cleaned.isEmpty) return null;

  // Para birimi sembolleri ve bosluklari temizle
  cleaned = cleaned
      .replaceAll('₺', '')
      .replaceAll('TL', '')
      .replaceAll('tl', '')
      .replaceAll('\$', '')
      .replaceAll('€', '')
      .replaceAll(' ', '');

  if (cleaned.isEmpty) return null;

  // Negatif veya arti isaretlerini reddet
  if (cleaned.startsWith('-') || cleaned.startsWith('+')) {
    return null;
  }

  // Sadece rakam, nokta ve virgul izin ver
  if (!RegExp(r'^[0-9.,]+$').hasMatch(cleaned)) {
    return null;
  }

  String integerPart;
  String fractionPart = '';

  final hasComma = cleaned.contains(',');
  final hasDot = cleaned.contains('.');

  if (hasComma && hasDot) {
    // Son gorulen ayirici ondalik ayiricidir (ornek: 1.250,50 veya 1,250.50)
    final lastComma = cleaned.lastIndexOf(',');
    final lastDot = cleaned.lastIndexOf('.');
    if (lastComma > lastDot) {
      // Turkce format: 1.250,50
      final normalized = cleaned.replaceAll('.', '');
      final parts = normalized.split(',');
      if (parts.length != 2) return null;
      integerPart = parts[0];
      fractionPart = parts[1];
    } else {
      // Uluslararasi format: 1,250.50
      final normalized = cleaned.replaceAll(',', '');
      final parts = normalized.split('.');
      if (parts.length != 2) return null;
      integerPart = parts[0];
      fractionPart = parts[1];
    }
  } else if (hasComma) {
    final parts = cleaned.split(',');
    if (parts.length > 2) return null;
    integerPart = parts[0];
    fractionPart = parts.length == 2 ? parts[1] : '';
  } else if (hasDot) {
    final parts = cleaned.split('.');
    if (parts.length == 2 && parts[1].length <= 2) {
      // Ondalik ayirici olarak nokta (ornek: 1250.50)
      integerPart = parts[0];
      fractionPart = parts[1];
    } else if (parts.length >= 2 &&
        parts.skip(1).every((segment) => segment.length == 3)) {
      // Binlik ayirici olarak nokta (ornek: 1.250 veya 1.250.000)
      integerPart = parts.join();
      fractionPart = '';
    } else {
      return null;
    }
  } else {
    integerPart = cleaned;
  }

  if (integerPart.isEmpty && fractionPart.isEmpty) return null;
  if (fractionPart.length > 2) return null;

  final intVal = integerPart.isEmpty ? 0 : int.tryParse(integerPart);
  if (intVal == null) return null;

  final paddedFraction = fractionPart.padRight(2, '0');
  final fracVal = int.tryParse(paddedFraction);
  if (fracVal == null) return null;

  // Tasma kontrolu
  if (intVal > (defaultMaxAmountKurus ~/ 100)) {
    return null;
  }

  return (intVal * 100) + fracVal;
}

/// Kurus degerinin gecerli ve sifirdan buyuk olup olmadigini kontrol eder.
bool validatePositiveKurus(
  int? amountKurus, {
  int maxKurus = defaultMaxAmountKurus,
}) {
  if (amountKurus == null) return false;
  return amountKurus > 0 && amountKurus <= maxKurus;
}

/// Form alani icin tutar dogrulamasi yapar.
///
/// Gecerliyse `null`, degilse Turkce hata mesaji dondurur.
String? validateAmountInput(
  String? input, {
  int maxKurus = defaultMaxAmountKurus,
}) {
  if (input == null || input.trim().isEmpty) {
    return 'Lütfen bir tutar girin.';
  }

  final trimmed = input.trim();
  if (trimmed.startsWith('-')) {
    return 'Tutar negatif olamaz.';
  }

  final kurus = parseAmountToKurus(trimmed);
  if (kurus == null) {
    return 'Geçerli bir tutar girin (örnek: 1250,50).';
  }

  if (kurus <= 0) {
    return 'Tutar sıfırdan büyük olmalıdır.';
  }

  if (kurus > maxKurus) {
    return 'Girilen tutar izin verilen üst limiti aşıyor.';
  }

  return null;
}

/// Açıklama metninin uzunluğunu kontrol eder.
String? validateDescription(String? input, {int maxLength = 120}) {
  if (input == null) return null;
  if (input.trim().length > maxLength) {
    return 'Açıklama en fazla $maxLength karakter olabilir.';
  }
  return null;
}

/// Kurus degerini duzenleme formlari icin ondalik metne (ornek: `1250,50`) cevirir.
String formatKurusForInput(int amountKurus) {
  final absVal = amountKurus.abs();
  final whole = absVal ~/ 100;
  final frac = absVal % 100;
  final sign = amountKurus < 0 ? '-' : '';
  if (frac == 0) {
    return '$sign$whole';
  }
  return '$sign$whole,${frac.toString().padLeft(2, '0')}';
}
