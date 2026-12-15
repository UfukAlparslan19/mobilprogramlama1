import 'package:flutter/material.dart';

import 'transaction_model.dart';

/// Gelir veya gider kategorisini temsil eden veri modeli.
class CategoryModel {
  const CategoryModel({
    required this.id,
    required this.name,
    required this.iconKey,
    required this.colorValue,
    required this.type,
    this.isDefault = true,
  });

  final String id;
  final String name;
  final String iconKey;
  final int colorValue;
  final TransactionType type;
  final bool isDefault;

  Color get color => Color(colorValue);

  IconData get icon => categoryIconFromKey(iconKey);

  Map<String, Object?> toMap() {
    return {
      'id': id,
      'name': name,
      'icon_key': iconKey,
      'color_value': colorValue,
      'type': type.value,
      'is_default': isDefault ? 1 : 0,
    };
  }

  factory CategoryModel.fromMap(Map<String, Object?> map) {
    return CategoryModel(
      id: map['id'] as String,
      name: map['name'] as String,
      iconKey: map['icon_key'] as String,
      colorValue: map['color_value'] as int,
      type: TransactionType.fromValue(map['type'] as String),
      isDefault: (map['is_default'] as int? ?? 1) == 1,
    );
  }
}

/// Tree-shaking uyumlu sabit ikon eşlemesi.
const Map<String, IconData> kCategoryIcons = {
  'food': Icons.restaurant_rounded,
  'housing': Icons.home_work_rounded,
  'transport': Icons.directions_car_rounded,
  'shopping': Icons.shopping_bag_rounded,
  'health': Icons.medical_services_rounded,
  'entertainment': Icons.movie_creation_rounded,
  'education': Icons.school_rounded,
  'bills': Icons.receipt_long_rounded,
  'other_expense': Icons.grid_view_rounded,
  'salary': Icons.account_balance_wallet_rounded,
  'freelance': Icons.laptop_mac_rounded,
  'investment': Icons.trending_up_rounded,
  'bonus': Icons.card_giftcard_rounded,
  'other_income': Icons.payments_rounded,
};

IconData categoryIconFromKey(String key) {
  return kCategoryIcons[key] ?? Icons.category_rounded;
}

/// İlk kurulumda veritabanına eklenen varsayılan kategoriler.
const List<CategoryModel> kDefaultCategories = [
  // Gider kategorileri
  CategoryModel(
    id: 'cat_food',
    name: 'Yemek & Market',
    iconKey: 'food',
    colorValue: 0xFFFF9F43,
    type: TransactionType.expense,
  ),
  CategoryModel(
    id: 'cat_housing',
    name: 'Kira & Ev',
    iconKey: 'housing',
    colorValue: 0xFF438CF5,
    type: TransactionType.expense,
  ),
  CategoryModel(
    id: 'cat_bills',
    name: 'Faturalar',
    iconKey: 'bills',
    colorValue: 0xFF5C7CFA,
    type: TransactionType.expense,
  ),
  CategoryModel(
    id: 'cat_transport',
    name: 'Ulaşım',
    iconKey: 'transport',
    colorValue: 0xFF25C9D0,
    type: TransactionType.expense,
  ),
  CategoryModel(
    id: 'cat_shopping',
    name: 'Alışveriş',
    iconKey: 'shopping',
    colorValue: 0xFF7568F5,
    type: TransactionType.expense,
  ),
  CategoryModel(
    id: 'cat_health',
    name: 'Sağlık',
    iconKey: 'health',
    colorValue: 0xFFFF647C,
    type: TransactionType.expense,
  ),
  CategoryModel(
    id: 'cat_entertainment',
    name: 'Eğlence',
    iconKey: 'entertainment',
    colorValue: 0xFFC06CF5,
    type: TransactionType.expense,
  ),
  CategoryModel(
    id: 'cat_education',
    name: 'Eğitim',
    iconKey: 'education',
    colorValue: 0xFF4DABF7,
    type: TransactionType.expense,
  ),
  CategoryModel(
    id: 'cat_other_expense',
    name: 'Diğer Gider',
    iconKey: 'other_expense',
    colorValue: 0xFF8E9AB8,
    type: TransactionType.expense,
  ),

  // Gelir kategorileri
  CategoryModel(
    id: 'cat_salary',
    name: 'Maaş',
    iconKey: 'salary',
    colorValue: 0xFF35C98A,
    type: TransactionType.income,
  ),
  CategoryModel(
    id: 'cat_freelance',
    name: 'Serbest Çalışma',
    iconKey: 'freelance',
    colorValue: 0xFF20C997,
    type: TransactionType.income,
  ),
  CategoryModel(
    id: 'cat_investment',
    name: 'Yatırım',
    iconKey: 'investment',
    colorValue: 0xFF25C9D0,
    type: TransactionType.income,
  ),
  CategoryModel(
    id: 'cat_bonus',
    name: 'Prim & Ek Gelir',
    iconKey: 'bonus',
    colorValue: 0xFF438CF5,
    type: TransactionType.income,
  ),
  CategoryModel(
    id: 'cat_other_income',
    name: 'Diğer Gelir',
    iconKey: 'other_income',
    colorValue: 0xFF66D9A3,
    type: TransactionType.income,
  ),
];
