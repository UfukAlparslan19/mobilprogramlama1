import 'package:sqflite/sqflite.dart';

import '../../models/budget_model.dart';
import '../../models/category_model.dart';
import '../../models/transaction_model.dart';
import 'database_helper.dart';

/// Finansal veri erişimi için soyut depo arayüzü.
abstract class FinanceRepository {
  Future<List<CategoryModel>> getCategories();
  Future<List<TransactionModel>> getTransactions();
  Future<List<BudgetModel>> getBudgets();

  Future<void> insertTransaction(TransactionModel transaction);
  Future<void> insertTransactionsBatch(List<TransactionModel> transactions);
  Future<void> updateTransaction(TransactionModel transaction);
  Future<void> deleteTransaction(String id);

  Future<void> upsertBudget(BudgetModel budget);
  Future<void> insertBudgetsBatch(List<BudgetModel> budgets);
  Future<void> deleteBudget(String id);

  Future<void> deleteDemoData();
  Future<void> clearAllUserData();
}

/// [DatabaseHelper] üzerinden çalışan SQLite depo uygulaması.
class SqliteFinanceRepository implements FinanceRepository {
  SqliteFinanceRepository({DatabaseHelper? dbHelper})
      : _dbHelper = dbHelper ?? DatabaseHelper.instance;

  final DatabaseHelper _dbHelper;

  @override
  Future<List<CategoryModel>> getCategories() async {
    final db = await _dbHelper.database;
    final rows = await db.query(DatabaseHelper.tableCategories);
    if (rows.isEmpty) {
      // Güvenlik ağı: kategoriler boşsa varsayılanları yeniden yükle.
      final batch = db.batch();
      for (final category in kDefaultCategories) {
        batch.insert(
          DatabaseHelper.tableCategories,
          category.toMap(),
          conflictAlgorithm: ConflictAlgorithm.ignore,
        );
      }
      await batch.commit(noResult: true);
      return List<CategoryModel>.from(kDefaultCategories);
    }
    return rows.map(CategoryModel.fromMap).toList();
  }

  @override
  Future<List<TransactionModel>> getTransactions() async {
    final db = await _dbHelper.database;
    final rows = await db.query(
      DatabaseHelper.tableTransactions,
      orderBy: 'date DESC, created_at DESC',
    );
    return rows.map(TransactionModel.fromMap).toList();
  }

  @override
  Future<List<BudgetModel>> getBudgets() async {
    final db = await _dbHelper.database;
    final rows = await db.query(
      DatabaseHelper.tableBudgets,
      orderBy: 'month_key DESC',
    );
    return rows.map(BudgetModel.fromMap).toList();
  }

  @override
  Future<void> insertTransaction(TransactionModel transaction) async {
    final db = await _dbHelper.database;
    await db.insert(
      DatabaseHelper.tableTransactions,
      transaction.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  @override
  Future<void> insertTransactionsBatch(
    List<TransactionModel> transactions,
  ) async {
    if (transactions.isEmpty) return;
    final db = await _dbHelper.database;
    final batch = db.batch();
    for (final tx in transactions) {
      batch.insert(
        DatabaseHelper.tableTransactions,
        tx.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }
    await batch.commit(noResult: true);
  }

  @override
  Future<void> updateTransaction(TransactionModel transaction) async {
    final db = await _dbHelper.database;
    await db.update(
      DatabaseHelper.tableTransactions,
      transaction.toMap(),
      where: 'id = ?',
      whereArgs: [transaction.id],
    );
  }

  @override
  Future<void> deleteTransaction(String id) async {
    final db = await _dbHelper.database;
    await db.delete(
      DatabaseHelper.tableTransactions,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  @override
  Future<void> upsertBudget(BudgetModel budget) async {
    final db = await _dbHelper.database;
    // Aynı ay ve kategori için mevcut kayıt varsa güncelle, yoksa ekle.
    final existing = budget.categoryId == null
        ? await db.query(
            DatabaseHelper.tableBudgets,
            where: 'month_key = ? AND category_id IS NULL',
            whereArgs: [budget.monthKey],
          )
        : await db.query(
            DatabaseHelper.tableBudgets,
            where: 'month_key = ? AND category_id = ?',
            whereArgs: [budget.monthKey, budget.categoryId],
          );

    if (existing.isNotEmpty) {
      final existingId = existing.first['id'] as String;
      await db.update(
        DatabaseHelper.tableBudgets,
        budget.copyWith(id: existingId).toMap(),
        where: 'id = ?',
        whereArgs: [existingId],
      );
    } else {
      await db.insert(
        DatabaseHelper.tableBudgets,
        budget.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }
  }

  @override
  Future<void> insertBudgetsBatch(List<BudgetModel> budgets) async {
    if (budgets.isEmpty) return;
    for (final budget in budgets) {
      await upsertBudget(budget);
    }
  }

  @override
  Future<void> deleteBudget(String id) async {
    final db = await _dbHelper.database;
    await db.delete(
      DatabaseHelper.tableBudgets,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  @override
  Future<void> deleteDemoData() async {
    final db = await _dbHelper.database;
    await db.transaction((txn) async {
      await txn.delete(
        DatabaseHelper.tableTransactions,
        where: 'is_demo = ?',
        whereArgs: [1],
      );
      await txn.delete(
        DatabaseHelper.tableBudgets,
        where: 'is_demo = ?',
        whereArgs: [1],
      );
    });
  }

  @override
  Future<void> clearAllUserData() async {
    final db = await _dbHelper.database;
    await db.transaction((txn) async {
      await txn.delete(DatabaseHelper.tableTransactions);
      await txn.delete(DatabaseHelper.tableBudgets);
    });
  }
}
