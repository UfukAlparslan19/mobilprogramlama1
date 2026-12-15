/// Parasal hesaplamalar icin saf Dart yardimci fonksiyonlari.
///
/// Tum tutarlar kurus cinsinden tamsayi (`int`) olarak alinir ve dondurulur.
library;

/// Verilen gelir kalemlerinin toplamini kurus cinsinden hesaplar.
///
/// Negatif degerler gormezden gelinir; her gelir kalemi 0 veya pozitif olmalidir.
int calculateTotalIncome(Iterable<int> incomeAmountsKurus) {
  var total = 0;
  for (final amount in incomeAmountsKurus) {
    if (amount > 0) {
      total += amount;
    }
  }
  return total;
}

/// Verilen gider kalemlerinin toplamini kurus cinsinden hesaplar.
///
/// Negatif degerler mutlak degere cevrilmeden yok sayilir; pozitif kurus
/// degerleri toplanir.
int calculateTotalExpense(Iterable<int> expenseAmountsKurus) {
  var total = 0;
  for (final amount in expenseAmountsKurus) {
    if (amount > 0) {
      total += amount;
    }
  }
  return total;
}

/// Toplam gelir ve toplam giderden net bakiyeyi (kurus) hesaplar.
///
/// Giderler gelirden buyukse sonuc negatif olabilir.
int calculateNetBalance({
  required int totalIncomeKurus,
  required int totalExpenseKurus,
}) {
  return totalIncomeKurus - totalExpenseKurus;
}

/// Toplam gelir ve gider uzerinden tasarruf oranini yuzde (%) olarak hesaplar.
///
/// Gelir `0` veya negatif ise `0.0` dondurur.
/// Ornek: Gelir 100000 kurus, gider 75000 kurus ise `25.0` dondurur.
double calculateSavingsRate({
  required int totalIncomeKurus,
  required int totalExpenseKurus,
}) {
  if (totalIncomeKurus <= 0) {
    return 0.0;
  }
  final netSavings = calculateNetBalance(
    totalIncomeKurus: totalIncomeKurus,
    totalExpenseKurus: totalExpenseKurus,
  );
  return (netSavings / totalIncomeKurus) * 100.0;
}

/// Bir kategorinin toplam icindeki yuzdelik payini (0..100) hesaplar.
double calculateCategoryShare({
  required int categoryAmountKurus,
  required int totalAmountKurus,
}) {
  if (totalAmountKurus <= 0 || categoryAmountKurus <= 0) {
    return 0.0;
  }
  return (categoryAmountKurus / totalAmountKurus) * 100.0;
}

/// Iki donem arasindaki yuzdesel degisimi hesaplar.
///
/// Onceki donem 0 ise: mevcut donem > 0 ise `100.0`, ikisi de 0 ise `0.0` doner.
double calculatePercentageChange({
  required int currentKurus,
  required int previousKurus,
}) {
  if (previousKurus == 0) {
    if (currentKurus == 0) return 0.0;
    return currentKurus > 0 ? 100.0 : -100.0;
  }
  return ((currentKurus - previousKurus) / previousKurus.abs()) * 100.0;
}
