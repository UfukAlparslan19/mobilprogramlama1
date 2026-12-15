import 'package:finance_utils/finance_utils.dart';
import 'package:finans360/core/constants/app_constants.dart';
import 'package:finans360/core/database/finance_repository.dart';
import 'package:finans360/core/utils/currency_formatter.dart';
import 'package:finans360/core/utils/date_formatter.dart';
import 'package:finans360/models/budget_model.dart';
import 'package:finans360/models/category_model.dart';
import 'package:finans360/models/transaction_model.dart';
import 'package:finans360/providers/finance_provider.dart';
import 'package:finans360/providers/settings_provider.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakePersistentRepository implements FinanceRepository {
  final List<CategoryModel> categories = List.of(kDefaultCategories);
  final List<TransactionModel> transactions = [];
  final List<BudgetModel> budgets = [];
  bool shouldThrowOnLoad = false;

  @override
  Future<List<CategoryModel>> getCategories() async {
    if (shouldThrowOnLoad) throw Exception('DB okuma hatası');
    return List.of(categories);
  }

  @override
  Future<List<TransactionModel>> getTransactions() async {
    if (shouldThrowOnLoad) throw Exception('DB okuma hatası');
    final copy = List<TransactionModel>.from(transactions);
    copy.sort((a, b) => b.date.compareTo(a.date));
    return copy;
  }

  @override
  Future<List<BudgetModel>> getBudgets() async {
    if (shouldThrowOnLoad) throw Exception('DB okuma hatası');
    return List.of(budgets);
  }

  @override
  Future<void> insertTransaction(TransactionModel transaction) async {
    transactions.removeWhere((t) => t.id == transaction.id);
    transactions.add(transaction);
  }

  @override
  Future<void> insertTransactionsBatch(List<TransactionModel> items) async {
    for (final tx in items) {
      await insertTransaction(tx);
    }
  }

  @override
  Future<void> updateTransaction(TransactionModel transaction) async {
    final idx = transactions.indexWhere((t) => t.id == transaction.id);
    if (idx != -1) transactions[idx] = transaction;
  }

  @override
  Future<void> deleteTransaction(String id) async {
    transactions.removeWhere((t) => t.id == id);
  }

  @override
  Future<void> upsertBudget(BudgetModel budget) async {
    final idx = budgets.indexWhere(
      (b) => b.monthKey == budget.monthKey && b.categoryId == budget.categoryId,
    );
    if (idx != -1) {
      budgets[idx] = budget.copyWith(id: budgets[idx].id);
    } else {
      budgets.add(budget);
    }
  }

  @override
  Future<void> insertBudgetsBatch(List<BudgetModel> items) async {
    for (final b in items) {
      await upsertBudget(b);
    }
  }

  @override
  Future<void> deleteBudget(String id) async {
    budgets.removeWhere((b) => b.id == id);
  }

  @override
  Future<void> deleteDemoData() async {
    transactions.removeWhere((t) => t.isDemo);
    budgets.removeWhere((b) => b.isDemo);
  }

  @override
  Future<void> clearAllUserData() async {
    transactions.clear();
    budgets.clear();
  }
}

