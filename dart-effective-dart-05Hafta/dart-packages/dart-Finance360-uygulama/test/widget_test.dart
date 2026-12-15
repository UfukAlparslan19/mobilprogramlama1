import 'package:finance_utils/finance_utils.dart';
import 'package:finans360/app.dart';
import 'package:finans360/core/database/demo_data_seed.dart';
import 'package:finans360/core/database/finance_repository.dart';
import 'package:finans360/features/navigation/main_shell.dart';
import 'package:finans360/features/transactions/add_edit_transaction_screen.dart';
import 'package:finans360/models/budget_model.dart';
import 'package:finans360/models/category_model.dart';
import 'package:finans360/models/transaction_model.dart';
import 'package:finans360/providers/finance_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Testlerde SQLite bağımlılığı olmadan çalışan bellek içi depo.
class InMemoryFinanceRepository implements FinanceRepository {
  InMemoryFinanceRepository({
    List<TransactionModel>? initialTransactions,
    List<BudgetModel>? initialBudgets,
  })  : _transactions = List<TransactionModel>.from(initialTransactions ?? []),
        _budgets = List<BudgetModel>.from(initialBudgets ?? []);

  final List<CategoryModel> _categories = List<CategoryModel>.from(
    kDefaultCategories,
  );
  final List<TransactionModel> _transactions;
  final List<BudgetModel> _budgets;

  @override
  Future<List<CategoryModel>> getCategories() async => List.of(_categories);

  @override
  Future<List<TransactionModel>> getTransactions() async {
    final copy = List<TransactionModel>.from(_transactions);
    copy.sort((a, b) => b.date.compareTo(a.date));
    return copy;
  }

  @override
  Future<List<BudgetModel>> getBudgets() async => List.of(_budgets);

  @override
  Future<void> insertTransaction(TransactionModel transaction) async {
    _transactions.removeWhere((t) => t.id == transaction.id);
    _transactions.add(transaction);
  }

  @override
  Future<void> insertTransactionsBatch(
    List<TransactionModel> transactions,
  ) async {
    for (final tx in transactions) {
      await insertTransaction(tx);
    }
  }

  @override
  Future<void> updateTransaction(TransactionModel transaction) async {
    final idx = _transactions.indexWhere((t) => t.id == transaction.id);
    if (idx != -1) {
      _transactions[idx] = transaction;
    }
  }

  @override
  Future<void> deleteTransaction(String id) async {
    _transactions.removeWhere((t) => t.id == id);
  }

  @override
  Future<void> upsertBudget(BudgetModel budget) async {
    final idx = _budgets.indexWhere(
      (b) => b.monthKey == budget.monthKey && b.categoryId == budget.categoryId,
    );
    if (idx != -1) {
      _budgets[idx] = budget.copyWith(id: _budgets[idx].id);
    } else {
      _budgets.add(budget);
    }
  }

  @override
  Future<void> insertBudgetsBatch(List<BudgetModel> budgets) async {
    for (final b in budgets) {
      await upsertBudget(b);
    }
  }

  @override
  Future<void> deleteBudget(String id) async {
    _budgets.removeWhere((b) => b.id == id);
  }

  @override
  Future<void> deleteDemoData() async {
    _transactions.removeWhere((t) => t.isDemo);
    _budgets.removeWhere((b) => b.isDemo);
  }

  @override
  Future<void> clearAllUserData() async {
    _transactions.clear();
    _budgets.clear();
  }
}

