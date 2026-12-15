# 🚀 Mobil Programlama I — Sistem Mimarları Operasyon Merkezi

SCÜ Şarkışla UBYO | Bilişim Sistemleri ve Teknolojileri Bölümü

Bu depo, Mobil Programlama I dersinin resmi **"Çevik (Agile) Operasyon Merkezi"**dir. Dönem boyunca tüm çeviriler, sunumlar, uygulama kodları ve soru-cevap dokümanları bu depo üzerinden, açık kaynak (open-source) sektör standartlarına uygun olarak yönetilecektir.

> **📌 Kısa Özet:** Fork'la → Kendi kopyanda çalış → PR aç → Denetimden geç → Merge. Detaylar aşağıda.

Çeviri yaptığınız .md dosyasının en üstüne mutlaka tıklanabilir bir "İçindekiler (Table of Contents)" menüsü ekleyiniz. Bölüm başlıklarında # ve ## hiyerarşisini doğru kullanın ki, GitHub sol taraftaki otomatik navigasyon menüsünü düzgün çizebilsin.
---

## 📂 Depo Yapısı

Depo **konu bazlı** klasörlerden oluşur. Konular, dart.dev ve docs.flutter.dev menüsündeki sıraya göre **01'den 15'e** numaralanmıştır; numara aynı zamanda konunun hafta numarasıdır. GitHub klasörleri ada göre sıraladığı için liste her zaman bu sırayla görünür.

### 📚 Konu Listesi

| No | Klasör | Konu (resmî dokümantasyon başlığı) |
|:---:|---|---|
| 01 | [`01-dart-introduction-variables-operators-comments`](01-dart-introduction-variables-operators-comments/) | Dart: Introduction, Variables, Operators, Comments |
| 02 | [`02-dart-types-patterns-control-flow-functions`](02-dart-types-patterns-control-flow-functions/) | Dart: Types, Patterns, Control flow, Functions |
| 03 | [`03-dart-metadata-libraries-classes-modifiers`](03-dart-metadata-libraries-classes-modifiers/) | Dart: Metadata, Libraries & imports, Classes & objects, Class modifiers |
| 04 | [`04-dart-concurrency-null-safety-keywords`](04-dart-concurrency-null-safety-keywords/) | Dart: Concurrency, Null safety, Dart keywords, Language versioning |
| 05 | [`05-dart-core-libraries`](05-dart-core-libraries/) | Dart: Core libraries |
| 06 | [`06-dart-effective-dart`](06-dart-effective-dart/) | Dart: Effective Dart |
| 07 | [`07-flutter-introduction-widget-catalog`](07-flutter-introduction-widget-catalog/) | Flutter: Introduction, Widget catalog |
| 08 | [`08-flutter-layout-adaptive-responsive`](08-flutter-layout-adaptive-responsive/) | Flutter: Layout, Adaptive & responsive design |
| 09 | [`09-flutter-design-theming-interactivity`](09-flutter-design-theming-interactivity/) | Flutter: Design & theming, Interactivity |
| 10 | [`10-flutter-assets-media`](10-flutter-assets-media/) | Flutter: Assets & media |
| 11 | [`11-flutter-navigation-routing`](11-flutter-navigation-routing/) | Flutter: Navigation & routing |
| 12 | [`12-flutter-animations-transitions`](12-flutter-animations-transitions/) | Flutter: Animations & transitions |
| 13 | [`13-flutter-accessibility`](13-flutter-accessibility/) | Flutter: Accessibility |
| 14 | [`14-flutter-internationalization`](14-flutter-internationalization/) | Flutter: Internationalization |
| 15 | `15-dart-tools-techniques` | Dart: Tools & techniques |

> Klasör adları **küçük harf**, kelimeler arası **tire (-)**; Türkçe karakter ve boşluk **yok**. Yeni bir konu gerekirse sıradaki numarayla aynı biçimde açılır (örn. `16-...`). Takımlar yeni konu klasörü açmaz, tablodaki klasörü kullanır.

### 🗂️ Bir konu klasörünün içi

Her konu klasöründe **4 içerik türü** bulunur:

