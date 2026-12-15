import 'package:finance_utils/finance_utils.dart';
import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';

import '../core/database/demo_data_seed.dart';
import '../core/database/finance_repository.dart';
import '../core/utils/date_formatter.dart';
import '../models/budget_model.dart';
import '../models/category_model.dart';
import '../models/transaction_model.dart';

/// Kategori bazlı harcama özeti (grafikler ve dağılım listeleri için).
class CategorySpendSummary {
  const CategorySpendSummary({
    required this.category,
    required this.totalKurus,
    required this.transactionCount,
    required this.sharePercentage,
  });

  final CategoryModel category;
  final int totalKurus;
  final int transactionCount;
  final double sharePercentage;
}

/// Aylık gelir-gider veri noktası (grafikler için).
class MonthlyCashflowPoint {
  const MonthlyCashflowPoint({
    required this.monthDate,
    required this.incomeKurus,
    required this.expenseKurus,
  });

  final DateTime monthDate;
  final int incomeKurus;
  final int expenseKurus;

  int get netKurus => calculateNetBalance(
        totalIncomeKurus: incomeKurus,
        totalExpenseKurus: expenseKurus,
      );
}

/// Günlük harcama veri noktası (haftalık grafik için).
class DailySpendPoint {
  const DailySpendPoint({
    required this.date,
    required this.expenseKurus,
  });

  final DateTime date;
  final int expenseKurus;
}

/// Bütçe ilerleme özeti (hesaplamalar `finance_utils` paketi ile yapılır).
class BudgetProgressSummary {
  const BudgetProgressSummary({
    required this.budget,
    required this.spentKurus,
    required this.remainingKurus,
    required this.clampedProgress,
    required this.usagePercentage,
    required this.isExceeded,
    required this.status,
    this.category,
  });

  final BudgetModel budget;
  final int spentKurus;
  final int remainingKurus;
  final double clampedProgress;
  final double usagePercentage;
  final bool isExceeded;
  final BudgetHealthStatus status;
  final CategoryModel? category;
}

/// Finans360 ana iş mantığı ve state yönetimi katmanı.
///
/// Tüm finansal hesaplamalar, bütçe kontrolleri ve doğrulamalar proje içindeki
/// `finance_utils` paketi üzerinden yürütülür.
class FinanceProvider extends ChangeNotifier {
  FinanceProvider({FinanceRepository? repository})
      : _repository = repository ?? SqliteFinanceRepository();

  final FinanceRepository _repository;
  static const Uuid _uuid = Uuid();

  List<CategoryModel> _categories = List<CategoryModel>.from(kDefaultCategories);
  List<TransactionModel> _transactions = [];
  List<BudgetModel> _budgets = [];

  bool _isLoading = false;
  bool _isInitialized = false;
  String? _errorMessage;
  Future<void>? _initializingFuture;

  List<CategoryModel> get categories => List.unmodifiable(_categories);
  List<TransactionModel> get transactions => List.unmodifiable(_transactions);
  List<BudgetModel> get budgets => List.unmodifiable(_budgets);
  bool get isLoading => _isLoading;
  bool get isInitialized => _isInitialized;
  String? get errorMessage => _errorMessage;

  bool get hasDemoData =>
      _transactions.any((t) => t.isDemo) || _budgets.any((b) => b.isDemo);

  List<CategoryModel> categoriesByType(TransactionType type) {
    return _categories.where((c) => c.type == type).toList();
  }

  CategoryModel? categoryById(String id) {
    for (final category in _categories) {
      if (category.id == id) return category;
    }
    return null;
  }

  /// Veritabanından tüm kategorileri, işlemleri ve bütçeleri yükler.
  Future<void> initialize() {
    if (_initializingFuture != null) {
      return _initializingFuture!;
    }
    _initializingFuture = _runInitialize().whenComplete(() {
      _initializingFuture = null;
    });
    return _initializingFuture!;
  }