void main() {
  setUpAll(() async {
    await initializeDateFormatting('tr_TR');
  });

  setUp(() {
    SharedPreferences.setMockInitialValues({
      'finans360_first_launch_done': true,
    });
  });

  group('FinanceProvider iş mantığı testleri', () {
    test('Gelir, gider, net bakiye ve tasarruf oranı kuruş hassasiyetiyle hesaplanır',
        () async {
      final repo = InMemoryFinanceRepository();
      final provider = FinanceProvider(repository: repo);
      await provider.initialize();

      final addedIncome = await provider.addTransaction(
        type: TransactionType.income,
        amountKurus: 1000000, // 10.000,00 TL
        categoryId: 'cat_salary',
        date: DateTime.now(),
        description: 'Maaş',
      );
      final addedExpense = await provider.addTransaction(
        type: TransactionType.expense,
        amountKurus: 125050, // 1.250,50 TL
        categoryId: 'cat_food',
        date: DateTime.now(),
        description: 'Market',
      );

      expect(addedIncome, isTrue);
      expect(addedExpense, isTrue);
      expect(provider.totalIncomeKurus, 1000000);
      expect(provider.totalExpenseKurus, 125050);
      expect(provider.totalBalanceKurus, 874950);
      expect(provider.overallSavingsRate, closeTo(87.495, 0.01));
    });

    test('Geçersiz veya negatif tutarlar reddedilir', () async {
      final repo = InMemoryFinanceRepository();
      final provider = FinanceProvider(repository: repo);
      await provider.initialize();

      final zeroResult = await provider.addTransaction(
        type: TransactionType.expense,
        amountKurus: 0,
        categoryId: 'cat_food',
        date: DateTime.now(),
        description: 'Geçersiz',
      );
      final negResult = await provider.addTransaction(
        type: TransactionType.expense,
        amountKurus: -500,
        categoryId: 'cat_food',
        date: DateTime.now(),
        description: 'Negatif',
      );

      expect(zeroResult, isFalse);
      expect(negResult, isFalse);
      expect(provider.transactions, isEmpty);
    });

    test('Demo verileri yüklenip kullanıcı verisine dokunmadan silinebilir',
        () async {
      final repo = InMemoryFinanceRepository();
      final provider = FinanceProvider(repository: repo);
      await provider.initialize();

      await provider.loadDemoData();
      expect(provider.hasDemoData, isTrue);
      expect(provider.transactions, isNotEmpty);

      await provider.addTransaction(
        type: TransactionType.income,
        amountKurus: 50000,
        categoryId: 'cat_bonus',
        date: DateTime.now(),
        description: 'Gerçek Gelir',
      );

      await provider.clearDemoData();
      expect(provider.hasDemoData, isFalse);
      expect(provider.transactions.length, 1);
      expect(provider.transactions.first.description, 'Gerçek Gelir');
    });

    test('Bütçe aşımı ve kalan tutar finance_utils ile doğru hesaplanır',
        () async {
      final repo = InMemoryFinanceRepository();
      final provider = FinanceProvider(repository: repo);
      await provider.initialize();
      final now = DateTime.now();

      await provider.saveBudget(
        categoryId: 'cat_food',
        month: now,
        limitKurus: 200000, // 2.000 TL
      );
      await provider.addTransaction(
        type: TransactionType.expense,
        amountKurus: 250000, // 2.500 TL
        categoryId: 'cat_food',
        date: now,
        description: 'Market Alışverişi',
      );

      final catBudgets = provider.categoryBudgetProgressForMonth(now);
      expect(catBudgets.length, 1);
      expect(catBudgets.first.isExceeded, isTrue);
      expect(catBudgets.first.remainingKurus, -50000);
      expect(catBudgets.first.status, BudgetHealthStatus.exceeded);
    });
  });

  group('Finans360 UI, Responsive & QA widget testleri', () {
    testWidgets('Ana kabuk ve tüm sekmeler boş veriyle hatasız açılır',
        (tester) async {
      final repo = InMemoryFinanceRepository();

      await tester.pumpWidget(
        Finans360App(
          repository: repo,
          homeOverride: const MainShell(),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('TOPLAM BAKİYE'), findsOneWidget);
      expect(find.text('Gelir Ekle'), findsOneWidget);
      expect(find.text('Gider Ekle'), findsOneWidget);

      await tester.tap(find.text('İşlemler'));
      await tester.pumpAndSettle();
      expect(find.text('Henüz kayıtlı işlem bulunmuyor'), findsOneWidget);

      await tester.tap(find.text('Bütçe'));
      await tester.pumpAndSettle();
      expect(find.text('Kategori Bütçeleri'), findsOneWidget);

      await tester.tap(find.text('Raporlar'));
      await tester.pumpAndSettle();
      expect(find.text('AYLIK NET TASARRUF'), findsOneWidget);

      await tester.tap(find.text('Ayarlar'));
      await tester.pumpAndSettle();
      expect(find.text('Para Birimi'), findsOneWidget);
      expect(find.text('Koyu Tema'), findsOneWidget);
    });

    testWidgets(
      'Küçük ekran (320x568) üzerinde gerçek verilerle tüm sekmelerde taşma olmaz',
      (tester) async {
        tester.view.physicalSize = const Size(320, 568);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        final seed = DemoDataSeed.generate();
        final repo = InMemoryFinanceRepository(
          initialTransactions: seed.transactions,
          initialBudgets: seed.budgets,
        );

        await tester.pumpWidget(
          Finans360App(
            repository: repo,
            homeOverride: const MainShell(),
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);

        // İşlemler sekmesi
        await tester.tap(find.text('İşlemler'));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);

        // Bütçe sekmesi (aşım uyarısı görünmeli ve taşma olmamalı)
        await tester.tap(find.text('Bütçe'));
        await tester.pumpAndSettle();
        expect(find.text('Bütçe Aşımı Uyarısı'), findsOneWidget);
        expect(tester.takeException(), isNull);

        // Raporlar sekmesi (tüm fl_chart grafikleri)
        await tester.tap(find.text('Raporlar'));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);

        // Ayarlar sekmesi
        await tester.tap(find.text('Ayarlar'));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'İşlem ekleme formu doğrulama yapar ve geçerli tutarı kuruş olarak kaydeder',
      (tester) async {
        final repo = InMemoryFinanceRepository();

        await tester.pumpWidget(
          Finans360App(
            repository: repo,
            homeOverride: const AddEditTransactionScreen(),
          ),
        );
        await tester.pumpAndSettle();

        // Boş tutarla kaydetmeyi dene -> doğrulama hatası çıkmalı
        final saveButton = find.text('Gider İşlemini Kaydet');
        await tester.ensureVisible(saveButton);
        await tester.tap(saveButton);
        await tester.pumpAndSettle();
        expect(find.text('Lütfen bir tutar girin.'), findsOneWidget);

        // Geçerli Türkçe tutar ve açıklama gir
        final fields = find.byType(TextFormField);
        await tester.enterText(fields.at(0), '1250,50');
        await tester.enterText(fields.at(1), 'QA Market Alışverişi');
        await tester.pumpAndSettle();

        await tester.ensureVisible(saveButton);
        await tester.tap(saveButton);
        await tester.pumpAndSettle();

        final savedTx = await repo.getTransactions();
        expect(savedTx.length, 1);
        expect(savedTx.first.amountKurus, 125050);
        expect(savedTx.first.description, 'QA Market Alışverişi');
        expect(savedTx.first.type, TransactionType.expense);
      },
    );

    testWidgets('Ayarlar ekranında tema geçişi canlı olarak çalışır',
        (tester) async {
      final repo = InMemoryFinanceRepository();

      await tester.pumpWidget(
        Finans360App(
          repository: repo,
          homeOverride: const MainShell(),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Ayarlar'));
      await tester.pumpAndSettle();

      final themeSwitch = find.byType(Switch);
      expect(themeSwitch, findsOneWidget);
      await tester.tap(themeSwitch);
      await tester.pumpAndSettle();

      final context = tester.element(find.byType(MainShell));
      expect(
        Provider.of<FinanceProvider>(context, listen: false).isInitialized,
        isTrue,
      );
      expect(find.text('Açık tema aktif'), findsOneWidget);
    });
  });
}