```
mobilprogramlama1/
│
├── README.md                                            ← bu dosya
│
├── 01-dart-introduction-variables-operators-comments/   ← KONU
│   ├── ceviri/
│   │   ├── 2026-guz-kodbucuk.md
│   │   └── 2027-guz-yenitakim.md
│   ├── sunum/
│   │   ├── 2026-guz-kodbucuk.pdf
│   │   └── 2027-guz-yenitakim.pdf
│   ├── uygulama/
│   │   ├── v1-2026-kodbucuk/
│   │   │   ├── main.dart
│   │   │   └── README.md
│   │   └── v2-2027-yenitakim/
│   │       ├── main.dart
│   │       └── README.md
│   └── soru-cevap/
│       ├── 2026-guz-kodbucuk.md
│       └── 2027-guz-yenitakim.md
│
├── 02-dart-types-patterns-control-flow-functions/
├── ...
└── 15-dart-tools-techniques/
```

**3 Katmanlı Yapı:**

| Katman | Ne? | Örnek |
|---|---|---|
| **1. Konu** | Müfredat başlığı (sabit, numaralı) | `01-dart-introduction-variables-operators-comments/` |
| **2. İçerik Türü** | `ceviri/`, `sunum/`, `uygulama/`, `soru-cevap/` (hep küçük harf) | `ceviri/` |
| **3. Versiyon** | Yıl + Dönem + Takım Adı | `2026-guz-kodbucuk.md` |

---

## 📝 Dosya İsimlendirme Kuralları

### Çeviri, Sunum, Soru-Cevap için:

```
YIL-DONEM-TAKIMADI.uzanti
```

**Örnekler:**
- `2026-guz-kodbucuk.md`
- `2027-guz-yenitakim.pdf`
- `2028-guz-flutterteam.md`

### Uygulama için:

```
vVERSIYON-YIL-DONEM-TAKIMADI/
```

**Örnekler:**
- `v1-2026-kodbucuk/`
- `v2-2027-yenitakim/`

> ⚠️ **Neden yıl + takım adı?** Çünkü aynı konu her yıl farklı takımlar tarafından işlenir. Yıl ve takım adı olmadan dosyalar karışır.

---

## 🔄 İş Akışı: Görevler Sisteme Nasıl Yüklenir?

Sektördeki gerçek yazılım ekipleri nasıl çalışıyorsa, biz de öyle çalışacağız. Bu depoya **doğrudan dosya yükleme (Push) yetkiniz yoktur.** Görevlerinizi "Fork & Pull Request" akışıyla teslim edersiniz.

### Adım 1: Projeyi Kopyalayın (Fork)

1. Bu sayfanın sağ üst köşesindeki **Fork** butonuna tıklayın.
2. "Create Fork" diyerek bu deponun kopyasını kendi GitHub profilinizde oluşturun.

### Adım 2: Kendi Kopyanızda Çalışın

1. Kendi profilinizdeki kopyaya gidin.
2. Bilgisayarınıza indirin (`git clone`) veya doğrudan GitHub arayüzünden dosya ekleyin.
3. **Doğru klasöre gidin** ve dosyanızı ekleyin.

**📁 Nereye Koyacağım? (Karar Ağacı)**

```
Hangi konuyu işliyorum?
  → Konu Listesi'ndeki numaralı klasör (örn: 01-dart-introduction-variables-operators-comments/)

Hangi tür dosya hazırlıyorum?
  → Çeviri ise: ceviri/
  → Sunum ise: sunum/
  → Uygulama ise: uygulama/
  → Soru-cevap ise: soru-cevap/

Dosya ismim ne olacak?
  → YIL-DONEM-TAKIMADI.md (örn: 2026-guz-kodbucuk.md)
```

### Adım 3: Katkı Talebi (Pull Request) Gönderin

1. Kendi fork'unuzda işinizi bitirin (**Commit & Push**).
2. Kendi deponuzun ana sayfasına gelin.
3. **"Contribute"** → **"Open Pull Request"** seçin.
4. **Hedef:** `mesutpolatgil/mobilprogramlama1` → `main` dalı
5. **PR Başlığı:** `Hafta XX - [Takım Adı] Teslimi` (XX = konu numarası, iki haneli)
   - Örnek: `Hafta 01 - KodBucuk Teslimi`
6. **Açıklama:** Kısaca ne yaptığınızı yazın (3-5 satır).

### Adım 4: Denetim (Code Review)

1. PR açtığınızda **QA takımına** bildirim gider.
2. QA takımı 48 saat içinde PR'ınızı inceler.
3. Eksik veya hatalı yerler varsa **PR üzerinden yorum** yapılır.
4. Gerekli düzeltmeleri yaptıktan sonra tekrar push edin.
5. **Hoca veya asistan** nihai onayı verir ve PR merge edilir.

