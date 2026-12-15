/// Aylık genel veya kategori bazlı bütçe modeli.
///
/// [categoryId] değeri `null` ise ilgili ayın genel bütçe limitini temsil eder.
class BudgetModel {
  const BudgetModel({
    required this.id,
    this.categoryId,
    required this.monthKey,
    required this.limitKurus,
    this.isDemo = false,
  });

  final String id;
  final String? categoryId;
  final String monthKey;
  final int limitKurus;
  final bool isDemo;

  bool get isMonthlyOverall => categoryId == null;

  BudgetModel copyWith({
    String? id,
    String? categoryId,
    bool clearCategoryId = false,
    String? monthKey,
    int? limitKurus,
    bool? isDemo,
  }) {
    return BudgetModel(
      id: id ?? this.id,
      categoryId: clearCategoryId ? null : (categoryId ?? this.categoryId),
      monthKey: monthKey ?? this.monthKey,
      limitKurus: limitKurus ?? this.limitKurus,
      isDemo: isDemo ?? this.isDemo,
    );
  }

  Map<String, Object?> toMap() {
    return {
      'id': id,
      'category_id': categoryId,
      'month_key': monthKey,
      'limit_kurus': limitKurus,
      'is_demo': isDemo ? 1 : 0,
    };
  }

  factory BudgetModel.fromMap(Map<String, Object?> map) {
    return BudgetModel(
      id: map['id'] as String,
      categoryId: map['category_id'] as String?,
      monthKey: map['month_key'] as String,
      limitKurus: map['limit_kurus'] as int,
      isDemo: (map['is_demo'] as int? ?? 0) == 1,
    );
  }
}