void main() {
  setUpAll(() async {
    await initializeDateFormatting('tr_TR');
  });

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('Model SQLite map serileştirme (round-trip) testleri', () {
    test('TransactionModel toMap/fromMap ve null açıklama güvenliği', () {
      final now = DateTime(2026, 11, 21, 14, 30);
      final tx = TransactionModel(
        id: 'tx-1',
        type: TransactionType.expense,
        amountKurus: 125050,
        categoryId: 'cat_food',
        date: now,
        description: 'Market Alışverişi',
        isDemo: true,
        createdAt: now,
      );

      final restored = TransactionModel.fromMap(tx.toMap());
      expect(restored.id, 'tx-1');
      expect(restored.type, TransactionType.expense);
      expect(restored.amountKurus, 125050);
      expect(restored.categoryId, 'cat_food');
      expect(restored.description, 'Market Alışverişi');
      expect(restored.isDemo, isTrue);

      final nullDescMap = Map<String, Object?>.from(tx.toMap())
        ..['description'] = null;
      expect(TransactionModel.fromMap(nullDescMap).description, '');
    });

    test('BudgetModel genel aylık (null categoryId) ve kategori bütçesi', () {
      const overall = BudgetModel(
        id: 'b-1',
        categoryId: null,
        monthKey: '2026-11',
        limitKurus: 4500000,
      );
      final restoredOverall = BudgetModel.fromMap(overall.toMap());
      expect(restoredOverall.isMonthlyOverall, isTrue);
      expect(restoredOverall.categoryId, isNull);
      expect(restoredOverall.limitKurus, 4500000);

      const catBudget = BudgetModel(
        id: 'b-2',
        categoryId: 'cat_shopping',
        monthKey: '2026-11',
        limitKurus: 450000,
        isDemo: true,
      );
      final restoredCat = BudgetModel.fromMap(catBudget.toMap());
      expect(restoredCat.isMonthlyOverall, isFalse);
      expect(restoredCat.categoryId, 'cat_shopping');
      expect(restoredCat.isDemo, isTrue);
    });

    test('CategoryModel toMap/fromMap', () {
      final cat = kDefaultCategories.first;
      final restored = CategoryModel.fromMap(cat.toMap());
      expect(restored.id, cat.id);
      expect(restored.name, cat.name);
      expect(restored.iconKey, cat.iconKey);
      expect(restored.colorValue, cat.colorValue);
      expect(restored.type, cat.type);
    });
  });

  group('Gelir & Gider tam CRUD, kalıcılık ve analiz QA testleri', () {
    test('Gelir ekleme, düzenleme, silme ve yeniden başlatmada veri kalıcılığı',
        () async {
      final repo = _FakePersistentRepository();
      final provider = FinanceProvider(repository: repo);
      await provider.initialize();
      final now = DateTime.now();

      // Gelir ekle
      expect(
        await provider.addTransaction(
          type: TransactionType.income,
          amountKurus: 5000000, // 50.000,00 TL
          categoryId: 'cat_salary',
          date: now,
          description: 'Maaş',
        ),
        isTrue,
      );
      expect(provider.totalIncomeKurus, 5000000);
      expect(provider.totalBalanceKurus, 5000000);

      // Gelir düzenle
      final original = provider.transactions.first;
      expect(
        await provider.updateTransaction(
          original.copyWith(amountKurus: 5500000, description: 'Güncel Maaş'),
        ),
        isTrue,
      );
      expect(provider.totalIncomeKurus, 5500000);
      expect(provider.transactions.first.description, 'Güncel Maaş');

      // Uygulama kapatılıp açıldığında (yeni provider) verilerin korunması
      final reopenedProvider = FinanceProvider(repository: repo);
      await reopenedProvider.initialize();
      expect(reopenedProvider.transactions.length, 1);
      expect(reopenedProvider.totalIncomeKurus, 5500000);

      // Gelir sil
      expect(await reopenedProvider.deleteTransaction(original.id), isTrue);
      expect(reopenedProvider.transactions, isEmpty);
      expect(reopenedProvider.totalIncomeKurus, 0);
      expect(reopenedProvider.totalBalanceKurus, 0);
    });

    test('Gider ekleme, düzenleme, silme ve kategori bazlı analiz doğruluğu',
        () async {
      final repo = _FakePersistentRepository();
      final provider = FinanceProvider(repository: repo);
      await provider.initialize();
      final now = DateTime.now();

      await provider.addTransaction(
        type: TransactionType.expense,
        amountKurus: 300000, // 3.000 TL
        categoryId: 'cat_food',
        date: now,
        description: 'Market',
      );
      await provider.addTransaction(
        type: TransactionType.expense,
        amountKurus: 100000, // 1.000 TL
        categoryId: 'cat_transport',
        date: now,
        description: 'Ulaşım',
      );

      expect(provider.totalExpenseKurus, 400000);
      expect(provider.totalBalanceKurus, -400000);

      final breakdown = provider.expenseBreakdownForMonth(now);
      expect(breakdown.length, 2);
      expect(breakdown.first.category.id, 'cat_food');
      expect(breakdown.first.sharePercentage, closeTo(75.0, 0.01));
      expect(breakdown.last.sharePercentage, closeTo(25.0, 0.01));

      // Gider düzenle (Ulaşım 1.000 -> 3.000 TL, toplam 6.000 TL -> %50 / %50)
      final transportTx =
          provider.transactions.firstWhere((t) => t.categoryId == 'cat_transport');
      await provider.updateTransaction(
        transportTx.copyWith(amountKurus: 300000),
      );
      final updatedBreakdown = provider.expenseBreakdownForMonth(now);
      expect(updatedBreakdown.first.sharePercentage, closeTo(50.0, 0.01));
      expect(updatedBreakdown.last.sharePercentage, closeTo(50.0, 0.01));

      // Gider sil
      await provider.deleteTransaction(transportTx.id);
      expect(provider.totalExpenseKurus, 300000);
    });

    test('Aylık genel bütçe, kategori bütçesi, uyarı ve aşım durumları',
        () async {
      final repo = _FakePersistentRepository();
      final provider = FinanceProvider(repository: repo);
      await provider.initialize();
      final now = DateTime.now();

      await provider.saveBudget(
        categoryId: null,
        month: now,
        limitKurus: 1000000, // 10.000 TL
      );
      await provider.saveBudget(
        categoryId: 'cat_food',
        month: now,
        limitKurus: 200000, // 2.000 TL
      );

      // 1.700 TL harcama -> kategori %85 (warning), genel %17 (safe)
      await provider.addTransaction(
        type: TransactionType.expense,
        amountKurus: 170000,
        categoryId: 'cat_food',
        date: now,
        description: 'Market 1',
      );

      final overall1 = provider.overallBudgetProgressForMonth(now)!;
      final cat1 = provider.categoryBudgetProgressForMonth(now).first;
      expect(overall1.status, BudgetHealthStatus.safe);
      expect(overall1.remainingKurus, 830000);
      expect(cat1.status, BudgetHealthStatus.warning);
      expect(cat1.isExceeded, isFalse);

      // +500 TL harcama -> kategori 2.200 TL > 2.000 TL (exceeded)
      await provider.addTransaction(
        type: TransactionType.expense,
        amountKurus: 50000,
        categoryId: 'cat_food',
        date: now,
        description: 'Market 2',
      );
      final cat2 = provider.categoryBudgetProgressForMonth(now).first;
      expect(cat2.isExceeded, isTrue);
      expect(cat2.status, BudgetHealthStatus.exceeded);
      expect(cat2.remainingKurus, -20000);

      // Aynı ay+kategori için bütçe güncelleme (upsert)
      await provider.saveBudget(
        categoryId: 'cat_food',
        month: now,
        limitKurus: 300000,
      );
      expect(provider.categoryBudgetProgressForMonth(now).length, 1);
      expect(
        provider.categoryBudgetProgressForMonth(now).first.isExceeded,
        isFalse,
      );

      // Bütçe silme
      await provider.deleteBudget(cat2.budget.id);
      expect(provider.categoryBudgetProgressForMonth(now), isEmpty);
    });

    test('Grafik serileri (haftalık 7 gün ve 6 aylık) ile önceki ay farkı',
        () async {
      final repo = _FakePersistentRepository();
      final provider = FinanceProvider(repository: repo);
      await provider.initialize();

      final now = DateTime.now();
      final prevMonth = DateFormatter.previousMonth(now);

      await provider.addTransaction(
        type: TransactionType.income,
        amountKurus: 1000000,
        categoryId: 'cat_salary',
        date: prevMonth,
        description: 'Geçen ay maaş',
      );
      await provider.addTransaction(
        type: TransactionType.expense,
        amountKurus: 400000,
        categoryId: 'cat_food',
        date: prevMonth,
        description: 'Geçen ay gider',
      );

      await provider.addTransaction(
        type: TransactionType.income,
        amountKurus: 1200000,
        categoryId: 'cat_salary',
        date: now,
        description: 'Bu ay maaş',
      );
      await provider.addTransaction(
        type: TransactionType.expense,
        amountKurus: 500000,
        categoryId: 'cat_food',
        date: now,
        description: 'Bu ay gider',
      );

      expect(provider.incomeChangeVsPreviousMonth(now), closeTo(20.0, 0.01));
      expect(provider.expenseChangeVsPreviousMonth(now), closeTo(25.0, 0.01));
      expect(provider.monthlyCashflowSeries(monthCount: 6).length, 6);
      expect(provider.weeklyExpenseSeries().length, 7);
      expect(provider.weeklyExpenseSeries().last.expenseKurus, 500000);
    });

    test('Veritabanı okuma hatasında uygulama çökmez ve errorMessage set edilir',
        () async {
      final repo = _FakePersistentRepository()..shouldThrowOnLoad = true;
      final provider = FinanceProvider(repository: repo);
      await provider.initialize();

      expect(provider.errorMessage, isNotNull);
      expect(provider.isLoading, isFalse);
      expect(provider.transactions, isEmpty);
    });
  });

  group('SettingsProvider SharedPreferences kalıcılık testleri', () {
    test('Profil, para birimi ve tema ayarları saklanır ve geri yüklenir',
        () async {
      final settings1 = SettingsProvider();
      await settings1.loadSettings();
      expect(settings1.currency, SupportedCurrency.tryLira);
      expect(settings1.isDarkMode, isTrue);

      await settings1.updateUserProfile(
        name: 'Ahmet Yılmaz',
        subtitle: 'Yazılım Mühendisi',
      );
      await settings1.updateCurrency(SupportedCurrency.eur);
      await settings1.setDarkMode(false);
      await settings1.markFirstLaunchCompleted();

      // Yeni instance ile SharedPreferences'tan tekrar yükle
      final settings2 = SettingsProvider();
      await settings2.loadSettings();
      expect(settings2.userName, 'Ahmet Yılmaz');
      expect(settings2.userSubtitle, 'Yazılım Mühendisi');
      expect(settings2.currency, SupportedCurrency.eur);
      expect(settings2.isDarkMode, isFalse);
      expect(settings2.hasCompletedFirstLaunch, isTrue);

      // Sıfırlama
      await settings2.resetPreferences();
      expect(settings2.userName, AppConstants.defaultUserName);
      expect(settings2.currency, SupportedCurrency.tryLira);
      expect(settings2.isDarkMode, isTrue);
    });

    test('CurrencyFormatter kuruş değerlerini doğru biçimlendirir', () {
      expect(
        CurrencyFormatter.formatKurus(125050),
        '1.250,50 ₺',
      );
      expect(
        CurrencyFormatter.formatKurus(
          -125050,
          currency: SupportedCurrency.tryLira,
          showSign: true,
        ),
        '-1.250,50 ₺',
      );
      expect(
        CurrencyFormatter.formatKurus(
          50000,
          currency: SupportedCurrency.usd,
          showSign: true,
        ),
        '+\$500,00',
      );
    });
  });
}
