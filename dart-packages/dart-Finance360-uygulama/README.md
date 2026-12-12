# Finans360 — Kişisel Finans Yönetimi Mobil Uygulaması

**Finans360**, Flutter ve Dart ile geliştirilmiş, yerel SQLite veritabanı kullanan, koyu tema ağırlıklı modern bir kişisel finans yönetimi mobil uygulamasıdır. Kullanıcıların gelirlerini, giderlerini, aylık/kategori bazlı bütçelerini ve finansal analizlerini tamamen cihaz üzerinde güvenle takip etmesini sağlar.

---

## Öne Çıkan Özellikler

- **Premium Koyu Finans Tasarımı**: `#10172D` koyu lacivert arka plan, `#192440` yuvarlatılmış kartlar, mor-mavi-turkuaz gradient hero kartları, gelirlerde yeşil (`#35C98A`) ve giderlerde kırmızı/mercan (`#FF647C`) vurgular, isteğe bağlı açık tema desteği.
- **Animasyonlu Açılış Ekranı (Splash Screen)**: Özel Finans360 logosu, gradient arka plan ve akıcı başlangıç geçişi.
- **Dashboard**: Kullanıcıya özel karşılama, toplam bakiye/gelir/gider/tasarruf oranı kartı, hızlı gelir & gider ekleme butonları, son 6 aylık harcama çubuk grafiği, kategori bazlı gider dağılımı ve son işlemler listesi.
- **İşlemler (Transactions)**: Tüm gelir ve gider hareketleri, arama, gelir/gider filtresi, tarih aralığı filtresi (Tümü, Bu Ay, Son 7 Gün, Geçen Ay, Özel Tarih), kategori filtresi, kaydırarak silme, işlem detay sayfası ve düzenleme.
- **İşlem Ekleme & Düzenleme**: Gelir/Gider seçici, kuruş hassasiyetli tutar girişi, hızlı tutar butonları, görsel kategori seçici, tarih seçici, açıklama ve sıkı form doğrulaması (boş, sıfır veya negatif tutarlar kabul edilmez).
- **Bütçe Yönetimi (Budget)**: Aylık genel bütçe ve kategori bazlı bütçe limitleri, harcanan ve kalan tutarlar, ilerleme çubukları ve **bütçe aşımı uyarıları**.
- **Raporlar (Reports)**: Aylık net tasarruf ve önceki ayla yüzdesel karşılaştırma, haftalık harcama çubuk grafiği, 6 aylık gelir-gider çizgi grafiği ve etkileşimli kategori bazlı pasta/halka grafik.
- **Ayarlar (Settings)**: Profil bilgisi düzenleme, para birimi seçimi (`₺ TRY`, `$ USD`, `€ EUR`), koyu/açık tema geçişi, isteğe bağlı demo verilerini yükleme/silme, tüm verileri sıfırlama ve uygulama hakkında bilgisi.
- **Gizlilik ve Yerel Depolama**: Banka hesabı entegrasyonu yoktur ve hiçbir finansal veri üçüncü taraf sunuculara gönderilmez.
- **Kuruş Bazlı Tamsayı Hesaplama**: Floating-point yuvarlama hatalarını önlemek için tüm parasal tutarlar SQLite'ta ve hesaplamalarda kuruş cinsinden `int` olarak saklanır (örnek: `1.250,50 ₺ = 125050`).

---

## Proje Mimarisi

Uygulama **feature-based ve katmanlı** bir mimariyle yapılandırılmıştır:

```text
Finans360/
├── lib/
│   ├── main.dart
│   ├── app.dart
│   ├── core/
│   │   ├── constants/        # Renk paleti, gradientler, para birimleri
│   │   ├── database/         # SQLite DatabaseHelper, Repository ve opsiyonel demo seed
│   │   ├── theme/            # Özel koyu ve açık Material 3 temaları
│   │   ├── utils/            # Kuruş/TL ve Türkçe tarih biçimlendiriciler
│   │   └── widgets/          # Yeniden kullanılabilir kart, rozet, logo ve durum bileşenleri
│   ├── models/               # TransactionModel, CategoryModel, BudgetModel, UserSettingsModel
│   ├── providers/            # FinanceProvider ve SettingsProvider (ChangeNotifier)
│   └── features/
│       ├── splash/           # Açılış ekranı
│       ├── navigation/       # Yüzen alt navigasyon çubuğu + hızlı ekleme kabuğu
│       ├── dashboard/        # Ana sayfa ve özet grafik bileşenleri
│       ├── transactions/     # İşlem listesi, detay ve ekleme/düzenleme ekranları
│       ├── budget/           # Aylık ve kategori bütçe ekranı ve düzenleyicisi
│       ├── reports/          # Haftalık, aylık ve kategori grafik ekranları
│       └── settings/         # Tercihler, tema, demo veri ve sıfırlama ekranı
├── packages/
│   └── finance_utils/        # Bağımsız yerel Dart hesaplama, bütçe ve doğrulama paketi
│       ├── lib/
│       │   ├── finance_utils.dart
│       │   └── src/
│       │       ├── calculations.dart
│       │       ├── budget_helpers.dart
│       │       └── validators.dart
│       ├── test/
│       │   └── finance_utils_test.dart
│       └── pubspec.yaml
└── test/
    ├── qa_core_logic_test.dart # CRUD, kalıcılık, bütçe, ayarlar ve model serileştirme QA testleri
    └── widget_test.dart        # Provider, form doğrulama ve 320px küçük ekran UI widget testleri
```

