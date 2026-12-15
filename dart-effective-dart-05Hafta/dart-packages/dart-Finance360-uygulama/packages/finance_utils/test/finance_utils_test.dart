import 'package:finance_utils/finance_utils.dart';
import 'package:test/test.dart';

void main() {
  group('calculations', () {
    test('calculateTotalIncome sums positive kurus values', () {
      expect(calculateTotalIncome([150000, 25050, 0, -500]), 175050);
      expect(calculateTotalIncome([]), 0);
    });

    test('calculateTotalExpense sums positive kurus values', () {
      expect(calculateTotalExpense([45000, 12575, -100]), 57575);
      expect(calculateTotalExpense([]), 0);
    });

    test('calculateNetBalance returns income minus expense', () {
      expect(
        calculateNetBalance(totalIncomeKurus: 500000, totalExpenseKurus: 320000),
        180000,
      );
      expect(
        calculateNetBalance(totalIncomeKurus: 100000, totalExpenseKurus: 150000),
        -50000,
      );
    });

    test('calculateSavingsRate handles normal, zero-income, and deficit cases', () {
      expect(
        calculateSavingsRate(totalIncomeKurus: 400000, totalExpenseKurus: 300000),
        closeTo(25.0, 0.001),
      );
      expect(
        calculateSavingsRate(totalIncomeKurus: 0, totalExpenseKurus: 50000),
        0.0,
      );
      expect(
        calculateSavingsRate(totalIncomeKurus: 200000, totalExpenseKurus: 250000),
        closeTo(-25.0, 0.001),
      );
    });

    test('calculateCategoryShare computes percentage share', () {
      expect(
        calculateCategoryShare(
          categoryAmountKurus: 25000,
          totalAmountKurus: 100000,
        ),
        closeTo(25.0, 0.001),
      );
      expect(
        calculateCategoryShare(
          categoryAmountKurus: 25000,
          totalAmountKurus: 0,
        ),
        0.0,
      );
    });

    test('calculatePercentageChange computes period change', () {
      expect(
        calculatePercentageChange(currentKurus: 120000, previousKurus: 100000),
        closeTo(20.0, 0.001),
      );
      expect(
        calculatePercentageChange(currentKurus: 50000, previousKurus: 0),
        100.0,
      );
      expect(
        calculatePercentageChange(currentKurus: 0, previousKurus: 0),
        0.0,
      );
    });
  });

  group('budget_helpers', () {
    test('calculateRemainingBudget returns positive or negative kurus', () {
      expect(
        calculateRemainingBudget(limitKurus: 300000, spentKurus: 184700),
        115300,
      );
      expect(
        calculateRemainingBudget(limitKurus: 100000, spentKurus: 125000),
        -25000,
      );
    });

    test('isBudgetExceeded detects limit overflow accurately', () {
      expect(isBudgetExceeded(limitKurus: 100000, spentKurus: 100000), isFalse);
      expect(isBudgetExceeded(limitKurus: 100000, spentKurus: 100001), isTrue);
      expect(isBudgetExceeded(limitKurus: 0, spentKurus: 100), isTrue);
      expect(isBudgetExceeded(limitKurus: 0, spentKurus: 0), isFalse);
    });

    test('usage ratio, clamped progress, percentage, and status', () {
      expect(
        calculateBudgetUsageRatio(limitKurus: 200000, spentKurus: 150000),
        closeTo(0.75, 0.001),
      );
      expect(
        calculateClampedBudgetProgress(limitKurus: 100000, spentKurus: 150000),
        1.0,
      );
      expect(
        calculateBudgetUsagePercentage(limitKurus: 300000, spentKurus: 186000),
        closeTo(62.0, 0.001),
      );
      expect(
        evaluateBudgetStatus(limitKurus: 100000, spentKurus: 50000),
        BudgetHealthStatus.safe,
      );
      expect(
        evaluateBudgetStatus(limitKurus: 100000, spentKurus: 85000),
        BudgetHealthStatus.warning,
      );
      expect(
        evaluateBudgetStatus(limitKurus: 100000, spentKurus: 105000),
        BudgetHealthStatus.exceeded,
      );
    });
  });

  group('validators', () {
    test('parseAmountToKurus parses Turkish and international inputs', () {
      expect(parseAmountToKurus('1250,50'), 125050);
      expect(parseAmountToKurus('1.250,50'), 125050);
      expect(parseAmountToKurus('1250.50'), 125050);
      expect(parseAmountToKurus('1250'), 125000);
      expect(parseAmountToKurus('1.250'), 125000);
      expect(parseAmountToKurus('42,5'), 4250);
      expect(parseAmountToKurus('₺ 250,75'), 25075);
      expect(parseAmountToKurus('-50'), isNull);
      expect(parseAmountToKurus('abc'), isNull);
      expect(parseAmountToKurus('12,345'), isNull);
      expect(parseAmountToKurus(''), isNull);
    });

    test('validateAmountInput returns errors for invalid amounts', () {
      expect(validateAmountInput('1250,50'), isNull);
      expect(validateAmountInput(''), isNotNull);
      expect(validateAmountInput('0'), isNotNull);
      expect(validateAmountInput('-100'), isNotNull);
      expect(validateAmountInput('12,345'), isNotNull);
    });

    test('validatePositiveKurus validates kurus bounds', () {
      expect(validatePositiveKurus(100), isTrue);
      expect(validatePositiveKurus(0), isFalse);
      expect(validatePositiveKurus(-10), isFalse);
      expect(validatePositiveKurus(null), isFalse);
    });

    test('formatKurusForInput formats nicely', () {
      expect(formatKurusForInput(125050), '1250,50');
      expect(formatKurusForInput(125000), '1250');
      expect(formatKurusForInput(105), '1,05');
    });

    test('validateDescription enforces maxLength and accepts null/empty', () {
      expect(validateDescription(null), isNull);
      expect(validateDescription(''), isNull);
      expect(validateDescription('Kısa açıklama'), isNull);
      expect(validateDescription('a' * 121), isNotNull);
    });

    test('validateAmountInput rejects overflow above maxKurus', () {
      expect(
        validateAmountInput('1000', maxKurus: 50000),
        isNotNull,
      );
    });
  });
}
