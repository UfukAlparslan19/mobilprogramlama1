# 🩺 Dart Kod Kliniği — IbrahimARSLAN

SCÜ Şarkışla UBYO | Bilişim Sistemleri ve Teknolojileri Bölümü
**Mobil Programlama I · IbrahimARSLAN**
**Konu:** Dart Tools & Techniques (`dart analyze`, `dart fix`, `dart format`, `analysis_options.yaml`, `dart test`, `dart compile`)

---

## 🎯 Proje Hakkında

**Kod Kliniği**, Dart araçlarının ne yaptığını "kod = hasta" metaforuyla gösteren bir Flutter uygulamasıdır.
Uygulama bir simülasyon değildir. Dart ekibinin kendi araçlarında kullanılan **gerçek motorlarla** çalışır:

| Klinik | Dart aracı | Uygulamadaki karşılığı |
|---|---|---|
| **Muayene** | `dart analyze` | Kod, `package:analyzer`'ın ayrıştırıcısıyla (parser) AST'ye çevrilir; lint kuralları AST üzerinde çalışır |
| **Teşhis** | Tanı (diagnostic) mesajları | info / warning / error düzeyleri, sağlık puanı, çıkış kodu, `--fatal-infos` / `--[no-]fatal-warnings` |
| **Tedavi** | `dart fix --apply` + `dart format` | Otomatik düzeltmeler (öncesi/sonrası) ve gerçek `package:dart_style` biçimlendiricisi (sayfa genişliği 40/80/120) |
| **Reçete** | `analysis_options.yaml` | Kuralları aç/kapat, önem düzeyini değiştir (`analyzer: errors:`), canlı YAML önizlemesi |

Ekranlarda o işlemin **eşdeğer terminal komutu** gösterilir (ör. `$ dart analyze --fatal-infos sepet.dart`).
Aynı motor ayrıca bir **komut satırı aracı** olarak da çalışır ve `dart compile exe` ile tek dosyaya derlenebilir.

### 🧩 Desteklenen kurallar (gerçek dart.dev adlarıyla)

| Kural | Tür | Varsayılan önem | Otomatik düzeltme |
|---|---|---|---|
| `avoid_print` | lint | info | — |
| `unnecessary_new` | lint | info | ✓ |
| `prefer_single_quotes` | lint | info | ✓ |
| `avoid_init_to_null` | lint | info | ✓ |
| `prefer_is_empty` | lint | info | ✓ |
| `prefer_final_locals` | lint | info | ✓ |
| `curly_braces_in_flow_control_structures` | lint | info | ✓ |
| `camel_case_types` | lint | info | — |
| `empty_catches` | lint | info | — |
| `unused_local_variable` | analyzer tanısı | warning | — |
| `dead_code` | analyzer tanısı | info | — |
| Sözdizimi hataları | ayrıştırıcı | error | — |

`// ignore: kural`, `// ignore_for_file: kural` ve `// ignore_for_file: type=lint` yorumları desteklenir.

> Not: Kurallar eğitim amacıyla AST üzerinde, tip çözümlemesi (resolution) yapılmadan uygulanır; gerçek `dart analyze` ile her durumda birebir aynı sonucu vermeyebilir.

---

## 🚀 Kurulum ve Çalıştırma

Gereksinim: Flutter 3.50+ (Dart 3.14+).

```bash
flutter pub get

# Android cihaz/emülatör (Android Studio'dan da açılabilir):
flutter run -d android
```

### Komut satırı aracı (aynı motor)

```bash
dart run bin/kod_klinigi.dart example/hastalar/sepet.dart
dart run bin/kod_klinigi.dart example/hastalar/sessiz_hata.dart --fatal-infos
dart run bin/kod_klinigi.dart example/hastalar/sepet.dart --fix
dart run bin/kod_klinigi.dart example/hastalar/sepet.dart --format --page-width=40
dart run bin/kod_klinigi.dart --help

# Tek dosyalık yerel çalıştırılabilir dosyaya derleme:
dart compile exe bin/kod_klinigi.dart -o build/kod_klinigi
./build/kod_klinigi example/hastalar/saglikli.dart
```

### Testler ve analiz

```bash
flutter analyze          # projenin kendi analysis_options.yaml kurallarıyla
flutter test             # motor + denetleyici + widget testleri
dart format --set-exit-if-changed lib bin test

# Sunumdaki ekran görüntülerini (golden testler) yeniden üretmek için:
flutter test --run-skipped --tags screenshots --update-goldens
```

---

## 📂 Dizin Yapısı

```
v1-2026-ibrahimarslan/
├── lib/
│   ├── main.dart
│   └── src/
│       ├── engine/                 # Saf Dart motor (Flutter içe aktarmaz)
│       │   ├── engine.dart         # ClinicEngine: analyze / fix / format / YAML
│       │   ├── models.dart         # Severity, Finding, AnalysisConfig, AnalysisReport...
│       │   ├── rules/              # Kural kataloğu ve AST ziyaretçisi (visitor)
│       │   ├── ignore_comments.dart
│       │   ├── samples.dart        # Örnek "hastalar"
│       │   ├── source_edit.dart    # dart fix benzeri metin düzenlemeleri
│       │   └── yaml.dart           # analysis_options.yaml üretimi
│       └── ui/                     # Flutter arayüzü (4 ekran + bileşenler)
├── bin/kod_klinigi.dart            # Komut satırı aracı
├── example/hastalar/               # CLI demosu için örnek kodlar
├── test/
│   ├── engine/                     # Motor testleri
│   ├── ui/                         # Denetleyici ve widget testleri
│   └── screenshots/                # Golden testler → sunum görselleri
├── assets/fonts/                   # Inter + JetBrains Mono (OFL lisanslı)
├── analysis_options.yaml           # Projenin kendi analiz ayarları (yorumlu)
└── pubspec.yaml
```

## 📦 Kullanılan paketler

- [`analyzer`](https://pub.dev/packages/analyzer): `dart analyze`'ın kullandığı ayrıştırıcı ve AST
- [`dart_style`](https://pub.dev/packages/dart_style): `dart format`'ın biçimlendirme motoru
- [`args`](https://pub.dev/packages/args): CLI bayrak ayrıştırma
- [`material_ui`](https://pub.dev/packages/material_ui): Material 3 bileşenleri (Flutter 3.50 ile ayrı pakete taşındı)

Fontlar: [Inter](https://rsms.me/inter/) ve [JetBrains Mono](https://www.jetbrains.com/lp/mono/), SIL Open Font License.
