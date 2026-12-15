/// İşlem türü: Gelir veya Gider.
enum TransactionType {
  income('income', 'Gelir'),
  expense('expense', 'Gider');

  const TransactionType(this.value, this.label);

  final String value;
  final String label;

  static TransactionType fromValue(String value) {
    return value == 'income' ? TransactionType.income : TransactionType.expense;
  }
}

/// Gelir veya gider işlemini temsil eden veri modeli.
///
/// Floating-point hatalarını önlemek için tutarlar kuruş cinsinden [int] olarak
/// saklanır (örnek: 1250,50 ₺ = 125050 kuruş).
class TransactionModel {
  const TransactionModel({
    required this.id,
    required this.type,
    required this.amountKurus,
    required this.categoryId,
    required this.date,
    required this.description,
    this.isDemo = false,
    required this.createdAt,
  });

  final String id;
  final TransactionType type;
  final int amountKurus;
  final String categoryId;
  final DateTime date;
  final String description;
  final bool isDemo;
  final DateTime createdAt;

  bool get isIncome => type == TransactionType.income;
  bool get isExpense => type == TransactionType.expense;

  TransactionModel copyWith({
    String? id,
    TransactionType? type,
    int? amountKurus,
    String? categoryId,
    DateTime? date,
    String? description,
    bool? isDemo,
    DateTime? createdAt,
  }) {
    return TransactionModel(
      id: id ?? this.id,
      type: type ?? this.type,
      amountKurus: amountKurus ?? this.amountKurus,
      categoryId: categoryId ?? this.categoryId,
      date: date ?? this.date,
      description: description ?? this.description,
      isDemo: isDemo ?? this.isDemo,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, Object?> toMap() {
    return {
      'id': id,
      'type': type.value,
      'amount_kurus': amountKurus,
      'category_id': categoryId,
      'date': date.millisecondsSinceEpoch,
      'description': description,
      'is_demo': isDemo ? 1 : 0,
      'created_at': createdAt.millisecondsSinceEpoch,
    };
  }

  factory TransactionModel.fromMap(Map<String, Object?> map) {
    return TransactionModel(
      id: map['id'] as String,
      type: TransactionType.fromValue(map['type'] as String),
      amountKurus: map['amount_kurus'] as int,
      categoryId: map['category_id'] as String,
      date: DateTime.fromMillisecondsSinceEpoch(map['date'] as int),
      description: (map['description'] as String?) ?? '',
      isDemo: (map['is_demo'] as int? ?? 0) == 1,
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['created_at'] as int),
    );
  }
}
