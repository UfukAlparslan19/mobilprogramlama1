import 'package:sqflite/sqflite.dart';

import '../../models/category_model.dart';

/// Finans360 yerel SQLite veritabanı yöneticisi.
///
/// Gelirler, giderler, kategoriler ve bütçeler cihaz üzerinde kalıcı olarak
/// saklanır; üçüncü taraf sunuculara gönderilmez.
class DatabaseHelper {
  DatabaseHelper._();

  static final DatabaseHelper instance = DatabaseHelper._();

  static const String _dbName = 'finans360_v1.db';
  static const int _dbVersion = 1;

  static const String tableCategories = 'categories';
  static const String tableTransactions = 'transactions';
  static const String tableBudgets = 'budgets';

  Database? _database;

  Future<Database> get database async {
    final existing = _database;
    if (existing != null && existing.isOpen) {
      return existing;
    }
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final databasesPath = await getDatabasesPath();
    final dbPath = '$databasesPath/$_dbName';

    return openDatabase(
      dbPath,
      version: _dbVersion,
      onConfigure: (db) async {
        await db.execute('PRAGMA foreign_keys = ON');
      },
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $tableCategories (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        icon_key TEXT NOT NULL,
        color_value INTEGER NOT NULL,
        type TEXT NOT NULL,
        is_default INTEGER NOT NULL DEFAULT 1
      )
    ''');

    await db.execute('''
      CREATE TABLE $tableTransactions (
        id TEXT PRIMARY KEY,
        type TEXT NOT NULL,
        amount_kurus INTEGER NOT NULL,
        category_id TEXT NOT NULL,
        date INTEGER NOT NULL,
        description TEXT NOT NULL DEFAULT '',
        is_demo INTEGER NOT NULL DEFAULT 0,
        created_at INTEGER NOT NULL,
        FOREIGN KEY (category_id) REFERENCES $tableCategories (id)
      )
    ''');

    await db.execute('''
      CREATE INDEX idx_transactions_date ON $tableTransactions (date DESC)
    ''');

    await db.execute('''
      CREATE TABLE $tableBudgets (
        id TEXT PRIMARY KEY,
        category_id TEXT,
        month_key TEXT NOT NULL,
        limit_kurus INTEGER NOT NULL,
        is_demo INTEGER NOT NULL DEFAULT 0,
        FOREIGN KEY (category_id) REFERENCES $tableCategories (id)
      )
    ''');

    await db.execute('''
      CREATE INDEX idx_budgets_month ON $tableBudgets (month_key)
    ''');

    // Varsayılan Türkçe gelir ve gider kategorilerini ekle.
    final batch = db.batch();
    for (final category in kDefaultCategories) {
      batch.insert(
        tableCategories,
        category.toMap(),
        conflictAlgorithm: ConflictAlgorithm.ignore,
      );
    }
    await batch.commit(noResult: true);
  }

  Future<void> close() async {
    final db = _database;
    if (db != null && db.isOpen) {
      await db.close();
      _database = null;
    }
  }
}
