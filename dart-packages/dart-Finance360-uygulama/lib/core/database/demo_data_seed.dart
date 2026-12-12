import 'package:uuid/uuid.dart';

import '../../models/budget_model.dart';
import '../../models/transaction_model.dart';
import '../utils/date_formatter.dart';

/// İlk açılışta kullanıcının isteğine bağlı olarak yüklenebilen gerçekçi
/// Türkçe demo finans verilerini üretir.
abstract final class DemoDataSeed {
  static const _uuid = Uuid();

  static ({List<TransactionModel> transactions, List<BudgetModel> budgets})
      generate({DateTime? referenceDate}) {
    final now = referenceDate ?? DateTime.now();
    final today = DateTime(now.year, now.month, now.day, 12, 0);
    final transactions = <TransactionModel>[];

    void addTx({
      required TransactionType type,
      required int amountKurus,
      required String categoryId,
      required DateTime date,
      required String description,
    }) {
      transactions.add(
        TransactionModel(
          id: _uuid.v4(),
          type: type,
          amountKurus: amountKurus,
          categoryId: categoryId,
          date: date,
          description: description,
          isDemo: true,
          createdAt: date,
        ),
      );
    }

    // 1) Mevcut ay için detaylı ve haftalık grafiği dolduran işlemler
    final currentMonthStart = DateTime(now.year, now.month, 1, 10, 0);

    addTx(
      type: TransactionType.income,
      amountKurus: 6450000, // 64.500,00 TL
      categoryId: 'cat_salary',
      date: currentMonthStart.add(const Duration(days: 0)),
      description: 'Aylık Maaş Ödemesi',
    );
    addTx(
      type: TransactionType.income,
      amountKurus: 1125000, // 11.250,00 TL
      categoryId: 'cat_freelance',
      date: today.subtract(const Duration(days: 5)),
      description: 'Mobil Uygulama Danışmanlığı',
    );
    addTx(
      type: TransactionType.income,
      amountKurus: 340000, // 3.400,00 TL
      categoryId: 'cat_investment',
      date: today.subtract(const Duration(days: 3)),
      description: 'Fon & Temettü Getirisi',
    );

    // Giderler (son 7 gün ve mevcut ay içine yayılı)
    addTx(
      type: TransactionType.expense,
      amountKurus: 1850000, // 18.500,00 TL
      categoryId: 'cat_housing',
      date: currentMonthStart.add(const Duration(days: 1)),
      description: 'Ev Kirası ve Aidat',
    );
    addTx(
      type: TransactionType.expense,
      amountKurus: 268550, // 2.685,50 TL
      categoryId: 'cat_bills',
      date: currentMonthStart.add(const Duration(days: 3)),
      description: 'Elektrik, Su ve Fiber İnternet',
    );
    addTx(
      type: TransactionType.expense,
      amountKurus: 184500, // 1.845,00 TL
      categoryId: 'cat_food',
      date: today.subtract(const Duration(days: 6)),
      description: 'Haftalık Market Alışverişi',
    );
    addTx(
      type: TransactionType.expense,
      amountKurus: 92000, // 920,00 TL
      categoryId: 'cat_transport',
      date: today.subtract(const Duration(days: 5)),
      description: 'Akaryakıt ve HGS Yükleme',
    );
    addTx(
      type: TransactionType.expense,
      amountKurus: 345000, // 3.450,00 TL
      categoryId: 'cat_shopping',
      date: today.subtract(const Duration(days: 4)),
      description: 'Kışlık Mont ve Ayakkabı',
    );
    addTx(
      type: TransactionType.expense,
      amountKurus: 129000, // 1.290,00 TL
      categoryId: 'cat_education',
      date: today.subtract(const Duration(days: 3)),
      description: 'Online Yazılım Kursu',
    );
    addTx(
      type: TransactionType.expense,
      amountKurus: 148050, // 1.480,50 TL
      categoryId: 'cat_food',
      date: today.subtract(const Duration(days: 2)),
      description: 'Restoran & Kahve Harcamaları',
    );
    addTx(
      type: TransactionType.expense,
      amountKurus: 86500, // 865,00 TL
      categoryId: 'cat_health',
      date: today.subtract(const Duration(days: 2)),
      description: 'Eczane ve Vitamin Takviyesi',
    );
    addTx(
      type: TransactionType.expense,
      amountKurus: 115000, // 1.150,00 TL
      categoryId: 'cat_entertainment',
      date: today.subtract(const Duration(days: 1)),
      description: 'Sinema, Konser ve Dijital Üyelikler',
    );
    addTx(
      type: TransactionType.expense,
      amountKurus: 215000, // 2.150,00 TL
      categoryId: 'cat_shopping',
      date: today.subtract(const Duration(days: 1)),
      description: 'Kulaklık ve Aksesuar',
    );
    addTx(
      type: TransactionType.expense,
      amountKurus: 64250, // 642,50 TL
      categoryId: 'cat_food',
      date: today,
      description: 'Süpermarket Günlük Alışveriş',
    );
    addTx(
      type: TransactionType.expense,
      amountKurus: 38500, // 385,00 TL
      categoryId: 'cat_transport',
      date: today,
      description: 'Şehir İçi Ulaşım & Taksi',
    );

    // 2) Önceki 5 ay için özet geçmiş veriler (6 aylık grafik & karşılaştırma için)
    final historicalMonths = [
      (
        monthsAgo: 1,
        salary: 6450000,
        extra: 850000,
        housing: 1850000,
        food: 685000,
        bills: 254000,
        transport: 215000,
        shopping: 410000,
        entertainment: 195000,
      ),
      (
        monthsAgo: 2,
        salary: 6200000,
        extra: 620000,
        housing: 1850000,
        food: 640000,
        bills: 230000,
        transport: 198000,
        shopping: 325000,
        entertainment: 165000,
      ),
      (
        monthsAgo: 3,
        salary: 6200000,
        extra: 940000,
        housing: 1750000,
        food: 710000,
        bills: 245000,
        transport: 240000,
        shopping: 480000,
        entertainment: 220000,
      ),
      (
        monthsAgo: 4,
        salary: 6000000,
        extra: 450000,
        housing: 1750000,
        food: 590000,
        bills: 218000,
        transport: 175000,
        shopping: 290000,
        entertainment: 145000,
      ),
      (
        monthsAgo: 5,
        salary: 6000000,
        extra: 720000,
        housing: 1750000,
        food: 615000,
        bills: 225000,
        transport: 190000,
        shopping: 350000,
        entertainment: 170000,
      ),
    ];

    for (final item in historicalMonths) {
      final mDate = DateTime(now.year, now.month - item.monthsAgo, 5, 11, 0);
      addTx(
        type: TransactionType.income,
        amountKurus: item.salary,
        categoryId: 'cat_salary',
        date: mDate,
        description: 'Aylık Maaş Ödemesi',
      );
      addTx(
        type: TransactionType.income,
        amountKurus: item.extra,
        categoryId: 'cat_freelance',
        date: mDate.add(const Duration(days: 10)),
        description: 'Proje Ek Geliri',
      );
      addTx(
        type: TransactionType.expense,
        amountKurus: item.housing,
        categoryId: 'cat_housing',
        date: mDate.add(const Duration(days: 1)),
        description: 'Kira ve Aidat',
      );
      addTx(
        type: TransactionType.expense,
        amountKurus: item.food,
        categoryId: 'cat_food',
        date: mDate.add(const Duration(days: 6)),
        description: 'Aylık Market & Gıda',
      );
      addTx(
        type: TransactionType.expense,
        amountKurus: item.bills,
        categoryId: 'cat_bills',
        date: mDate.add(const Duration(days: 8)),
        description: 'Faturalar',
      );
      addTx(
        type: TransactionType.expense,
        amountKurus: item.transport,
        categoryId: 'cat_transport',
        date: mDate.add(const Duration(days: 12)),
        description: 'Ulaşım Giderleri',
      );
      addTx(
        type: TransactionType.expense,
        amountKurus: item.shopping,
        categoryId: 'cat_shopping',
        date: mDate.add(const Duration(days: 15)),
        description: 'Kişisel Alışveriş',
      );
      addTx(
        type: TransactionType.expense,
        amountKurus: item.entertainment,
        categoryId: 'cat_entertainment',
        date: mDate.add(const Duration(days: 18)),
        description: 'Sosyal Aktiviteler',
      );
    }

    // 3) Mevcut ay için bütçeler (genel aylık bütçe + kategori bazlı bütçeler)
    final currentMonthKey = DateFormatter.monthKey(now);
    final budgets = <BudgetModel>[
      BudgetModel(
        id: _uuid.v4(),
        categoryId: null, // Genel aylık bütçe
        monthKey: currentMonthKey,
        limitKurus: 4500000, // 45.000 TL
        isDemo: true,
      ),
      BudgetModel(
        id: _uuid.v4(),
        categoryId: 'cat_food',
        monthKey: currentMonthKey,
        limitKurus: 500000, // 5.000 TL
        isDemo: true,
      ),
      BudgetModel(
        id: _uuid.v4(),
        categoryId: 'cat_shopping',
        monthKey: currentMonthKey,
        limitKurus: 450000, // 4.500 TL (mevcut harcama 5.600 TL -> bütçe aşımı örneği!)
        isDemo: true,
      ),
      BudgetModel(
        id: _uuid.v4(),
        categoryId: 'cat_transport',
        monthKey: currentMonthKey,
        limitKurus: 250000, // 2.500 TL
        isDemo: true,
      ),
      BudgetModel(
        id: _uuid.v4(),
        categoryId: 'cat_entertainment',
        monthKey: currentMonthKey,
        limitKurus: 150000, // 1.500 TL
        isDemo: true,
      ),
      BudgetModel(
        id: _uuid.v4(),
        categoryId: 'cat_bills',
        monthKey: currentMonthKey,
        limitKurus: 320000, // 3.200 TL
        isDemo: true,
      ),
    ];

    return (transactions: transactions, budgets: budgets);
  }
}