> ⚠️ **3 tur düzeltmeden sonra hâlâ eksikse** PR reddedilir ve takım o hafta **0 alır.**

---

## 💬 Commit Mesajı Formatı

```
hafta-XX: [TakımAdı] kısa açıklama
```

**Örnekler:**
```
hafta-01: KodBucuk ceviri eklendi
hafta-01: KodBucuk slayt guncellendi
hafta-01: KodBucuk uygulama kodlari eklendi
```

> ❌ **Kabul edilmeyen:** `asdf`, `update`, `değişiklik`, `final`, `son hali`

---

## ✅ PR Öncesi Kontrol Listesi

PR açmadan önce şunları kontrol edin:

- [ ] Doğru konu klasöründe miyim? (Konu Listesi'ndeki numaralı klasör; yeni konu klasörü açmadım)
- [ ] Doğru içerik türünde miyim? (`ceviri/`, `sunum/`, `uygulama/`, `soru-cevap/`)
- [ ] Dosya ismi doğru formatta mı? (`2026-guz-takimadi.md`)
- [ ] Uygulama klasöründe `README.md` var mı?
- [ ] Çeviri dosyasının başında **yasal uyarı** var mı?
- [ ] Commit mesajı standart formatta mı?
- [ ] PR başlığı formatı doğru mu?
- [ ] Başka takımın dosyasına **dokunmadım**, değil mi?

---

## 📎 Örnek Teslim

**Senaryo:** 1. hafta, "KodBucuk" takımı, "Dart: Introduction, Variables, Operators, Comments" konusu.

**Ekleyeceği dosyalar:**

```
01-dart-introduction-variables-operators-comments/
  ├── ceviri/
  │   └── 2026-guz-kodbucuk.md
  ├── sunum/
  │   └── 2026-guz-kodbucuk.pdf
  ├── uygulama/
  │   └── v1-2026-kodbucuk/
  │       ├── main.dart
  │       └── README.md
  └── soru-cevap/
      └── 2026-guz-kodbucuk.md
```

**Commit mesajları:**
```
hafta-01: KodBucuk ceviri eklendi
hafta-01: KodBucuk slayt eklendi
hafta-01: KodBucuk uygulama kodlari eklendi
```

**PR başlığı:**
```
Hafta 01 - KodBucuk Teslimi
```

---

## 📅 Teslim Kuralları

| Kural | Detay |
|---|---|
| **Deadline** | Sunumdan önceki **Cuma 23:59** |
| **Geç Teslim** | 24 saat içinde %20 kırılır, sonrası kabul edilmez |
| **PR Hedefi** | `main` dalı |
| **PR Başlığı** | `Hafta XX - [Takım Adı] Teslimi` |
| **Commit Formatı** | `hafta-XX: TakimAdi ne-yaptim` |

---

## 📜 Yasal Uyarı ve Telif

Bu depo altındaki içerikler **eğitim amacıyla** hazırlanmaktadır.

Öğrenci takımları tarafından hazırlanan **tüm çeviri dosyalarının en üstünde** şu ibare yer almak zorundadır:

> **Uyarı:** Bu içerik, SCÜ Şarkışla UBYO Mobil Programlama I dersi kapsamında tamamen eğitim amaçlı çevrilmiş ve derlenmiştir. Orijinal dokümantasyon kaynakları (dart.dev, docs.flutter.dev) kendi orijinal lisanslarına (BSD-3-Clause, CC-BY 4.0) tabidir. Bu çalışmanın hiçbir ticari amacı yoktur.

**Yasal uyarı olmayan çeviri PR'ları reddedilir.**

---

## 🎯 İlk Göreviniz

1. **Takım kurun** (3-4 kişi, sınıf temsilcisi koordine eder).
2. **Konu seçin** (Konu Listesi'ndeki 15 konudan biri).
3. **GitHub Issues** sekmesinde, sınıf temsilcisinin açtığı *"Dönem İçi Konu Dağılım Listesi"* başlığı altına **yorum olarak** yazın.
4. İlk sunumunuzdan önceki **Cuma 23:59**'a kadar ilk PR'ınızı açın.

---

## 📞 İletişim

- **Teknik sorular:** GitHub Discussions (WhatsApp değil!)
- **Acil durumlar:** [Hoca/Asistan e-posta]
- **PR incelemesi:** QA takımı + hoca

---

Tüm takımlara mühendislik simülasyonunda başarılar dilerim.
**Kodunuz bug'sız, render'ınız pürüzsüz olsun!**