  Future<void> _runInitialize() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final results = await Future.wait([
        _repository.getCategories(),
        _repository.getTransactions(),
        _repository.getBudgets(),
      ]);
      _categories = results[0] as List<CategoryModel>;
      _transactions = results[1] as List<TransactionModel>;
      _budgets = results[2] as List<BudgetModel>;
      _isInitialized = true;
    } catch (e) {
      _errorMessage = 'Veriler yüklenirken bir hata oluştu: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // ---------------------------------------------------------------------------
  // Genel ve Aylık Özet Hesaplamaları (finance_utils kullanır)
  // ---------------------------------------------------------------------------

  int get totalIncomeKurus => calculateTotalIncome(
        _transactions.where((t) => t.isIncome).map((t) => t.amountKurus),
      );

  int get totalExpenseKurus => calculateTotalExpense(
        _transactions.where((t) => t.isExpense).map((t) => t.amountKurus),
      );

  int get totalBalanceKurus => calculateNetBalance(
        totalIncomeKurus: totalIncomeKurus,
        totalExpenseKurus: totalExpenseKurus,
      );

  double get overallSavingsRate => calculateSavingsRate(
        totalIncomeKurus: totalIncomeKurus,
        totalExpenseKurus: totalExpenseKurus,
      );

  List<TransactionModel> transactionsForMonth(DateTime month) {
    return _transactions
        .where((t) => t.date.year == month.year && t.date.month == month.month)
        .toList();
  }

  int incomeKurusForMonth(DateTime month) {
    return calculateTotalIncome(
      transactionsForMonth(month)
          .where((t) => t.isIncome)
          .map((t) => t.amountKurus),
    );
  }

  int expenseKurusForMonth(DateTime month) {
    return calculateTotalExpense(
      transactionsForMonth(month)
          .where((t) => t.isExpense)
          .map((t) => t.amountKurus),
    );
  }

  int netSavingsForMonth(DateTime month) {
    return calculateNetBalance(
      totalIncomeKurus: incomeKurusForMonth(month),
      totalExpenseKurus: expenseKurusForMonth(month),
    );
  }

  double savingsRateForMonth(DateTime month) {
    return calculateSavingsRate(
      totalIncomeKurus: incomeKurusForMonth(month),
      totalExpenseKurus: expenseKurusForMonth(month),
    );
  }

  double expenseChangeVsPreviousMonth(DateTime month) {
    final prev = DateFormatter.previousMonth(month);
    return calculatePercentageChange(
      currentKurus: expenseKurusForMonth(month),
      previousKurus: expenseKurusForMonth(prev),
    );
  }

  double incomeChangeVsPreviousMonth(DateTime month) {
    final prev = DateFormatter.previousMonth(month);
    return calculatePercentageChange(
      currentKurus: incomeKurusForMonth(month),
      previousKurus: incomeKurusForMonth(prev),
    );
  }

  double savingsChangeVsPreviousMonth(DateTime month) {
    final prev = DateFormatter.previousMonth(month);
    return calculatePercentageChange(
      currentKurus: netSavingsForMonth(month),
      previousKurus: netSavingsForMonth(prev),
    );
  }

  /// Seçili ay için kategori bazlı gider dağılımı (büyükten küçüğe sıralı).
  List<CategorySpendSummary> expenseBreakdownForMonth(DateTime month) {
    final monthExpenses =
        transactionsForMonth(month).where((t) => t.isExpense).toList();
    final totalExpense = calculateTotalExpense(
      monthExpenses.map((t) => t.amountKurus),
    );
    if (monthExpenses.isEmpty || totalExpense <= 0) return const [];

    final totalsByCat = <String, int>{};
    final countsByCat = <String, int>{};
    for (final tx in monthExpenses) {
      totalsByCat[tx.categoryId] =
          (totalsByCat[tx.categoryId] ?? 0) + tx.amountKurus;
      countsByCat[tx.categoryId] = (countsByCat[tx.categoryId] ?? 0) + 1;
    }

    final summaries = <CategorySpendSummary>[];
    for (final entry in totalsByCat.entries) {
      final category = categoryById(entry.key) ??
          const CategoryModel(
            id: 'cat_other_expense',
            name: 'Diğer Gider',
            iconKey: 'other_expense',
            colorValue: 0xFF8E9AB8,
            type: TransactionType.expense,
          );
      summaries.add(
        CategorySpendSummary(
          category: category,
          totalKurus: entry.value,
          transactionCount: countsByCat[entry.key] ?? 0,
          sharePercentage: calculateCategoryShare(
            categoryAmountKurus: entry.value,
            totalAmountKurus: totalExpense,
          ),
        ),
      );
    }

    summaries.sort((a, b) => b.totalKurus.compareTo(a.totalKurus));
    return summaries;
  }

  /// Son [monthCount] ayın gelir-gider nakit akışı serisi.
  List<MonthlyCashflowPoint> monthlyCashflowSeries({
    int monthCount = 6,
    DateTime? anchorMonth,
  }) {
    final anchor = anchorMonth ?? DateTime.now();
    final points = <MonthlyCashflowPoint>[];
    for (var i = monthCount - 1; i >= 0; i--) {
      final m = DateTime(anchor.year, anchor.month - i, 1);
      points.add(
        MonthlyCashflowPoint(
          monthDate: m,
          incomeKurus: incomeKurusForMonth(m),
          expenseKurus: expenseKurusForMonth(m),
        ),
      );
    }
    return points;
  }

  /// Son 7 günün günlük gider serisi (haftalık harcama grafiği için).
  List<DailySpendPoint> weeklyExpenseSeries({DateTime? referenceDate}) {
    final now = referenceDate ?? DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final points = <DailySpendPoint>[];

    for (var i = 6; i >= 0; i--) {
      final day = today.subtract(Duration(days: i));
      final dayExpenses = _transactions.where(
        (t) =>
            t.isExpense &&
            t.date.year == day.year &&
            t.date.month == day.month &&
            t.date.day == day.day,
      );
      points.add(
        DailySpendPoint(
          date: day,
          expenseKurus: calculateTotalExpense(
            dayExpenses.map((t) => t.amountKurus),
          ),
        ),
      );
    }
    return points;
  }

  // ---------------------------------------------------------------------------
  // Bütçe Hesaplamaları (finance_utils kullanır)
  // ---------------------------------------------------------------------------

  BudgetProgressSummary? overallBudgetProgressForMonth(DateTime month) {
    final key = DateFormatter.monthKey(month);
    BudgetModel? overall;
    for (final b in _budgets) {
      if (b.monthKey == key && b.isMonthlyOverall) {
        overall = b;
        break;
      }
    }
    if (overall == null) return null;

    final spent = expenseKurusForMonth(month);
    return _buildBudgetSummary(overall, spent, null);
  }

  List<BudgetProgressSummary> categoryBudgetProgressForMonth(DateTime month) {
    final key = DateFormatter.monthKey(month);
    final monthExpenses =
        transactionsForMonth(month).where((t) => t.isExpense).toList();

    final catBudgets = _budgets
        .where((b) => b.monthKey == key && !b.isMonthlyOverall)
        .toList();

    final list = <BudgetProgressSummary>[];
    for (final budget in catBudgets) {
      final spent = calculateTotalExpense(
        monthExpenses
            .where((t) => t.categoryId == budget.categoryId)
            .map((t) => t.amountKurus),
      );
      final category =
          budget.categoryId != null ? categoryById(budget.categoryId!) : null;
      list.add(_buildBudgetSummary(budget, spent, category));
    }

    // Önce aşım olanlar, sonra kullanım oranına göre azalan sıra
    list.sort((a, b) => b.usagePercentage.compareTo(a.usagePercentage));
    return list;
  }

  BudgetProgressSummary _buildBudgetSummary(
    BudgetModel budget,
    int spentKurus,
    CategoryModel? category,
  ) {
    return BudgetProgressSummary(
      budget: budget,
      spentKurus: spentKurus,
      remainingKurus: calculateRemainingBudget(
        limitKurus: budget.limitKurus,
        spentKurus: spentKurus,
      ),
      clampedProgress: calculateClampedBudgetProgress(
        limitKurus: budget.limitKurus,
        spentKurus: spentKurus,
      ),
      usagePercentage: calculateBudgetUsagePercentage(
        limitKurus: budget.limitKurus,
        spentKurus: spentKurus,
      ),
      isExceeded: isBudgetExceeded(
        limitKurus: budget.limitKurus,
        spentKurus: spentKurus,
      ),
      status: evaluateBudgetStatus(
        limitKurus: budget.limitKurus,
        spentKurus: spentKurus,
      ),
      category: category,
    );
  }

  // ---------------------------------------------------------------------------
  // CRUD İşlemleri
  // ---------------------------------------------------------------------------

  Future<bool> addTransaction({
    required TransactionType type,
    required int amountKurus,
    required String categoryId,
    required DateTime date,
    required String description,
  }) async {
    if (!validatePositiveKurus(amountKurus)) {
      _errorMessage = 'Geçersiz tutar. Tutar sıfırdan büyük olmalıdır.';
      notifyListeners();
      return false;
    }

    try {
      final tx = TransactionModel(
        id: _uuid.v4(),
        type: type,
        amountKurus: amountKurus,
        categoryId: categoryId,
        date: date,
        description: description.trim(),
        isDemo: false,
        createdAt: DateTime.now(),
      );
      await _repository.insertTransaction(tx);
      _transactions = [tx, ..._transactions]
        ..sort((a, b) {
          final cmp = b.date.compareTo(a.date);
          return cmp != 0 ? cmp : b.createdAt.compareTo(a.createdAt);
        });
      _errorMessage = null;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'İşlem kaydedilemedi: $e';
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateTransaction(TransactionModel updated) async {
    if (!validatePositiveKurus(updated.amountKurus)) {
      _errorMessage = 'Geçersiz tutar. Tutar sıfırdan büyük olmalıdır.';
      notifyListeners();
      return false;
    }

    try {
      final sanitized = updated.copyWith(
        description: updated.description.trim(),
      );
      await _repository.updateTransaction(sanitized);
      _transactions = _transactions
          .map((t) => t.id == sanitized.id ? sanitized : t)
          .toList()
        ..sort((a, b) {
          final cmp = b.date.compareTo(a.date);
          return cmp != 0 ? cmp : b.createdAt.compareTo(a.createdAt);
        });
      _errorMessage = null;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'İşlem güncellenemedi: $e';
      notifyListeners();
      return false;
    }
  }

  Future<bool> deleteTransaction(String id) async {
    try {
      await _repository.deleteTransaction(id);
      _transactions = _transactions.where((t) => t.id != id).toList();
      _errorMessage = null;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'İşlem silinemedi: $e';
      notifyListeners();
      return false;
    }
  }

  Future<bool> saveBudget({
    String? categoryId,
    required DateTime month,
    required int limitKurus,
  }) async {
    if (!validatePositiveKurus(limitKurus)) {
      _errorMessage = 'Bütçe limiti sıfırdan büyük olmalıdır.';
      notifyListeners();
      return false;
    }

    try {
      final monthKey = DateFormatter.monthKey(month);
      final budget = BudgetModel(
        id: _uuid.v4(),
        categoryId: categoryId,
        monthKey: monthKey,
        limitKurus: limitKurus,
        isDemo: false,
      );
      await _repository.upsertBudget(budget);
      _budgets = await _repository.getBudgets();
      _errorMessage = null;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Bütçe kaydedilemedi: $e';
      notifyListeners();
      return false;
    }
  }

  Future<bool> deleteBudget(String id) async {
    try {
      await _repository.deleteBudget(id);
      _budgets = _budgets.where((b) => b.id != id).toList();
      _errorMessage = null;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Bütçe silinemedi: $e';
      notifyListeners();
      return false;
    }
  }

  // ---------------------------------------------------------------------------
  // İsteğe Bağlı Demo Veri Yönetimi & Sıfırlama
  // ---------------------------------------------------------------------------

  Future<void> loadDemoData() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Önce varsa eski demo verilerini temizle ki mükerrer kayıt oluşmasın.
      await _repository.deleteDemoData();
      final seed = DemoDataSeed.generate();
      await _repository.insertTransactionsBatch(seed.transactions);
      await _repository.insertBudgetsBatch(seed.budgets);
      _transactions = await _repository.getTransactions();
      _budgets = await _repository.getBudgets();
    } catch (e) {
      _errorMessage = 'Demo verileri yüklenemedi: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> clearDemoData() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await _repository.deleteDemoData();
      _transactions = await _repository.getTransactions();
      _budgets = await _repository.getBudgets();
    } catch (e) {
      _errorMessage = 'Demo verileri silinemedi: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> clearAllData() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await _repository.clearAllUserData();
      _transactions = [];
      _budgets = [];
    } catch (e) {
      _errorMessage = 'Veriler sıfırlanamadı: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