---

## Kullanılan Dart Paketleri ve Görevleri

| Paket | Sürüm | Görevi |
| :--- | :--- | :--- |
| **`sqflite`** | `^2.4.2` | Gelirler, giderler, kategoriler ve bütçeler için kalıcı yerel SQLite veritabanı yönetimi. |
| **`fl_chart`** | `^1.3.1` | Aylık harcama çubuk grafiği, haftalık harcama grafiği, aylık gelir-gider çizgi grafiği ve kategori pasta/halka grafikleri. |
| **`provider`** | `^6.1.5+1` | `FinanceProvider` ve `SettingsProvider` ile temiz, reaktif state management. |
| **`intl`** | `^0.20.3` | Türkçe (`tr_TR`) tarih, ay/gün adları ve para birimi biçimlendirme. |
| **`shared_preferences`** | `^2.5.5` | Kullanıcı adı, para birimi tercihi, koyu/açık tema ve ilk açılış durumunun cihazda saklanması. |
| **`uuid`** | `^4.6.0` | Her işlem ve bütçe kaydı için benzersiz `v4` kimlik (ID) üretimi. |
| **`finance_utils`** *(yerel path package)* | `1.0.0` | Saf Dart finansal hesaplama, bütçe kontrolü ve tutar doğrulama paketi (`packages/finance_utils`). |

---

## Yerel `finance_utils` Paketi

`pubspec.yaml` içerisine path dependency olarak eklenmiştir:

```yaml
dependencies:
  finance_utils:
    path: packages/finance_utils
```

Sağladığı ve ana uygulama tarafından aktif olarak kullanılan fonksiyonlar:
- `calculateTotalIncome`, `calculateTotalExpense`, `calculateNetBalance`
- `calculateSavingsRate`, `calculateCategoryShare`, `calculatePercentageChange`
- `calculateRemainingBudget`, `isBudgetExceeded`, `calculateBudgetUsageRatio`, `calculateClampedBudgetProgress`, `calculateBudgetUsagePercentage`, `evaluateBudgetStatus`
- `parseAmountToKurus`, `validatePositiveKurus`, `validateAmountInput`, `validateDescription`, `formatKurusForInput`

---

## Kurulum ve Çalıştırma

### Gereksinimler
- **Flutter SDK**: `3.35.0` veya üzeri (Dart `3.9.2+`)
- **Android**: Android Studio / Android SDK (API 21+) ve bir Android emülatör veya fiziksel cihaz
- **iOS** *(isteğe bağlı, macOS)*: Xcode ve CocoaPods

### 1. Ortamı ve Bağımlılıkları Hazırlama

```bash
# Flutter ortamını doğrula
flutter doctor

# Yerel finance_utils paketinin bağımlılıklarını yükle
cd packages/finance_utils
dart pub get
cd ../..

# Ana uygulamanın bağımlılıklarını yükle
flutter pub get
```

### 2. Kod Analizi ve Testleri Çalıştırma

```bash
# Ana uygulama statik analizi
flutter analyze

# Yerel finance_utils paketi analizi ve birim testleri
cd packages/finance_utils
dart analyze
dart test
cd ../..

# Ana uygulama tüm birim, QA ve widget testleri
flutter test
```

### 3. Uygulamayı Çalıştırma ve Derleme

```bash
# Bağlı cihazları ve emülatörleri listele
flutter devices

# Geliştirme (debug) modunda çalıştır
flutter run

# Belirli bir cihazda çalıştır
flutter run -d <cihaz_id>

# Android APK oluştur (release)
flutter build apk --release

# iOS derlemesi oluştur (macOS üzerinde)
flutter build ios --release
```

### 4. İlk Açılış ve Demo Verileri
- Uygulama ilk açıldığında kullanıcıya **"Demo Verileriyle Başla"** veya **"Boş Hesapla Başla"** seçeneği sunulur.
- Örnek demo verileri veritabanında `is_demo = 1` bayrağıyla ayrıştırılır; **Dashboard** üst bandından veya **Ayarlar > Demo Verilerini Sil** seçeneğinden kullanıcının kendi gerçek kayıtlarına dokunmadan tek dokunuşla silinebilir.
