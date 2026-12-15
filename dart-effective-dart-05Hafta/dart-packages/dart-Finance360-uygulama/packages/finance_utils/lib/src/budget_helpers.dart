/// Butce takibi, kalan tutar ve asim kontrolu icin yardimci fonksiyonlar.
library;

/// Bir butcenin kullanim sagligi durumunu belirtir.
enum BudgetHealthStatus {
  /// Kullanim guvenli aralikta (uyari esiginin altinda).
  safe,

  /// Kullanim uyari esigine ulasti veya gecti, ancak limit henuz asilmadi.
  warning,

  /// Harcama belirlenen butce limitini asti.
  exceeded,
}

/// Belirlenen butce limitinden kalan tutari kurus cinsinden hesaplar.
///
/// Harcama limiti astiysa sonuc negatif doner (asim miktari).
int calculateRemainingBudget({
  required int limitKurus,
  required int spentKurus,
}) {
  return limitKurus - spentKurus;
}

/// Harcamanin butce limitini asip asmadigini kontrol eder.
///
/// Limit 0 veya negatif ise ve harcama pozitifse asim kabul edilir.
bool isBudgetExceeded({
  required int limitKurus,
  required int spentKurus,
}) {
  if (limitKurus <= 0) {
    return spentKurus > 0;
  }
  return spentKurus > limitKurus;
}

/// Butce kullanim oranini (0.0 .. sonsuz) hesaplar.
///
/// Ornek: Limit 100000 kurus, harcama 65000 kurus ise `0.65` dondurur.
double calculateBudgetUsageRatio({
  required int limitKurus,
  required int spentKurus,
}) {
  if (limitKurus <= 0) {
    return spentKurus > 0 ? 1.0 : 0.0;
  }
  if (spentKurus <= 0) {
    return 0.0;
  }
  return spentKurus / limitKurus;
}

/// Ilerleme cubuklari icin `0.0` ile `1.0` arasinda sinirlandirilmis kullanim orani.
double calculateClampedBudgetProgress({
  required int limitKurus,
  required int spentKurus,
}) {
  final ratio = calculateBudgetUsageRatio(
    limitKurus: limitKurus,
    spentKurus: spentKurus,
  );
  if (ratio < 0.0) return 0.0;
  if (ratio > 1.0) return 1.0;
  return ratio;
}

/// Butce kullanim yuzdesini (ornek: `62.5`) dondurur.
double calculateBudgetUsagePercentage({
  required int limitKurus,
  required int spentKurus,
}) {
  return calculateBudgetUsageRatio(
        limitKurus: limitKurus,
        spentKurus: spentKurus,
      ) *
      100.0;
}

/// Butcenin mevcut durumunu (`safe`, `warning`, `exceeded`) belirler.
BudgetHealthStatus evaluateBudgetStatus({
  required int limitKurus,
  required int spentKurus,
  double warningThreshold = 0.80,
}) {
  if (isBudgetExceeded(limitKurus: limitKurus, spentKurus: spentKurus)) {
    return BudgetHealthStatus.exceeded;
  }
  final ratio = calculateBudgetUsageRatio(
    limitKurus: limitKurus,
    spentKurus: spentKurus,
  );
  if (ratio >= warningThreshold) {
    return BudgetHealthStatus.warning;
  }
  return BudgetHealthStatus.safe;
}
