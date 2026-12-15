> **Uyarı:** Bu içerik, SCÜ Şarkışla UBYO Mobil Programlama I dersi kapsamında tamamen eğitim amaçlı çevrilmiş ve derlenmiştir. Orijinal dokümantasyon kaynakları (dart.dev, docs.flutter.dev) kendi orijinal lisanslarına (BSD-3-Clause, CC-BY 4.0) tabidir. Bu çalışmanın hiçbir ticari amacı yoktur.

# Dart Araçları ve Teknikler (Tools & Techniques) — Konu Anlatımı

**Mobil Programlama I · IbrahimARSLAN** · Konu: Dart Tools & Techniques (IDE/editörler, DevTools, DartPad, `dart` komut satırı araçları, statik analiz, test ve hata ayıklama)

Bu belge, [dart.dev/tools](https://dart.dev/tools) altındaki "Tools & techniques" bölümünün Türkçe çevirisidir. Kod blokları, komut ve bayrak adları orijinalinde bırakılmıştır. Çok uzun katalog sayfaları (Linter kuralları, Tanı mesajları) özet/hibrit olarak çevrilmiş; tam listeler için ilgili bölümlerdeki bağlantılara bakınız.

## İçindekiler

**Genel Bakış**

1. [Araçlar](#1-araçlar)

**Editörler ve Hata Ayıklayıcılar**

2. [IntelliJ ve Android Studio](#2-intellij-ve-android-studio)
3. [Visual Studio Code](#3-visual-studio-code)
4. [Analyzer Performans Sorunlarını Giderme](#4-analyzer-performans-sorunlarını-giderme)
5. [Dart DevTools](#5-dart-devtools)
6. [DartPad](#6-dartpad)
7. [DartPad Sorun Giderme](#7-dartpad-sorun-giderme)

**Komut Satırı Araçları — Dart SDK**

8. [Dart SDK'ya Genel Bakış](#8-dart-sdkya-genel-bakış)
9. [dart: Dart Komut Satırı Aracı](#9-dart-dart-komut-satırı-aracı)
10. [dart analyze](#10-dart-analyze)
11. [dart build](#11-dart-build)
12. [dart compile](#12-dart-compile)
13. [dart create](#13-dart-create)
14. [dart doc](#14-dart-doc)
15. [dart fix](#15-dart-fix)
16. [dart format](#16-dart-format)
17. [dart info](#17-dart-info)
18. [dart install](#18-dart-install)
19. [dart migrate](#19-dart-migrate)
20. [dart pub](#20-dart-pub)
21. [dart run](#21-dart-run)
22. [dart test](#22-dart-test)
23. [dartaotruntime](#23-dartaotruntime)
24. [Deneysel Özellik Bayrakları](#24-deneysel-özellik-bayrakları)

**Diğer Komut Satırı Araçları**

25. [build_runner](#25-build_runner)
26. [package:skills](#26-packageskills)
27. [webdev](#27-webdev)

**Statik Analiz**

28. [Statik Analizi Özelleştirme](#28-statik-analizi-özelleştirme)
29. [Tip Yükseltme Hatalarını Düzeltme](#29-tip-yükseltme-hatalarını-düzeltme)
30. [Linter Kuralları](#30-linter-kuralları)
31. [Analyzer Eklentileri (Plugins)](#31-analyzer-eklentileri-plugins)
32. [Tanı (Diagnostic) Mesajları](#32-tanı-diagnostic-mesajları)

**Test ve Optimizasyon**

33. [Dart ile Test Yazma](#33-dart-ile-test-yazma)
34. [Dart Web Uygulamalarında Hata Ayıklama](#34-dart-web-uygulamalarında-hata-ayıklama)

---

## 1. Araçlar

> **Kaynak:** <https://dart.dev/tools>

Dart dilini destekleyen araçlar.

Uygulama geliştirmeye hazır olduğunuzda, uygulama türünüze uygun SDK ve araçları edinin. Hangi araçlara ihtiyacınız olduğundan emin değilseniz **Flutter SDK'yı edinin.**

| Uygulama türü                | Başlangıç yönergeleri                                                  | Araç bilgileri                                                                                                                         |
|------------------------------|------------------------------------------------------------------------|----------------------------------------------------------------------------------------------------------------------------------------|
| Flutter (mobil ve daha fazlası) | [Flutter'ı yükleyin](https://docs.flutter.dev/get-started/install)  | [Flutter araçları](https://docs.flutter.dev/using-ide)                                                                                 |
| Web uygulaması (Flutter dışı) | [Dart SDK'yı yükleyin](https://dart.dev/tools/sdk)                    | [Genel amaçlı araçlar](https://dart.dev/tools#general-purpose-tools) ve [web araçları](https://dart.dev/tools#web)                    |
| Sunucu veya komut satırı     | [Dart SDK'yı yükleyin](https://dart.dev/tools/sdk)                     | [Genel amaçlı araçlar](https://dart.dev/tools#general-purpose-tools) ve [özel amaçlı araçlar](https://dart.dev/tools#server)          |

> [!NOTE]
> Flutter SDK, Dart SDK'nın tamamını içerir.

### Genel amaçlı araçlar

Aşağıdaki araçlar Dart dilini tüm platformlarda destekler.

* [DartPad](https://dart.dev/tools#dartpad)
* [IDE'ler ve editörler](https://dart.dev/tools#editors)
* [Komut satırı araçları](https://dart.dev/tools#cli)

#### DartPad

![DartPad Hello World](https://dart.dev/assets/img/dartpad-hello.png)

[DartPad](https://dart.dev/tools/dartpad), Dart sözdizimini öğrenmek ve Dart dil özelliklerini denemek için indirme gerektirmeyen harika bir yoldur. `dart:io` gibi VM kütüphaneleri dışındaki Dart çekirdek kütüphanelerini destekler.

#### IDE'ler ve editörler

Dart eklentileri (plugin), yaygın olarak kullanılan şu IDE'ler için mevcuttur.

* [**Android Studio**](https://dart.dev/tools/jetbrains-plugin)
* [**IntelliJ IDEA (ve diğer JetBrains IDE'leri)**](https://dart.dev/tools/jetbrains-plugin)
* [**Visual Studio Code**](https://dart.dev/tools/vs-code)

Dart topluluğu sayesinde aşağıdaki Dart eklentileri de mevcuttur.

* [**Emacs**](https://github.com/nex3/dart-mode)
* [**Vim**](https://github.com/dart-lang/dart-vim-plugin)
* [**Eclipse**](https://github.com/dart4e/dart4e)

Belirli Dart uzantıları bulunmayan, [LSP destekli editörler](https://microsoft.github.io/language-server-protocol/implementors/tools/) için bir [Language Server Protocol uygulaması](https://github.com/dart-lang/sdk/blob/main/pkg/analysis_server/tool/lsp_spec/README.md) da mevcuttur.

#### Komut satırı araçları

Dart SDK, aşağıdaki genel amaçlı `dart` aracını içerir:

- [`dart`](https://dart.dev/tools/dart-tool): Dart kodunu oluşturmak, biçimlendirmek, analiz etmek, test etmek, belgelemek, derlemek ve çalıştırmak, ayrıca [pub paket yöneticisiyle](https://dart.dev/tools/pub/packages) çalışmak için bir komut satırı arayüzü (CLI).

#### Hata ayıklama

- [Dart DevTools](https://dart.dev/tools/dart-devtools): Hata ayıklama ve performans araçları paketi.

### Web uygulamaları geliştirmeye yönelik araç

Aşağıdaki araç, web uygulamaları geliştirmeyi destekler:

- [`webdev`](https://dart.dev/tools/webdev): Dart web uygulamalarını derlemek ve sunmak için bir CLI.

### Komut satırı uygulamaları ve sunucular geliştirmeye yönelik araçlar

Aşağıdaki araçlar, komut satırı uygulamalarının ve sunucuların geliştirilmesini veya çalıştırılmasını destekler:

- [`dart run`](https://dart.dev/tools/dart-run): Derlenmemiş Dart komut satırı uygulamalarını ve bazı snapshot türlerini çalıştırmak için `dart run` komutunu kullanın.

- [`dartaotruntime`](https://dart.dev/tools/dartaotruntime): AOT snapshot'larını çalıştırmak için bu Dart çalışma zamanını (runtime) kullanın.

---

## 2. IntelliJ ve Android Studio

> **Kaynak:** <https://dart.dev/tools/jetbrains-plugin>

Dart eklentisini (plugin) IntelliJ Platform tabanlı çeşitli IDE'lerle kullanın.

Dart eklentisi, IntelliJ Platform tabanlı IDE'lere Dart desteği ekler. Bu IDE'ler, belirli geliştirme teknolojilerine özgü özellikler sunar. Dart geliştirme için hangi JetBrains IDE'sini seçerseniz seçin, bu sayfada hızla başlamanıza yardımcı olacak ve ihtiyaç duyduğunuzda daha fazla bilgi bulabileceğiniz kaynaklar yer alır.

### Başlangıç

IDE ve Dart SDK henüz yüklü değilse önce onları edinin. Ardından Dart eklentisini yükleyin ve Dart SDK'nın nerede olduğunu eklentiye bildirin.

#### IDE'yi indirin

Henüz bir JetBrains IDE'niz yoksa birini yükleyin. Şunlardan birini seçin:

* [Android Studio](https://developer.android.com/studio/install)
* [IntelliJ IDEA Ultimate](https://www.jetbrains.com/idea/download/)
* [GoLand](https://www.jetbrains.com/help/go/getting-started.html)
* [WebStorm](https://www.jetbrains.com/webstorm/download/)

#### Dart SDK'yı indirin

Dart SDK henüz yüklü değilse yükleyin. SDK'yı tek başına edinebilir veya Dart SDK'nın tamamını içeren Flutter SDK'yı indirebilirsiniz.

Şunlardan birini seçin:

* [Dart SDK'yı indirin](https://dart.dev/get-dart)
* [Flutter SDK'yı indirin](https://docs.flutter.dev/get-started/install)

#### Dart eklentisini yükleyin

Dart desteğini yapılandırmak için önce eklentiyi yükleyin:

1. IDE'yi başlatın.
2. Karşılama (Welcome) ekranından **Plugins** seçeneğini seçin.
3. **Dart** araması yapın.
4. Eklentiyi yükleyin ve IDE'yi yeniden başlatın.

#### Yeni bir Dart projesi oluşturun

Yeni bir proje oluşturmak için:

1. Karşılama ekranından **New Project** düğmesine tıklayın.
2. Sonraki iletişim kutusunda **Dart** seçeneğine tıklayın.
3. **Dart SDK** yolu için bir değer görmüyorsanız yolu girin veya seçin.

   Örneğin SDK yolu `<dart installation directory>/dart/dart-sdk` olabilir.

   > [!NOTE]
   > **Dart SDK** yolu, `bin` ve `lib` dizinlerini içeren dizindir. `bin` dizini, `dart` ve `dartaotruntime` gibi araçları içerir. IDE, seçilen yolun doğru olup olmadığını doğrular.

4. Bir başlangıç şablonu seçin.
   1. Başlangıç şablonlarını etkinleştirmek için **Generate sample content** seçeneğine tıklayın.
   2. İstediğiniz şablonu seçin.

5. **Next** düğmesine tıklayın ve proje kurulumuna devam edin.

#### Mevcut bir Dart projesini açın

Mevcut bir Dart uygulaması üzerinde çalışmak için projeyi IDE'de açın ve Dart desteğini etkinleştirin.

##### Projeyi açın

1. Karşılama ekranından **Open** veya **Import** düğmesine tıklayın. Alternatif olarak ana menüden **File | Open** seçeneğini seçin.
2. Dart projenizi içeren klasörü seçin.

##### Dart desteğini etkinleştirin

1. **Settings** penceresini açın (<kbd>Cmd</kbd> + <kbd>,</kbd>) ve **Languages and Frameworks** altından **Dart** seçeneğini seçin. Bu işlem Dart sayfasını açar.
2. **Enable Dart support for the project &lt;project name&gt;** seçeneğini işaretleyin.
3. **Dart SDK Path** değerini doğrulayın. IDE genellikle bunu otomatik olarak algılar. Algılamazsa Dart SDK'nın bulunduğu dizini elle seçin.
4. **Enable Dart support for the following modules** altında, Dart işlevselliğine ihtiyaç duyan modülleri seçin.

#### Birden fazla Dart projesiyle (paketiyle) çalışın

Tek bir IntelliJ IDEA projesinde birden fazla Dart projesiyle (paketiyle) çalışmak için, ek projenin kök klasörünü içerik kökü (content root) olarak veya yeni bir modül olarak ekleyin.

1. [Modules sayfasına](https://www.jetbrains.com/help/idea/modules-page.html) (**File | Project Structure | Modules**) gidin ve [Adding a content root](https://www.jetbrains.com/help/idea/content-roots.html#adding_content_root) bölümünde anlatıldığı gibi bir içerik kökü ekleyin.

2. **File | New | Module from Existing Sources** seçeneğini seçin ve açılan iletişim kutusunda ilgili modülü seçin.

#### Sözdizimi vurgulamayı yapılandırın

Dart sözdizimi vurgulamasını tercihlerinize uyacak şekilde özelleştirebilirsiniz.

1. **Settings** penceresini açın (<kbd>Cmd</kbd> + <kbd>,</kbd>) ve **Editor | Color Scheme | Dart** bölümüne gidin.
2. Bir renk şeması seçin veya varsayılan ayarları [Colors and fonts](https://www.jetbrains.com/help/idea/configuring-colors-and-fonts.html) bölümünde anlatıldığı gibi özelleştirin.

### Sorunları bildirin

Lütfen sorunları ve geri bildirimleri [IntelliJ sorun takipçisi](https://github.com/flutter/flutter-intellij/issues) üzerinden bildirin. Beklenen davranışın, gerçekleşen davranışın ve uygunsa ekran görüntülerinin ayrıntılarını ekleyin.

### Daha fazla bilgi

Daha fazla bilgi için JetBrains web sitesine bakın.

* [IntelliJ IDEA](https://www.jetbrains.com/idea/)
  * [Dart WebStorm Help](https://www.jetbrains.com/help/webstorm/dart.html)
  * [Özellikler](https://www.jetbrains.com/idea/features/)
  * [Hızlı başlangıç](https://www.jetbrains.com/help/idea/getting-started.html)
* [IntelliJ için Flutter Eklentisi](https://github.com/flutter/flutter-intellij)

---

## 3. Visual Studio Code

> **Kaynak:** <https://dart.dev/tools/vs-code>

Dart uygulamaları geliştirmek için VS Code kullanabilirsiniz.

Dart uygulamaları geliştirmek için [Visual Studio Code](https://code.visualstudio.com/) (VS Code) yükleyin ve [Dart uzantısını](https://marketplace.visualstudio.com/items?itemName=Dart-Code.dart-code) ekleyin.

### VS Code'u yükleyin

[VS Code](https://code.visualstudio.com/) uygulamasının en son sürümünü yüklemek için ilgili platform için Microsoft'un yönergelerini izleyin:

- [macOS'a yükleme](https://code.visualstudio.com/docs/setup/mac)
- [Windows'a yükleme](https://code.visualstudio.com/docs/setup/windows)
- [Linux'a yükleme](https://code.visualstudio.com/docs/setup/linux)

### VS Code Dart uzantısını yükleyin

VS Code için Dart uzantısı, Dart'a özgü geliştirme yeteneklerini destekler. Bunlar arasında sözdizimi vurgulama, paket çözümleme, hot reload ve diğerleri bulunur.

1. **VS Code**'u başlatın.

1. **Activity Bar** üzerindeki **Extensions** seçeneğine tıklayın. Ayrıca <kbd>Cmd/Ctrl</kbd> + <kbd>Shift</kbd> + <kbd>X</kbd> tuşlarına da basabilirsiniz.

1. Arama kutusuna `Dart` yazın. Dönen ilk uzantı [Dart uzantısı](https://marketplace.visualstudio.com/items?itemName=Dart-Code.dart-code) olmalıdır.

1. **Install** düğmesine tıklayın.

Özelliklerin tam listesini incelemek için [uzantı belgelerine](https://marketplace.visualstudio.com/items?itemName=Dart-Code.dart-code) bakın.

---

## 4. Analyzer Performans Sorunlarını Giderme

> **Kaynak:** <https://dart.dev/tools/analyzer-performance>

Yaygın Dart analiz sunucusu (analysis server) performans sorunlarını nasıl teşhis edip çözeceğinizi öğrenin.

Bu kılavuz, Dart veya Flutter IDE'nizdeki yaygın Dart analiz sunucusu performans sorunlarını teşhis etmenize ve çözmenize yardımcı olur.

### Bilinen performans sorunları

Birkaç yaygın sorun, Dart analiz sunucusunun (analyzer) performansını önemli ölçüde olumsuz etkiler. Geliştirme ortamınızı etkileyip etkilemediklerini görmek için aşağıdaki sorunları kontrol edin.

#### Windows'ta güvenlik yazılımları

Windows sistemlerinde Windows Defender (veya başka bir gerçek zamanlı güvenlik yazılımı) etkinse, dosya okuma sürelerini analyzer performansını etkileyecek kadar yavaşlatabilir. Analyzer dosyaları sık sık okur ve sürekli tarama gecikmeye yol açabilir. Bunu azaltmak için analyzer'ın okuduğu dizinler için dışlama (exclusion) tanımlayabilirsiniz.

> [!WARNING]
> Dizinleri güvenlik taramalarının dışında tutmak, antivirüs yazılımınızın sağladığı korumayı azaltabilir. Dikkatli ilerleyin.

Dışlama tanımlamayı seçerseniz şu dizinleri ekleyin:

* Analiz sunucusunun önbellek dizini: `%LOCALAPPDATA%\.dartServer`
* pub tarafından indirilen paketlerin dizini: `%LOCALAPPDATA%\Pub\Cache`
* Uygulamalarınızın kodunu içeren diğer tüm dizinler.

Dosya G/Ç performansını artırmanın başka bir yolu olarak bir [dev drive](https://learn.microsoft.com/windows/dev-drive/) kurmayı düşünebilirsiniz.

#### Sembolik bağlantılar

Paket dizininiz, aynı dizinin içindeki bir konuma veya bir üst dizine işaret eden sembolik bağlantılar (symbolic links) içeriyorsa, Dart araçlarında (analyzer gibi) performans sorunları yaşayabilirsiniz.

**Durum:** Dart ekibi bu sorun için aktif olarak bir düzeltme üzerinde çalışmaktadır.

**Geçici çözüm:** Şu anda bilinen bir geçici çözüm yoktur.

### Bilinmeyen sorunları bildirin

Bilinen sorunlar durumunuza uymuyorsa lütfen [Dart SDK sorun takipçisinde](https://github.com/dart-lang/sdk/issues) bir sorun (issue) açın. Ne kadar fazla bilgi verirseniz ekip sorunu o kadar hızlı teşhis edip çözebilir.

#### Yeniden üretme adımlarını ekleyin

Sorununuzda, gözlemlediğiniz davranışı yeniden üretmek için ayrıntılı adımlar verin.

1. Açık kaynaklı bir proje üzerinde çalışıyorsanız, kodun nasıl indirileceğine dair yönergeleri ekleyin.
2. Kodunuzu paylaşamıyorsanız küçük ve kendi başına çalışan bir yeniden üretme örneği oluşturun.
3. İkisini de sağlayamıyorsanız lütfen bunu sorunda belirtin.

#### Performans verilerini sağlayın

Sorun performansla ilgiliyse performans verileri sağlamak çok yardımcı olabilir. Bu verileri analiz sunucusunun tanılama sayfalarını kullanarak toplayabilirsiniz:

1. **Analyzer Diagnostics sayfasını açın:**
    * **VS Code kullanıyorsanız:**
        1. **View > Command Palette** seçeneğine tıklayın.
        2. `Dart: Open Analyzer Diagnostics` yazın ve seçin.
    * **IntelliJ / Android Studio kullanıyorsanız:**
        1. **Dart Analysis** araç penceresini açın.
        2. Ayarlar simgesine tıklayın, ardından **View analyzer diagnostics** seçeneğini seçin.
2. **Raporu toplayın:**
    1. Açılan tarayıcı sayfasında üstteki bannerdan **Collect Report** seçeneğine tıklayın.
    2. Yavaş davranışı tetikleyen işlemleri gerçekleştirin.
    3. **Download report** bağlantısına tıklayın.
3. **Raporu sorununuza ekleyin.**

> [!NOTE]
> Rapor kişisel veya şirkete özel bilgi içermemelidir, ancak göndermeden önce yine de gözden geçirin.

#### Enstrümantasyon günlüklerini yakalayın

Bazı durumlarda enstrümantasyon günlükleri (instrumentation logs), sorunları teşhis etmek için ek ayrıntılar sağlayabilir.

Bu günlükleri yakalamak için:

* **VS Code:** [analyzer enstrümantasyon günlüklerini yakalama](https://dartcode.org/docs/logging/#analyzer-instrumentation) yönergelerini izleyin.
* **IntelliJ / Android Studio:** [analyzer enstrümantasyon yönergelerini](https://github.com/dart-lang/sdk/blob/main/pkg/analysis_server/doc/tutorial/instrumentation.md#intellij-idea-and-android-studio) izleyin.

Günlükleri bir GitHub sorununa eklemeden önce, kişisel, hassas veya şirkete özel bilgi içermediklerinden emin olmak için dikkatle gözden geçirin.

---

## 5. Dart DevTools

> **Kaynak:** <https://dart.dev/tools/dart-devtools>

Hata ayıklama ve performans araçları paketi.

Dart DevTools, Dart ve Flutter için bir hata ayıklama ve performans araçları paketidir. Bu araçlar `dart` aracının bir parçası olarak dağıtılır ve IDE'ler, `dart run` ve `webdev` gibi araçlarla etkileşim kurar.

![DevTools Memory sayfasının ekran görüntüsü](https://dart.dev/assets/img/tools/devtools.png)

Aşağıdaki tablo, yaygın Dart uygulama türleriyle hangi araçları kullanabileceğinizi gösterir.

| Araç                                                                              | [Flutter mobil veya masaüstü](https://docs.flutter.dev/tools/devtools/overview) | [Flutter web](https://docs.flutter.dev/tools/devtools/overview) | [Diğer web](https://dart.dev/tools/dart-devtools#other-web-apps) | [Komut satırı](https://dart.dev/tools/dart-devtools#command-line-apps) |
|-----------------------------------------------------------------------------------|:---:|:---:|:---:|:---:|
| [Hata ayıklayıcı (Debugger)](https://docs.flutter.dev/tools/devtools/debugger)    | ✓ | ✓ | ✓ | ✓ |
| [Günlük görünümü (Logging view)](https://docs.flutter.dev/tools/devtools/logging) | ✓ | ✓ | ✓ | ✓ |
| [Uygulama boyutu aracı (App size tool)](https://docs.flutter.dev/tools/devtools/app-size) | ✓ |   |   | ✓ |
| [CPU profiler](https://docs.flutter.dev/tools/devtools/cpu-profiler)              | ✓ |   |   | ✓ |
| [Bellek görünümü (Memory view)](https://docs.flutter.dev/tools/devtools/memory)   | ✓ |   |   | ✓ |
| [Ağ görünümü (Network view)](https://docs.flutter.dev/tools/devtools/network)     | ✓ |   |   | ✓ |
| [Performans görünümü (Performance view)](https://docs.flutter.dev/tools/devtools/performance) | ✓ |   |   | ✓ |
| [Flutter inspector](https://docs.flutter.dev/tools/devtools/inspector)            | ✓ | ✓ |   |   |

Her uygulama türüyle (örneğin komut satırı uygulamalarıyla) Dart DevTools kullanımı hakkında bilgi için üst satırdaki uygulama türüne tıklayın. Tek tek araçların (örneğin hata ayıklayıcının) ayrıntıları için soldaki sütunda araç adına tıklayın.

Tablonun gösterdiği gibi, hata ayıklayıcı ve günlük görünümü, Dart DevTools'un tüm uygulama türlerinde kullanılabilen tek parçalarıdır. Web uygulamaları zaman çizelgesi (timeline), bellek ve performans görünümlerini kullanamaz; bunun yerine [Chrome DevTools](https://developer.chrome.com/docs/devtools/) gibi tarayıcı araçlarını kullanabilirler. Flutter inspector yalnızca Flutter uygulamalarında çalışır; diğer web uygulamaları Chrome DevTools gibi tarayıcı araçlarını kullanmalıdır.

### Komut satırı uygulamaları

Çalışan bir komut satırı uygulaması için kaynak düzeyinde hata ayıklama yapmak veya genel günlük ve tanılama bilgilerini görüntülemek için DevTools'u kullanabilirsiniz.

#### 1. Hedef uygulamayı başlatın

Hata ayıklamak veya gözlemlemek istediğiniz Dart komut satırı uygulamasının ana dosyasını çalıştırmak için `dart run --observe` komutunu kullanın. İsteğe bağlı olarak, betiğin başında yürütmeyi otomatik olarak durduran `--pause-isolates-on-start` seçeneğini ekleyin.

```console
$ cd path/to/dart/app
$ dart run --pause-isolates-on-start --observe main.dart

The Dart VM service is listening on http://127.0.0.1:8181/afZySiNbDPg=/
The Dart DevTools debugger and profiler is available at: http://127.0.0.1:8181/afZySiNbDPg=/devtools/#/?uri=ws%3A%2F%2F127.0.0.1%3A8181%2FafZySiNbDPg%3D%2Fws
```

**Dart DevTools debugger and profiler** URL'sini not edin. Bir sonraki adımda ihtiyacınız olacak.

> [!IMPORTANT]
> Bu URL bir güvenlik belirteci (token) içerir ve uygulamanızın her çalıştırılışında farklıdır. Uygulamanızı durdurup yeniden çalıştırırsanız, DevTools'a yeni URL ile bağlanmanız gerekir.

#### 2. DevTools'u açın ve hedef uygulamaya bağlanın

**Dart DevTools debugger and profiler** URL'sini kopyalayın ve bir Chrome tarayıcı penceresinin adres çubuğuna yapıştırın.

Chrome'da bu URL'yi ziyaret ettiğinizde, hedef uygulama hakkında bilgi gösteren Dart DevTools arayüzü görünür. Uygulamada hata ayıklamaya başlamak için **Debugger** seçeneğine tıklayın.

### VS Code hata ayıklama yapılandırmaları

Zaman çizelgesi (Timeline) görünümü gibi özelliklere erişmek için VS Code'u, Dart komut satırı uygulamalarını DevTools etkin olacak şekilde başlatacak biçimde yapılandırın.

#### VS Code'da hata ayıklama yapılandırmaları

Aşağıdaki tablo, Dart uygulamaları için VS Code hata ayıklama yapılandırması örneklerini gösterir:

| Yapılandırma | `vmAdditionalArgs` | Açıklama |
|---------------|---------------------|-------------|
| Varsayılan VS Code hata ayıklama | `[]` | Standart hata ayıklama. Hata ayıklayıcıyı ve günlüğü içerir; zaman çizelgesi verilerini içermez. |
| Zaman çizelgesi akışlarıyla | `["--timeline_streams=VM,Isolate,GC"]` | Zaman çizelgesi, bellek ve performans profil çıkarma için zaman çizelgesi akışlarını etkinleştirir. |

#### Örnek launch.json

Zaman çizelgesi olaylarını etkinleştirmek için bu yapılandırmayı `.vscode/launch.json` dosyanıza ekleyin:

```json
{
  "version": "0.2.0",
  "configurations": [
    {
      "name": "Dart with DevTools Timeline",
      "type": "dart",
      "request": "launch",
      "vmAdditionalArgs": [
        "--timeline_streams=VM,Isolate,GC"
      ],
      "program": "main.dart"
    }
  ]
}
```

`"main.dart"` değerini uygulamanızın ana dosyasının yoluyla değiştirin.

#### DevTools'a bağlanın

1. Yapılandırdığınız başlatma yapılandırmasını kullanarak VS Code'da hata ayıklamaya başlayın.

2. VS Code Debug Console'da veya terminal çıktısında şuna benzer bir satır arayın:
   ```
   The Dart DevTools debugger and profiler is available at: http://127.0.0.1:8181/aBcDeFg123=/devtools/#/?uri=...
   ```

3. DevTools URL'sini kopyalayın ve bir Chrome tarayıcı penceresine yapıştırın.

4. DevTools'ta çalışan uygulamanızın zaman çizelgesini, belleğini ve performansını görüntüleyin.

### Flutter uygulamaları

DevTools'u her platformdaki (web dahil) bir Flutter uygulamasıyla kullanmaya ilişkin ayrıntılar için [flutter.dev üzerindeki DevTools belgelerine](https://docs.flutter.dev/tools/devtools/overview) bakın.

### Diğer web uygulamaları

Bir web uygulamasını Dart DevTools'u kullanabileceğiniz şekilde başlatmak için `webdev serve` komutunu `--debug` veya `--debug-extension` bayrağıyla kullanın:

```console
$ webdev serve --debug
```

Daha fazla bilgi için [Dart web uygulamalarında hata ayıklama](https://dart.dev/web/debugging) sayfasına bakın.

---

## 6. DartPad

> **Kaynak:** <https://dart.dev/tools/dartpad>

Dart ile bir tarayıcıda etkileşimli olarak oynamanızı sağlayan araç.

DartPad, Dart dilini herhangi bir modern tarayıcıda denemenizi sağlayan [açık kaynaklı bir araçtır](https://github.com/dart-lang/dart-pad). Bu sitedeki birçok sayfada [gömülü DartPad'ler](https://dart.dev/tools/dartpad#embedding) bulunur. DartPad'i bağımsız bir web sayfası olarak açmak için [DartPad sitesini (dartpad.dev)](https://dartpad.dev) ziyaret edin.

> [!TIP]
> Çin'deyseniz [dartpad.cn](https://dartpad.cn) adresini deneyin.
>
> DartPad'i kullanırken sorun yaşıyorsanız [DartPad sorun giderme ipuçlarına](https://dart.dev/tools/dartpad/troubleshoot) göz atın.

DartPad, Dart çalıştıracak şekilde yapılandırıldığında şöyle görünür:

![DartPad'de bir Hello World uygulamasının nasıl göründüğünü gösteren görsel](https://dart.dev/assets/img/dartpad-hello.png)

### Kütüphane desteği

DartPad, [çok platformlu (multi-platform)](https://dart.dev/libraries#multi-platform-libraries) olarak işaretlenmiş `dart:*` [çekirdek kütüphanelerini](https://dart.dev/libraries) destekler. Flutter uygulamaları yazarken DartPad ayrıca `package:flutter` ve `dart:ui` kütüphanelerini de destekler.

DartPad, [ertelenmiş yüklemeyi (deferred loading)](https://dart.dev/language/libraries#lazily-loading-a-library) veya [şu anda desteklenen paketler](https://github.com/dart-lang/dart-pad/wiki/Package-and-plugin-support#currently-supported-packages) dışında [pub.dev](https://pub.dev) paket deposundaki paketleri kullanmayı desteklemez.

### Başlangıç

DartPad'e aşina olmak için bazı örnekleri çalıştırmayı ve basit bir komut satırı uygulaması oluşturmayı deneyin.

#### DartPad'i açın ve bir örnek çalıştırın

1. [DartPad](https://dartpad.dev) sayfasına gidin.

   Dart kodu solda, çıktının görüneceği alan ise sağda yer alır.

2. Üst menüdeki **Samples** düğmesini kullanarak **Sunflower** gibi bir Flutter örneği seçin.

   Oluşturulan çıktı sağda görünür.

#### Komut satırı uygulaması oluşturun

Basit bir komut satırı uygulaması oluşturmak için önce yeni bir snippet oluşturun:

1. **New** düğmesine tıklayın ve mevcut pad'deki değişiklikleri silmek istediğinizi onaylayın.

2. Dart logosu bulunan girdiye tıklayın.

3. Kodu değiştirin. Örneğin `main()` fonksiyonunun şu kodu içermesini sağlayın:

   ```dart
   for (final char in 'hello'.split('')) {
     print(char);
   }
   ```

   Yazdıkça DartPad ipuçları, belgeler ve otomatik tamamlama önerileri gösterir.

4. **Format** düğmesine tıklayın.

   DartPad, kodunuzun doğru girintiye, boşluklara ve satır kaydırmaya sahip olmasını sağlamak için [Dart biçimlendiricisini (formatter)](https://dart.dev/tools/dart-format) kullanır.

5. Uygulamanızı çalıştırın.

6. Kodu girerken hiç hata yapmadıysanız bir hata eklemeyi deneyin.

   Örneğin `split` yerine `spit` yazarsanız pencerenin sağ altında uyarılar görürsünüz. Uygulamayı çalıştırırsanız konsolda bir derleme hatası görünür.

### Dart sürüm bilgisini kontrol etme

DartPad'in desteklediği dil özellikleri ve API'ler, DartPad'in o anda kullandığı **Dart SDK** sürümüne bağlıdır. Bu SDK sürümünü DartPad'in sağ altında bulabilirsiniz.

### DartPad'i web sayfalarına gömme

DartPad'i web sayfalarının içine gömebilir ve kullanım durumunuza uyacak şekilde özelleştirebilirsiniz. Örneğin [Future'lar eğitimi](https://dart.dev/libraries/async/async-await), _örnek_ ve _alıştırma_ olarak etiketlenmiş birden fazla gömülü DartPad içerir.

DartPad'leri gömmeye ilişkin teknik ayrıntılar için [DartPad gömme kılavuzuna](https://github.com/dart-lang/dart-pad/wiki/Embedding-Guide) bakın.

---

## 7. DartPad Sorun Giderme

> **Kaynak:** <https://dart.dev/tools/dartpad/troubleshoot>

DartPad kullanırken karşılaşılan yaygın sorunlar.

Bu sayfa, DartPad'i [dartpad.dev](https://dartpad.dev) adresinde veya gömülü DartPad'ler içeren bir sayfada kullanmaya çalışırken ortaya çıkabilecek sorunların çözümlerini açıklar. DartPad'e genel bakış için [DartPad sayfasına](https://dart.dev/tools/dartpad) bakın.

### Gömülü DartPad'ler görünmüyor

dart.dev ana sayfasında ve birçok eğitimde gömülü DartPad'ler bulunur. Bu DartPad'ler hiç görünmüyorsa şunları deneyin:

* Chrome, Edge, Firefox veya Safari'nin en son iki sürümünden birini kullandığınızdan emin olun. DartPad diğer tarayıcılarda çalışmayabilir ve Brave tarayıcısının varsayılan yapılandırmasında çalışmadığı bilinmektedir.

* Reklam engelleyici kullanıyorsanız devre dışı bırakın.

* Üçüncü taraf izleme çerezlerini (cookie) devre dışı bırakıp bırakmadığınızı kontrol edin ([Chrome yönergeleri](https://support.google.com/chrome/answer/95647)). Çerezleri devre dışı bıraktıysanız ayarlarınızı **dartpad.dev için çerezlere izin verecek** şekilde değiştirin. [Dart kopya kâğıdı](https://dart.dev/resources/dart-cheatsheet) veya [örtük animasyonlar codelab'ı](https://docs.flutter.dev/codelabs/implicit-animations) gibi gömülü DartPad'leri kullanıyorsanız, gömen sitenin alan adı için de çerezlere izin vermeniz gerekebilir (bu örneklerde sırasıyla **dart.dev** ve **docs.flutter.dev**).

* Gömülü DartPad'ler içeren bir sayfayı art arda yeniden yüklerseniz [GitHub istek sınırlamasına (rate limiting)](https://docs.github.com/en/rest/overview/resources-in-the-rest-api#rate-limiting) takılabilirsiniz. 60 dakika içinde sayfayı yeniden yükleyip gömülü DartPad'lerde kodu görebilmeniz gerekir.

DartPad çerez kullanmasa da yerel depolamaya (local storage) dayanır; tarayıcılar çerezler devre dışı bırakıldığında genellikle yerel depolamayı da devre dışı bırakır.

### Kod DartPad dışında çalışmıyor

DartPad'deki kodu başka bir ortama kopyalarsanız kod başarıyla çalışmayabilir. İşte olası nedenler ve çözümler:

* Dart içe aktarılan bir kütüphaneyi bulamıyorsa, gerekli tüm paket bağımlılıklarını eklediğinizden emin olun. DartPad varsayılan olarak birçok yerleşik paket içerir, ancak kendi projeniz bağımlı olduğu paketleri açıkça listelemelidir. DartPad'in hangi paketleri içerdiğini görmek için [dartpad.dev](https://dartpad.dev) adresine gidin ve pencerenin sağ altındaki **i** simgesine tıklayın. Kendi projenize paket bağımlılığı eklemeyle ilgili daha fazla bilgi için [`dart pub add`](https://dart.dev/tools/pub/cmd/pub-add) belgelerine bakın.

* Dart belirli metotları veya özellikleri bulamıyorsa, alıştırmayla birlikte verilen kodu kontrol edin.

* Kodda başka derleme hataları varsa Dart SDK'nın en son kararlı (stable) sürümünü kullandığınızdan emin olun. DartPad ve gömülü örnekler genellikle SDK'nın en son kararlı sürümünü kullanır; eski sürümlerde gerekli dil veya kütüphane özellikleri eksik olabilir. Dart SDK'yı nasıl güncelleyeceğinizi öğrenmek için [Dart SDK'yı edinin](https://dart.dev/get-dart) sayfasına bakın.

* Bir web uygulaması oluşturuyorsanız doğru proje kurulumuna sahip olduğunuzdan emin olun. DartPad, Dart kodunu çalıştırmak için gereken tüm işaretlemeyi (markup) göstermez. Dart ile web uygulamaları oluşturmaya başlamak için [Dart ile web uygulaması oluşturun](https://dart.dev/web/get-started) sayfasına göz atın.

### Önceden çalışan kodda artık hata var

Kod, Dart'ın en son kararlı sürümünde artık desteklenmeyen dil veya kütüphane özelliklerini kullanıyorsa, kod artık hatasız analiz edilemeyebilir veya çalışmayabilir.

* Mümkünse kodu en son Dart sürümüyle çalışacak şekilde güncelleyin; DartPad yalnızca **stable** ve **beta** kanallarını destekler.
* Kod daha eski bir Dart sürümünde çalışıyorsa, o Dart sürümünü yerel olarak kullanabilirsiniz. Belirli bir Dart sürümünü nasıl yükleyeceğinizi öğrenmek için [Dart SDK'yı edinin](https://dart.dev/get-dart) sayfasına göz atın.

### DartPad Çin'de çalışmıyor

[dartpad.cn](https://dartpad.cn) adresini deneyin.

### Diğer sorunlar

DartPad'i kullanırken başka sorunlarla karşılaşırsanız [GitHub'da bir sorun (issue) oluşturun.](https://github.com/dart-lang/dart-pad/issues/new)

---

## 8. Dart SDK'ya Genel Bakış

> **Kaynak:** <https://dart.dev/tools/sdk>

Dart kütüphaneleri ve komut satırı araçları.

Dart SDK, Dart web, komut satırı ve sunucu uygulamaları geliştirmek için ihtiyaç duyduğunuz kütüphaneleri ve komut satırı araçlarını içerir.
Dart SDK'yı kurmak için [Dart'ı edinin](https://dart.dev/get-dart) sayfasına bakın.
Flutter uygulamaları geliştiriyorsanız [Flutter SDK'yı kurun](https://docs.flutter.dev/get-started/install).
Flutter SDK, Dart SDK'yı da içerir.

Dart geliştirmesinde kullanabileceğiniz diğer araçları öğrenmek için [Dart araçları](https://dart.dev/tools) sayfasına göz atın.

> [!NOTE]
> Aksi belirtilmedikçe bu sitedeki belgeler ve örnekler, **Dart SDK**'nın `3.14` sürümünü varsayar.

### Dart SDK'da neler var

Dart SDK iki dizin içerir:

* `lib`, [Dart kütüphanelerini](https://dart.dev/libraries) içerir.
* `bin`, aşağıdaki komut satırı araçlarını içerir.

- [`dart`](https://dart.dev/tools/dart-tool): Dart kodunu oluşturmak, biçimlendirmek, analiz etmek, test etmek, belgelemek, derlemek ve çalıştırmak için kullanılan komut satırı arayüzüdür.

- [`dartaotruntime`](https://dart.dev/tools/dartaotruntime): AOT ile derlenmiş snapshot'lar için bir Dart çalışma zamanıdır (runtime).

SDK hakkında daha fazla bilgi edinmek için [README dosyasına](https://github.com/dart-lang/sdk/blob/main/README.dart-sdk) göz atın.

> [!NOTE]
> Dart dili, Dart kodunun [UTF-8](https://www.utf8.com/) ile kodlanmasını bekler.

### Destek politikası

Dart ekibi yalnızca Dart SDK'nın en son kararlı (stable) sürümünü destekler.
Yeni bir ana (major) ya da ikincil (minor) sürüm yayımlandığında eski sürümler artık desteklenmez.
Örneğin `3.7.x` en son sürümse, `3.8.0` veya `4.0.0` sürümlerinden hangisi önce yayımlanırsa o zamana kadar desteklenir.

Dart ekibi, kritik sorunlar ve güvenlik problemleri için gerektiğinde yama (patch) sürümleriyle düzeltmeler sağlar; ancak bu yalnızca şu anda desteklenen sürüm için geçerlidir.
Örneğin `3.7.0` en son kararlı sürümse, bir güvenlik açığının düzeltmesi `3.7.1` yama sürümüyle yayımlanabilir.

Dart ekibi ortalama olarak her 3 ayda bir yeni bir kararlı sürüm çıkarır.
Desteklenen sürüm için yama sürümleri gerektiğinde yayımlanır.

Bu politika, Dart geliştiricilerinin yeni özellikler ve iyileştirmelerle gelişmeye devam eden kararlı ve güvenilir bir platforma erişmesini sağlamaya yardımcı olur.

### Hata ve özellik isteği bildirme

Mevcut sorunları görmek veya yeni bir sorun oluşturmak için [SDK sorun izleyicisine](https://github.com/dart-lang/sdk/issues) gidin.

---

## 9. dart: Dart Komut Satırı Aracı

> **Kaynak:** <https://dart.dev/tools/dart-tool>

`dart` komut satırı arayüzü ve kullanılabilir alt komutları hakkında bilgi edinin.

`dart` aracı, [Dart SDK](https://dart.dev/tools/sdk)'nın komut satırı arayüzüdür.
Araç, Dart SDK'yı nasıl edindiğinizden bağımsız olarak kullanılabilir; ister Dart SDK'yı doğrudan indirin ister yalnızca [Flutter SDK](https://flutter.dev)'yı indirin.

### Kullanım örneği

Bir uygulamayı oluşturmak, analiz etmek, test etmek ve çalıştırmak için `dart` aracını şöyle kullanabilirsiniz:

```console
$ dart create -t console my_app
$ cd my_app
$ dart analyze
$ dart test
$ dart run bin/my_app.dart
```

`dart` aracıyla [`pub` komutlarını](https://dart.dev/tools/pub/cmd) da çalıştırabilirsiniz:

```console
$ dart pub get
$ dart pub outdated
$ dart pub upgrade
```

### Kullanılabilir komutlar

Aşağıdaki tablo, `dart` aracıyla hangi komutları kullanabileceğinizi gösterir.

| Komut      | Komut biçimi                                           | Daha fazla bilgi                                                                                                       |
|------------|--------------------------------------------------------|------------------------------------------------------------------------------------------------------------------------|
| `analyze`  | `dart analyze [<DIRECTORY\|DART_FILE>]`                | Projenin Dart kaynak kodunu analiz eder.<br>[Daha fazla bilgi.](https://dart.dev/tools/dart-analyze)                    |
| `build`    | `dart build <APP_TYPE>`                                | [Kod varlıkları (code assets)](https://dart.dev/tools/hooks#assets) dahil bir Dart uygulamasını derler.<br>[Daha fazla bilgi.](https://dart.dev/tools/dart-build) |
| `compile`  | `dart compile <FORMAT>`                                | Dart'ı çeşitli biçimlere derler (yerel çalıştırılabilir dosya, JavaScript, WebAssembly).<br>[Daha fazla bilgi.](https://dart.dev/tools/dart-compile) |
| `create`   | `dart create <DIRECTORY>`                              | Yeni bir proje oluşturur.<br>[Daha fazla bilgi.](https://dart.dev/tools/dart-create)                                    |
| `devtools` | `dart devtools`                                        | Dart için bir hata ayıklama ve performans araçları paketi olan Dart DevTools'u açar.<br>[Daha fazla bilgi.](https://dart.dev/tools/dart-devtools) |
| `doc`      | `dart doc <DIRECTORY>`                                 | API başvuru belgelerini üretir.<br>[Daha fazla bilgi.](https://dart.dev/tools/dart-doc)                                 |
| `fix`      | `dart fix <DIRECTORY\|DART_FILE>`                      | Dart kaynak koduna otomatik düzeltmeler uygular.<br>[Daha fazla bilgi.](https://dart.dev/tools/dart-fix)                |
| `format`   | `dart format <DIRECTORY\|DART_FILE>`                   | Dart kaynak kodunu biçimlendirir.<br>[Daha fazla bilgi.](https://dart.dev/tools/dart-format)                            |
| `info`     | `dart info`                                            | Dart araçlarına ilişkin tanılama bilgilerini çıktı olarak verir.<br>[Daha fazla bilgi.](https://dart.dev/tools/dart-info) |
| `migrate`  | `dart migrate [<DIRECTORY...>]`                        | Dart paketlerini daha yeni SDK sürümlerine taşır.<br>[Daha fazla bilgi.](https://dart.dev/tools/dart-migrate)           |
| `pub`      | `dart pub <PUB_COMMAND>`                               | Paketlerle çalışır.<br>`pub` komutunun yerini alır.<br>[Daha fazla bilgi.](https://dart.dev/tools/pub/cmd)              |
| `run`      | `dart run <DART_FILE>`                                 | Bir Dart programını çalıştırır.<br>[Daha fazla bilgi.](https://dart.dev/tools/dart-run)                                 |
| `test`     | `dart test <DIRECTORY\|DART_FILE>`                     | Bu paketteki testleri çalıştırır.<br>[Daha fazla bilgi.](https://dart.dev/tools/dart-test)                              |
| _(yok)_    | `dart <DART_FILE>`                                     | Bir Dart programını çalıştırır.<br>Tercihen [`dart run`](https://dart.dev/tools/dart-run) kullanın.                     |

### Daha fazla bilgi

Komutlardan herhangi biri hakkında yardım almak için `dart help <command>` komutunu çalıştırın.
`pub` komutlarının ayrıntılarına da ulaşabilirsiniz.

```console
$ dart help pub outdated
```

---

## 10. dart analyze

> **Kaynak:** <https://dart.dev/tools/dart-analyze>

Statik analiz için komut satırı aracı.

`dart analyze` komutu, Dart desteği olan bir IDE veya düzenleyici kullandığınızda elde ettiğiniz [statik analizin](https://dart.dev/tools/analysis) aynısını gerçekleştirir.

> [!TIP]
> Bu ve diğer `dart` komutları hakkında daha fazla bilgi edinmek için [Dart komut satırı aracı sayfasına](https://dart.dev/tools/dart-tool) göz atın.

Geçerli dizinin altındaki tüm Dart dosyaları üzerinde statik analiz yapmanın bir örneği şöyledir:

```console
$ dart analyze
```

Analyzer'ın uyarıları ve bilgi (info) düzeyindeki sorunları nasıl ele alacağını özelleştirebilirsiniz.
Analyzer normalde herhangi bir hata veya uyarı bulduğunda başarısızlık bildirir, ancak bilgi düzeyindeki sorunlarda bildirmez.
Bu davranışı `--fatal-infos` ve `--no-fatal-warnings` bayraklarıyla özelleştirebilirsiniz.
Örneğin, analyzer'ın herhangi bir sorunda başarısız olmasını sağlamak için `--fatal-infos` bayrağını kullanın:

```console
$ dart analyze --fatal-infos
```

Bir dizin veya tek bir dosya argümanı ekleyebilirsiniz:

```console
$ dart analyze [<DIRECTORY> | <DART_FILE>]
```

Örneğin, `bin` dizinini analiz etme komutu şöyledir:

```console
$ dart analyze bin
```

> [!NOTE]
> Dart 2.13 öncesinde `dart analyze` yalnızca dizin argümanlarını destekliyordu.

Analizi özelleştirmek için, [Statik analizi özelleştirme](https://dart.dev/tools/analysis) bölümünde açıklandığı gibi bir analiz seçenekleri dosyası veya Dart kaynak kodundaki özel yorumlar kullanın.

Komut satırı seçenekleri hakkında bilgi almak için `--help` bayrağını kullanın:

```console
$ dart analyze --help
```

---

## 11. dart build

> **Kaynak:** <https://dart.dev/tools/dart-build>

Dart uygulamalarını derlemek için komut satırı aracı.

> [!NOTE]
> `dart build` desteği Dart 3.10 ile eklendi.

Bir Dart uygulamasını derlemek için `dart build` komutunu kullanın.
Bu komut, projenizdeki ve bağımlılıklarınızdaki [build hook'larını](https://dart.dev/tools/hooks) otomatik olarak çalıştırır; böylece kod varlıkları (code assets) derlenir veya indirilir ve uygulamanızla birlikte paketlenir.

### CLI uygulaması derleme

`dart build cli` komutu, kod varlıkları dahil olmak üzere komut satırı arayüzüne (CLI) sahip bir Dart uygulamasını derler.

Ortaya çıkan uygulama paketinin (bundle) yapısı şöyledir:

```text
bundle/
  bin/
    <compiled_executable>
  lib/
    <dynamic_libraries>
```

### `dart build cli` seçenekleri

`dart build cli` komutuyla aşağıdaki seçenekler kullanılabilir.

#### `-h`, `--help`

`cli` alt komutu için yardım almak üzere `-h` veya `--help` seçeneğini kullanın.

```console
$ dart build cli --help
```

```console
$ dart build cli -h
```

#### `-o`, `--output`

`dart build` komutunun oluşturulan dosyaları nereye kaydedeceğini belirtmek için `-o` veya `--output` seçeneğini kullanın.
Çıktı, verilen yolun içindeki `bundle/` dizinine yerleştirilir; yol mutlak ya da göreli olabilir.
Belirtilmezse varsayılan yol `build/cli/_/` olur.

```console
$ dart build cli --output=<path>
```

```console
$ dart build cli -o=<path>
```

Örneğin, çıktı dizinini `./my_custom_output` olarak ayarlamak için:

```console
$ dart build cli --output=./my_custom_output
```

#### `-t`, `--target`

Komut satırı uygulamasının ana giriş noktası dosyasını belirtmek için `-t` veya `--target` seçeneğini kullanın.

Bu, `bin/` dizinindeki bir Dart dosyası olmalıdır.
Seçenek belirtilmezse ve `bin/` içinde tek bir Dart dosyası varsa bunun yerine o dosya kullanılır.

```console
$ dart build cli --target=<path>
```

```console
$ dart build cli -t=<path>
```

Örneğin, giriş noktasını `bin/my_command.dart` dosyası olarak ayarlamak için:

```console
$ dart build cli --target=bin/my_command.dart
```

#### `--verbosity`

Derlemenin ayrıntı düzeyini ayarlamak için `--verbosity` seçeneğini kullanın.
Düzey `error`, `warning`, `info` veya `all` olabilir.

```console
$ dart build cli --verbosity=<level>
```

Örneğin, yalnızca hata mesajlarını göstermek için:

```console
$ dart build cli --verbosity=error
```

---

## 12. dart compile

> **Kaynak:** <https://dart.dev/tools/dart-compile>

Dart kaynak kodunu derlemek için komut satırı aracı.

Bu kılavuz, bir Dart programını hedef platforma derlemek için `dart compile` komutunun nasıl kullanılacağını açıklar.

### Genel bakış

> [!NOTE]
> Paketinizin veya bağımlılıklarından herhangi birinin [build hook'ları](https://dart.dev/tools/hooks) varsa [`dart build cli`](https://dart.dev/tools/dart-build) komutunu kullanmanız gerekir.
> `dart compile exe` ve `dart compile aot-snapshot` komutları build hook'larını çalıştırmaz ve hook'lar mevcutsa başarısız olur.

Bir Dart programını [hedef platforma](https://dart.dev/overview#platform) derlemek için `dart compile` komutunu kullanın.
Bir alt komutla belirttiğiniz çıktı, ya bir [Dart çalışma zamanı (runtime)](https://dart.dev/overview#runtime) içerebilir ya da bir _modül_ (_snapshot_ olarak da bilinir) olabilir.

> [!TIP]
> Bu ve diğer `dart` komutları hakkında daha fazla bilgi edinmek için [Dart komut satırı aracı sayfasına](https://dart.dev/tools/dart-tool) göz atın.

Aşağıdaki örnek, kendi kendine yeten (self-contained) bir çalıştırılabilir dosya (`myapp.exe`) üretmek için `exe` alt komutunu kullanır:

```console
$ dart compile exe bin/myapp.dart
```

Çıktı aşağıdakine benzer olur:

```console
Generated: /Users/me/myapp/bin/myapp.exe
```

Sonraki örnek, önceden (AOT) derlenmiş bir modül (`myapp.aot`) üretmek için `aot-snapshot` alt komutunu kullanır:

```console
$ dart compile aot-snapshot bin/myapp.dart
```

Çıktı aşağıdakine benzer olur:

```console
Generated: /Users/me/myapp/bin/myapp.aot
```

AOT modülünü çalıştırmak için ([Dart çalışma zamanını](https://dart.dev/overview#runtime) sağlayan) [`dartaotruntime` komutunu](https://dart.dev/tools/dartaotruntime) kullanın:

```console
$ dartaotruntime bin/myapp.aot
```

Çıktı dosyasının yolunu belirtmek için `-o` veya `--output` seçeneğini kullanın:

```console
$ dart compile exe bin/myapp.dart -o bin/runme
```

Daha fazla seçenek ve kullanım bilgisi için `dart compile SUBCOMMAND --help` komutunu çalıştırın; `SUBCOMMAND` yerine `exe` veya `wasm` gibi bir alt komut yazın:

```console
$ dart compile exe --help
```

> [!NOTE]
> Dart programlarını çalıştırmadan önce derlemeniz gerekmez.
> Bunun yerine, Dart VM'in tam zamanında (JIT) derleyicisini kullanan [`dart run` komutunu](https://dart.dev/tools/dart-run) kullanabilirsiniz; bu özellik özellikle geliştirme sırasında yararlıdır.
> AOT ve JIT derlemesi hakkında daha fazla bilgi için [platformlar tartışmasına](https://dart.dev/overview#platform) başvurun.

`dart compile` ile yerel bir uygulamanın nasıl derleneceğine ve ardından uygulamanın nasıl çalıştırılacağına dair basit bir örnek için [native_app](https://github.com/dart-lang/samples/tree/main/native_app) örneğine başvurun.

### Alt komutlar

Aşağıdaki tablo, `dart compile` komutunun alt komutlarını gösterir.

| Alt komut | Çıktı | Açıklama |
|-----------|-------|----------|
| [`exe`](https://dart.dev/tools/dart-compile#exe) | Kendi kendine yeten (self-contained) çalıştırılabilir dosya | Kaynak kodun makine koduna derlenmiş hâlini ve küçük bir [Dart çalışma zamanını](https://dart.dev/overview#runtime) içeren, mimariye özgü, bağımsız bir çalıştırılabilir dosya. |
| [`aot-snapshot`](https://dart.dev/tools/dart-compile#aot-snapshot) | AOT modülü | Kaynak kodun makine koduna derlenmiş hâlini içeren, Dart çalışma zamanı içermeyen, mimariye özgü bir dosya. |
| [`jit-snapshot`](https://dart.dev/tools/dart-compile#jit-snapshot) | JIT modülü | Tüm kaynak kodun ara temsilini ve programın bir eğitim çalıştırması (training run) sırasında yürütülen kaynak kodun optimize edilmiş temsilini içeren, mimariye özgü bir dosya. Eğitim verileri iyiyse JIT ile derlenmiş kod, AOT koduna göre daha yüksek tepe performansa sahip olabilir. |
| [`kernel`](https://dart.dev/tools/dart-compile#kernel) | Kernel modülü | Kaynak kodun taşınabilir [ara temsili](https://github.com/dart-lang/sdk/blob/main/pkg/kernel/binary.md). |
| [`js`](https://dart.dev/tools/dart-compile#js) | JavaScript | Kaynak koddan derlenmiş, dağıtıma hazır bir JavaScript dosyası (`.js`) ve kaynak haritası (`.js.map`). |
| [`wasm`](https://dart.dev/tools/dart-compile#wasm) | WebAssembly | Bir WebAssembly modülü (`.wasm`), eşlik eden JavaScript çalışma zamanı (`.mjs`) ve kaynak haritası (`.wasm.map`). |

### Çıktı türleri

Aşağıdaki bölümlerde, `dart compile` komutunun üretebildiği her çıktı türü hakkında ayrıntılar yer alır.

#### Kendi kendine yeten çalıştırılabilir dosyalar (`exe`)

`exe` alt komutu; Windows, macOS veya Linux için bağımsız bir çalıştırılabilir dosya üretir.
_Bağımsız çalıştırılabilir dosya_ (standalone executable), belirtilen Dart dosyasından ve bağımlılıklarından derlenen yerel makine kodunun yanı sıra tip denetimini ve çöp toplamayı (garbage collection) yöneten küçük bir [Dart çalışma zamanı](https://dart.dev/overview#runtime) içerir.

Çıktı dosyasını diğer çalıştırılabilir dosyalar gibi dağıtabilir ve çalıştırabilirsiniz.

Uygulamanızı derleyin ve çıktı dosyasını belirleyin:

```console
$ dart compile exe bin/myapp.dart -o /tmp/myapp
```

Başarılı olduğunda bu komut aşağıdaki çıktıyı verir:

```console
Generated: /tmp/myapp
```

Derlenmiş çalıştırılabilir dosyanızı çalıştırın:

```console
$ /tmp/myapp
```

##### Çapraz derleme (exe)

> [!NOTE]
> Linux ARM64 ve x64 için çapraz derleme desteği Dart 3.8 ile eklendi.
>
> Linux ARM ve RISCV64 desteği Dart 3.9 ile eklendi.

Aşağıdaki tablo, hangi 64 bit ana bilgisayar (host) işletim sistemlerinin hangi hedeflere çapraz derlemeyi desteklediğini gösterir:

| 64 bit ana bilgisayar OS | Linux ARM | Linux ARM64 | Linux RISCV64 | Linux x64 |
|--------------------------|-----------|-------------|---------------|-----------|
| Linux                    | ✓         | ✓           | ✓             | ✓         |
| macOS                    | ✓         | ✓           | ✓             | ✓         |
| Windows                  | ✓         | ✓           | ✓             | ✓         |

Çapraz derlemeyi kullanmak için aşağıdaki bayrakları ekleyin:

- `--target-os=linux`: Derlenen çalıştırılabilir dosya için hedef işletim sistemi.
  Çapraz derleme, hedef işletim sistemi olarak yalnızca Linux'u destekler.

- `--target-arch=value`: Derlenen çalıştırılabilir dosya için hedef mimari.
  Bu bayrağın değeri aşağıdaki mimarilerden biri olabilir:

  - `arm`: 32 bit ARM işlemci
  - `arm64`: 64 bit ARM işlemci
  - `riscv64`: 64 bit RISC-V (RV64GC) işlemci
  - `x64`: x86-64 işlemci

Aşağıdaki komut, 64 bit bir Linux sistemi için bağımsız bir çalıştırılabilir dosyanın nasıl çapraz derleneceğini gösterir:

```console
$ dart compile exe \
  --target-os=linux \
  --target-arch=x64 \
  hello.dart
```

Bu komut dahili olarak ek Dart SDK ikili dosyalarını indirir ve bunları `~/.dart` dizininde önbelleğe alır.

Komutla birlikte `--verbose` bayrağı belirtildiğinde elde edilen örnek bir çıktı şöyledir:

```console
Downloading https://storage.googleapis.com/dart-archive/channels/dev/signed/hash/...4864.../sdk/gen_snapshot_macos_arm64_linux_x64...
Downloading https://storage.googleapis.com/dart-archive/channels/dev/raw/hash/...64e44.../sdk/dartaotruntime_linux_x64...
Specializing Platform getters for target OS linux.
Generating AOT kernel dill.
Compiling /tmp/hello.dart to /tmp/hello.exe using format Kind.exe:
Generating AOT snapshot. path/to/dir/.dart/3.8.0-265.0.dev/gen_snapshot_macos_arm64_linux_x64 []
Generating executable.
Marking binary executable.
Generated: /tmp/hello.exe
```

##### İmzalama

`dart compile exe` ile oluşturulan çalıştırılabilir dosyalar, macOS ve Windows'ta imzalamayı destekler.

Platforma özgü kod imzalama hakkında daha fazla bilgi edinmek için bu işletim sistemlerinin platform belgelerine başvurun:

* Windows [`SignTool.exe` belgeleri](https://docs.microsoft.com/dotnet/framework/tools/signtool-exe)
* [Apple Code Signing kılavuzu](https://developer.apple.com/support/code-signing/)

##### Bilinen sınırlamalar (exe)

`exe` alt komutunun bilinen sınırlamaları şunlardır:

* `dart:mirrors` ve `dart:developer` desteklenmez.
  Kullanabileceğiniz çekirdek kütüphanelerin tam listesi için [Çok platformlu](https://dart.dev/libraries#multi-platform-libraries) ve [Yerel platform](https://dart.dev/libraries#native-platform-libraries) kütüphane tablolarına başvurun.

* Çapraz derleme desteklenir, ancak hedef işletim sistemi Linux ile sınırlıdır.
  Daha fazla bilgi için [Çapraz derleme](https://dart.dev/tools/dart-compile#cross-compilation-exe) bölümüne başvurun.

#### AOT modülleri (`aot-snapshot`)

Birden çok komut satırı uygulaması dağıtırken disk alanı gereksinimlerini azaltmak için AOT modüllerini kullanın.
`aot-snapshot` alt komutu, uygulamanızı derlediğiniz geçerli mimariye özgü bir çıktı dosyası üretir.

Örneğin, `.aot` dosyasını oluşturmak için macOS kullanıyorsanız bu dosya yalnızca macOS'ta çalışabilir.
Dart, Windows, macOS ve Linux'ta AOT modüllerini destekler.

Uygulamanızı derleyin ve çıktı dosyasını belirleyin:

```console
$ dart compile aot-snapshot bin/myapp.dart
```

Başarılı olduğunda bu komut aşağıdaki çıktıyı verir:

```console
Generated: /Users/me/myapp/bin/myapp.aot
```

Derlenmiş uygulamanızı proje kök dizininizden çalıştırın:

```console
$ dartaotruntime bin/myapp.aot
```

Daha fazla bilgi için [`dartaotruntime` belgelerine](https://dart.dev/tools/dartaotruntime) başvurun.

##### Çapraz derleme (aot-snapshot)

`aot-snapshot` alt komutu için çapraz derleme desteği, `exe` alt komutu için sunulanla aynıdır.
Daha fazla bilgi için [Kendi kendine yeten çalıştırılabilir dosyalar (`exe`)](https://dart.dev/tools/dart-compile#cross-compilation-exe) bölümüne başvurun.

##### Bilinen sınırlamalar (aot-snapshot)

`aot-snapshot` alt komutu, `exe` alt komutuyla aynı sınırlamalara sahiptir.
Daha fazla bilgi için [Kendi kendine yeten çalıştırılabilir dosyalar (`exe`)](https://dart.dev/tools/dart-compile#known-limitations) bölümüne başvurun.

#### JIT modülleri (`jit-snapshot`)

JIT modülleri, bir programın eğitim çalıştırması (training run) sırasında oluşturulan tüm ayrıştırılmış sınıfları ve derlenmiş kodu içerir.

Bir eğitim çalıştırmasından JIT modülü derleyin:

```console
$ dart compile jit-snapshot bin/myapp.dart
```

Çıktı aşağıdakine benzer olur:

```console
Compiling bin/myapp.dart to jit-snapshot file bin/myapp.jit.
Hello world!
```

Derlenmiş JIT modülünü çalıştırın:

```console
$ dart run bin/myapp.jit
```

Çıktı aşağıdakine benzer olur:

```console
Hello world!
```

Bir uygulama modülünden çalıştırırken Dart VM, eğitim çalıştırması sırasında zaten kullanılmış olan sınıfları ve fonksiyonları ayrıştırmak veya derlemek zorunda kalmaz; böylece VM kodunuzu daha erken çalıştırmaya başlar.

Bu modüller, [`kernel` alt komutuyla](https://dart.dev/tools/dart-compile#kernel) üretilen modüllerin aksine mimariye özgüdür.

#### Taşınabilir modüller (`kernel`)

Bir uygulamayı, tüm işletim sistemlerinde ve CPU mimarilerinde çalışan tek ve taşınabilir bir dosya hâlinde paketlemek için `kernel` alt komutunu kullanın.
Bir kernel modülü, bir Dart programının soyut sözdizimi ağacının (abstract syntax tree) ikili biçimini ([Kernel AST](https://github.com/dart-lang/sdk/blob/main/pkg/kernel/README.md)) içerir.

Bir kernel modülü oluşturun:

```console
$ dart compile kernel bin/myapp.dart
```

Çıktı aşağıdakine benzer olur:

```console
Compiling bin/myapp.dart to kernel file bin/myapp.dill.
```

Derlenmiş kernel modülünü çalıştırın:

```console
$ dart run bin/myapp.dill
```

Kernel modülleri, Dart koduna kıyasla daha kısa başlangıç süresine sahip olsa da mimariye özgü AOT çıktı biçimlerinden çok daha yavaş başlayabilir.

#### JavaScript (`js`)

`js` alt komutu, Dart kodunu dağıtıma hazır JavaScript'e derler.
Derleyici varsayılan olarak hem JavaScript dosyasını (`.js`) hem de bir kaynak haritası dosyasını (`.js.map`) çıktı olarak verir.

> [!NOTE]
> Dart'tan JavaScript'e derleyiciyi doğrudan çalıştırmak yerine [`webdev` aracını](https://dart.dev/tools/webdev) kullanın.
>
> * [`webdev build`](https://dart.dev/tools/webdev#build) komutu varsayılan olarak küçültülmüş (minified), dağıtıma hazır JavaScript üretir.
>
> * [`webdev serve`](https://dart.dev/tools/webdev#serve) komutu varsayılan olarak geliştirme sırasında çalıştırma ve hata ayıklama için JavaScript modülleri üretir.

##### Seçenekler

`dart compile js` komutu, JavaScript kodu derlemesini özelleştirmek için birden çok seçeneğe sahiptir.

* [Temel seçenekler](#temel-seçenekler)
* [Yol ve ortam seçenekleri](#yol-ve-ortam-seçenekleri)
* [Görüntüleme seçenekleri](#görüntüleme-seçenekleri)
* [Analiz seçenekleri](#analiz-seçenekleri)

###### Temel seçenekler

Yaygın seçenekler şunlardır:

- `-o <file>` veya `--output=<file>`: Çıktıyı `<file>` dosyasına üretir.
  Belirtilmezse çıktı `out.js` adlı bir dosyaya yazılır.

- `--enable-asserts`: Assertion denetimini etkinleştirir.

- `-O{0|1|2|3|4}`: Dosya boyutunu küçültmek ve kod performansını artırmak için yapılan optimizasyonları denetler.
  Bu optimizasyonlar hakkında daha fazla bilgi edinmek için `dart compile js -hv` komutunu çalıştırın.

  * `-O0`: Birçok optimizasyonu devre dışı bırakır.
  * `-O1`: Varsayılan optimizasyonları etkinleştirir.
  * `-O2`: `-O1` optimizasyonlarını ve bunlara ek olarak dil semantiğine saygı gösteren ve tüm programlar için güvenli olan ek optimizasyonları (küçültme gibi) etkinleştirir.

    > [!NOTE]
    > `-O2` ile tiplerin dizgi (string) gösterimleri, geliştirme JavaScript derleyicisiyle derlendiğinde Dart VM'dekilerle artık aynı değildir.

  * `-O3`: `-O2` optimizasyonlarını etkinleştirir ve örtük (implicit) tip denetimlerini atlar.

    > [!WARNING]
    > Tip denetimlerini atlamak, uygulamanızın tip hataları nedeniyle çökmesine neden olabilir.
    > `-O3` kullanmadan önce uygulamanızın `Error` türünün hiçbir alt türünü (`TypeError` gibi) **asla** fırlatmadığından emin olmak için **`-O2` ile test edin**.

  * `-O4`: `-O3` ile aynı varsayımlarla, ancak ondan daha agresif optimizasyonlar etkinleştirir.

    > [!WARNING]
    > `-O4` optimizasyonları girdi verilerindeki değişimlere karşı hassastır.
    > `-O4`'e güvenmeden önce **kullanıcı girdisindeki uç durumları test edin**.

- `--no-source-maps`: Kaynak haritası dosyası üretmez.
  `dart compile js` varsayılan olarak oluşturulan JavaScript kodunun yanında otomatik olarak bir `.js.map` kaynak haritası dosyası çıktı verir.
  Kaynak haritası üretimini devre dışı bırakmak için bu bayrağı kullanın.
  Kaynak haritalarını dağıtırken güvenlik ve gizlilik konularında bilgi için [Web dağıtımı](https://dart.dev/web/deployment#manage-source-maps-and-unneeded-build-files) sayfasına bakın.

- `-h` veya `--help`: Yardımı görüntüler. Tüm seçenekler hakkında bilgi almak için `-hv` kullanın.

###### Yol ve ortam seçenekleri

Diğer bazı kullanışlı seçenekler şunlardır:

- `--packages=<path>`: Paket çözümleme yapılandırma dosyasının yolunu belirtir.
  Daha fazla bilgi için [Dart paket yapılandırma dosyası](https://github.com/dart-lang/language/blob/main/accepted/2.8/language-versioning/package-config-file-v2.md) belirtimine göz atın.

- `-D<flag>=<value>`: [`String.fromEnvironment`](https://api.dart.dev/dart-core/String/String.fromEnvironment.html), [`int.fromEnvironment`](https://api.dart.dev/dart-core/int/int.fromEnvironment.html), [`bool.fromEnvironment`](https://api.dart.dev/dart-core/bool/bool.fromEnvironment.html) veya [`bool.hasEnvironment`](https://api.dart.dev/dart-core/bool/bool.hasEnvironment.html) ile erişilebilen bir ortam bildirimi (environment declaration) ve değer çifti tanımlar.
  Ortam bildirimleri hakkında daha fazla bilgi için [Uygulamaları derleme ortamı bildirimleriyle yapılandırma](https://dart.dev/libraries/core/environment-declarations) sayfasına bakın.

- `--version`: `dart` için sürüm bilgisini görüntüler.

###### Görüntüleme seçenekleri

Aşağıdaki seçenekler, derleyici çıktısını denetlemenize yardımcı olur.

- `--suppress-warnings`: Uyarıları göstermez.

- `--suppress-hints`: İpuçlarını (hints) göstermez.

- `--terse`: Tanıları, teşhis edilen sorunlardan nasıl kurtulunacağını önermeden yayar.

- `-v` veya `--verbose`: Çok sayıda bilgi görüntüler.

###### Analiz seçenekleri

Aşağıdaki seçenekler, Dart kodu üzerinde yapılan analizi denetler.

- `--fatal-warnings`: Uyarıları derleme hatası olarak ele alır.

- `--enable-diagnostic-colors`: Tanı mesajlarına renk ekler.

- `--show-package-warnings`: Paketlerden kaynaklanan uyarıları ve ipuçlarını gösterir.

- `--csp`: Oluşturulan çıktıda dinamik kod üretimini devre dışı bırakır.
  Bu, CSP kısıtlamalarını karşılamak için gereklidir
  (bkz. [W3C Content Security Policy.](https://www.w3.org/TR/CSP/))

- `--dump-info`: Oluşturulan kod hakkında bilgi içeren (`.info.json` uzantılı) bir dosya üretir.
  Oluşturulan dosyayı [dart2js_info](https://github.com/dart-lang/sdk/blob/main/pkg/dart2js_info/README.md) içindeki araçlarla inceleyebilirsiniz.

- `--[no-]deprecated-js-interop`: Kullanımdan kaldırılmış `dart:*` JS birlikte çalışabilirlik (interop) ve web kütüphaneleri (`dart:html`, `dart:indexed_db`, `dart:js`, `dart:js_util`, `dart:svg`, `dart:web_audio` ve `dart:web_gl`) ile bunları içe aktaran paketler (`package:js` gibi) için desteği etkinleştirir veya devre dışı bırakır.
  Varsayılan olarak etkindir (`--deprecated-js-interop`).
  `--no-deprecated-js-interop` bayrağını verdiğinizde bu kütüphanelerden herhangi birini içe aktarmak, kullanımdan kaldırılmış kütüphanelere giden en kısa içe aktarma yollarını bildiren bir derleme zamanı hatasıyla sonuçlanır.
  Ayrıca bunların `dart.library.*` ortam koşulları (`dart.library.html` ve `dart.library.js_util` gibi) koşullu içe aktarmalarda ve [`bool.fromEnvironment`](https://api.dart.dev/dart-core/bool/bool.fromEnvironment.html) içinde `false` olarak değerlendirilir.
  Ayrıntılar için [Kullanımdan kaldırılmış JS interop kütüphanelerine izin vermeme](https://dart.dev/interop/js-interop/past-js-interop#disallow-deprecated-js-interop) bölümüne başvurun.

##### Bir web uygulamasını derleme

Örneğin, bir Dart uygulamasını optimize edilmiş JavaScript'e derlemek için aşağıdaki komutu çalıştırın:

```console
$ dart compile js -O2 -o out/main.js web/main.dart
```

##### Üretim web derlemesini iyileştirme

Tip çıkarımını iyileştirmek, dosya boyutunu azaltmak ve JavaScript performansını artırmak için şu uygulamaları izleyin:

* `Function.apply()` kullanmayın.
* `noSuchMethod()` metodunu geçersiz kılmayın (override).
* Değişkenleri `null` olarak ayarlamaktan kaçının.
* Her fonksiyona veya metoda ilettiğiniz argümanların tiplerinde tutarlı olun.

> [!TIP]
> Uygulamanızın içerdiği kütüphanelerin boyutu konusunda endişelenmeyin.
> Üretim derleyicisi, kullanılmayan sınıfları, fonksiyonları ve metotları çıkarmak için ağaç sallama (tree shaking) uygular.
> İhtiyaç duyacağınızı düşündüğünüz kütüphaneleri içe aktarın ve derleyicinin ihtiyaç duymadıklarını ayıklamasına izin verin.

JavaScript uygulamalarını derleme ve dağıtma hakkında daha fazla bilgi için [Web dağıtımı](https://dart.dev/web/deployment) sayfasına başvurun.

#### WebAssembly (`wasm`)

`wasm` alt komutu, Dart kodunu önceden (AOT) bir WebAssembly (WasmGC) modülüne derler (`dart2wasm`).
Derleyici varsayılan olarak `.wasm` modülünü, eşlik eden `.mjs` JavaScript çalışma zamanı dosyasını ve bir `.wasm.map` kaynak haritası dosyasını üretir.

Örneğin, bir Dart web uygulamasını optimize edilmiş WebAssembly'ye derlemek için aşağıdaki komutu çalıştırın:

```console
$ dart compile wasm -O2 -o site/main.wasm web/main.dart
```

| Seçenek | Açıklama |
| :--- | :--- |
| `-O0` ile `-O4` arası | Kod boyutu ve çalışma hızı için derleyici optimizasyonlarını denetler (`-O1` varsayılandır, `-O2` küçültme (minification) ekler ve hata ayrıntılarını çıkarır, `-O3` örtük tip denetimlerini atlar, `-O4` dizin sınırı denetimlerini atlar). |
| `--minify` | Çalışma zamanı adlarını (`<obj>.runtimeType.toString()` gibi) küçültür. `-O2` ve üzerinde varsayılan olarak etkindir. |
| `--[no-]strip-wasm` | Statik sembol `name` bölümünü çıktı `.wasm` ikili dosyasından çıkarır (varsayılan olarak etkindir). Profil çıkarırken okunabilir fonksiyon adları için `--no-strip-wasm` verin. |
| `--[no-]source-maps` | `.wasm` çıktısının yanında bir `.wasm.map` kaynak haritası dosyası üretir (varsayılan olarak etkindir). |
| `--[no-]enable-deferred-loading` | `deferred as` içe aktarmalarını, istek üzerine yüklenen ayrı `.wasm` modüllerine böler. |
| `--standalone` | JS çalışma zamanı bağımlılığı olmayan bağımsız bir `.wasm` ikili dosyası üretir (`dart:js_interop` ve `--enable-deferred-loading` kullanımına izin vermez). |
| `-D<key>=<value>` veya `--define=<key>=<value>` | `String.fromEnvironment`, `bool.fromEnvironment` ve `int.fromEnvironment` için derleme zamanı ortam bildirimlerini tanımlar. |

Wasm uygulamalarını derleme, optimize etme ve yükleme ayrıntıları için [WebAssembly derlemesi](https://dart.dev/web/wasm) sayfasına başvurun.
Üretimde `.wasm` varlıklarını sunma ve kaynak haritalarını yönetme hakkında bilgi edinmek için [Web dağıtımı](https://dart.dev/web/deployment#serving-wasm-in-production) sayfasına başvurun.

---

## 13. dart create

> **Kaynak:** <https://dart.dev/tools/dart-create>

Dart projeleri oluşturmak için komut satırı aracı.

Bu kılavuz, bir Dart projesi oluşturmak için `dart create` komutunun nasıl kullanılacağını açıklar.

### Genel bakış

`dart create` komutu, desteklenen çeşitli şablonlardan birini kullanarak bir Dart projesi oluşturur.
Aynı işlev IDE'lerde de bulunur.

> [!TIP]
> Bu ve diğer `dart` komutları hakkında daha fazla bilgi edinmek için [Dart komut satırı aracı sayfasına](https://dart.dev/tools/dart-tool) göz atın.

`dart create` komutunu çalıştırdığınızda önce proje dosyalarını içeren bir dizin oluşturur.
Ardından (`--no-pub` bayrağını belirtmediğiniz sürece) paket bağımlılıklarını alır.

### Temel bir Dart projesi oluşturma

Temel bir Dart projesi oluşturmak için `dart create` komutunun ardından projenizin adını yazın.
Aşağıdaki örnekte, basit bir konsol uygulaması (varsayılan şablon) içeren `my_cli` adlı bir dizin oluşturulur:

```console
$ dart create my_cli
```

### Şablon belirtme

Farklı bir şablon kullanmak için `-t` (veya `--template`) bayrağını ve ardından şablon adını yazın:

```console
$ dart create -t web my_web_app
```

`-t` bayrağı, hangi türde bir Dart projesi oluşturmak istediğinizi belirtmenizi sağlar.
Şablon belirtmezseniz `dart create` varsayılan olarak `console` şablonunu kullanır.

### Kullanılabilir şablonlar

Aşağıdaki tablo, `-t` bayrağıyla kullanabileceğiniz şablonları gösterir:

| Şablon         | Açıklama                                                                                                          |
|----------------|-------------------------------------------------------------------------------------------------------------------|
| `cli`          | [`package:args`](https://pub.dev/packages/args) ile temel argüman ayrıştırması içeren bir komut satırı uygulaması. |
| `console`      | Bir komut satırı uygulaması (varsayılan şablon).                                                                  |
| `package`      | Paylaşılan Dart kütüphanelerini içeren bir paket.                                                                 |
| `server-shelf` | [shelf](https://pub.dev/packages/shelf) ile oluşturulmuş bir sunucu.                                              |
| `web`          | Temel Dart kütüphaneleriyle oluşturulmuş bir web uygulaması.                                                      |

Bu şablonlar, [paket düzeni kurallarına](https://dart.dev/tools/pub/package-layout) uyan bir dosya yapısı oluşturur.

### Ek seçenekler

Ayrıca `dart create` komutuyla aşağıdaki işlemleri yapabilirsiniz.

#### Proje oluşturmayı zorlama

Belirtilen dizin zaten varsa `dart create` başarısız olur.
`--force` bayrağıyla proje oluşturmayı zorlayabilirsiniz:

```console
$ dart create --force <DIRECTORY>
```

#### Yardım alma

Komut satırı seçenekleri hakkında daha fazla bilgi için `--help` bayrağını kullanın:

```console
$ dart create --help
```

---

## 14. dart doc

> **Kaynak:** <https://dart.dev/tools/dart-doc>

Herkese açık Dart kütüphaneleri için HTML başvuru belgelerinin nasıl üretileceğini öğrenin.

`dart doc` komutu, Dart kaynak kodu için HTML başvuru belgeleri üretir.

### Belge yazma

Üretilen belgelere başvuru metni ve örnekler eklemek için [Markdown](https://pub.dev/packages/markdown) biçimlendirmesiyle [belge yorumlarını (documentation comments)](https://dart.dev/language/comments#documentation-comments) kullanın.
Doc yorumları yazma konusunda rehberlik için [Effective Dart: Documentation](https://dart.dev/effective-dart/documentation) kılavuzuna göz atın.

### API belgelerini üretme

> [!NOTE]
> Belge üretmek için önce [`dart pub get`](https://dart.dev/tools/pub/cmd/pub-get) komutunu çalıştırmanız ve paketinizin [`dart analyze`](https://dart.dev/tools/dart-analyze) tarafından hatasız geçmesi gerekir.

Paketiniz için belge üretmek üzere paketin kök dizininden `dart doc .` komutunu çalıştırın.
Örneğin, `my_package` paketi için API belgeleri üretmek şuna benzeyebilir:

```console
$ cd my_package
$ dart pub get
$ dart doc .
Documenting my_package...
...
Success! Docs generated into /Users/me/projects/my_package/doc/api
```

`dart doc`, varsayılan olarak üretilen belgeleri ve destek dosyalarını `doc/api` dizinine yerleştirir.
Çıktı dizinini değiştirmek için `--output` bayrağıyla bir yol belirtin:

```console
$ dart doc --output=api_docs .
```

Paket kurulumunuzda veya belge yorumlarınızda herhangi bir sorun varsa `dart doc` bunları hata veya uyarı olarak çıktılar.
Üretilen belgeleri kaydetmeden yalnızca sorunları denetlemek istiyorsanız `--dry-run` bayrağını ekleyin:

```console
$ dart doc --dry-run .
```

#### Üretimi yapılandırma

`dart doc` komutunun belgeleri nasıl üreteceğini yapılandırmak için paketinizin kök dizininde `dartdoc_options.yaml` adlı bir dosya oluşturun.

Dosyanın biçimi ve desteklenen yapılandırma seçenekleri hakkında daha fazla bilgi için [dart.dev/go/dartdoc-options-file](https://dart.dev/go/dartdoc-options-file) adresine göz atın.

### Üretilen belgeleri görüntüleme

`dart doc` ile üretilen belgeleri çeşitli şekillerde görüntüleyebilirsiniz.

#### Yerel belgeleri görüntüleme

`dart doc` ile ürettiğiniz veya çevrimiçi indirdiğiniz API belgelerini görüntülemek için bunları bir HTTP sunucusuyla yüklemeniz gerekir.

Dosyaları sunmak için herhangi bir HTTP sunucusu kullanabilirsiniz.
pub.dev'deki [`package:dhttpd`](https://pub.dev/packages/dhttpd) paketini kullanmayı düşünebilirsiniz.

Üretilen belgeleri sunmak için `package:dhttpd` paketini doğrudan pub.dev'den çalıştırın ve üretilen belgelerinizin yolunu belirtin.
Aşağıdaki komut, `doc/api` konumundaki API belgelerini sunar:

```console
$ dart run dhttpd@ --path doc/api
```

Üretilen belgeleri tarayıcınızda okumak için `dhttpd` tarafından çıktı olarak verilen bağlantıyı, genellikle `http://localhost:8080` adresini açın.

#### Barındırılan belgeleri görüntüleme

Üretilen API belgelerinizi, statik web içeriğini destekleyen herhangi bir barındırma hizmetini kullanarak çevrimiçi de barındırabilirsiniz.
Yaygın iki seçenek [Firebase hosting](https://firebase.google.com/docs/hosting) ve [GitHub pages](https://pages.github.com/) hizmetleridir.

#### Paket belgelerini görüntüleme

[pub.dev sitesi](https://pub.dev), yüklenen bir paketin herkese açık kütüphaneleri için belgeleri üretir ve barındırır.

Bir paketin üretilmiş belgelerini görüntülemek için paketin sayfasına gidin ve sayfanın sağ tarafındaki bilgi kutusunda bulunan **API reference** bağlantısını açın.
Örneğin `package:http` için API belgelerini [pub.dev/documentation/http](https://pub.dev/documentation/http) adresinde bulabilirsiniz.

#### Çekirdek kütüphane belgelerini görüntüleme

`dart doc`, Dart çekirdek kütüphaneleri için API başvuru belgelerini üretmek için de kullanılır.

Dart SDK başvuru belgelerini görüntülemek için, geliştirme yaptığınız Dart yayın kanalına karşılık gelen api.dart.dev bağlantısını ziyaret edin:

| Dal      | Üretilen belgeler                                        |
|----------|----------------------------------------------------------|
| `stable` | [api.dart.dev/stable](https://api.dart.dev)              |
| `beta`   | [api.dart.dev/beta](https://api.dart.dev/beta)           |
| `dev`    | [api.dart.dev/dev](https://api.dart.dev/dev)             |
| `main`   | [api.dart.dev/main](https://api.dart.dev/main)           |

### Sorun giderme

`dart doc` ile üretilen belgelerdeki yaygın sorunları belirlemek ve çözmek için aşağıdaki başvuru bölümüne bakın.

#### Arama çubuğu yüklenemedi

Üretilen belgelerin arama çubukları çalışmıyorsa veya "Failed to initialize search" gibi bir metin içeriyorsa aşağıdaki durumlardan biri söz konusu olabilir:

1. Belgelere kendi dosya sisteminizden erişiyorsunuz ancak bunlar bir HTTP sunucusuyla sunulup yüklenmiyor.
   Yerel API belgelerinin nasıl sunulacağını öğrenmek için [üretilen belgelerin yerel olarak nasıl görüntüleneceğine](https://dart.dev/tools/dart-doc#view-local) göz atın.
2. `dart doc` tarafından üretilen `index.json` dosyası belge dizininde veya barındırma yaptığınız web sunucusunda eksik ya da erişilemez durumda.
   Belgeleri yeniden üretmeyi ve barındırma yapılandırmanızı doğrulamayı deneyin.

#### Kenar çubuğu yüklenemedi

Üretilen belgelerin kenar çubukları eksikse veya "Failed to load sidebar" gibi bir metin içeriyorsa aşağıdaki durumlardan biri söz konusu olabilir:

1. Belgelere kendi dosya sisteminizden erişiyorsunuz ancak belgeler bir HTTP sunucusuyla sunulup yüklenmiyor.
   Yerel API belgelerinin nasıl sunulacağını öğrenmek için [yerel belgelerin nasıl görüntüleneceğine](https://dart.dev/tools/dart-doc#view-local) göz atın.
2. Üretilen belgelerin base-href davranışı yapılandırılmış.
   Bu yapılandırma seçeneği kullanımdan kaldırılmıştır ve artık kullanılmamalıdır.
   Seçeneği kaldırıp `dart doc` komutunun varsayılan davranışını kullanmayı deneyin.
   Varsayılan davranış üretilen belgelerinizdeki bağlantıları bozuyorsa lütfen [bir sorun bildirin](https://github.com/dart-lang/dartdoc/issues).

#### Eksik API belgeleri

Belgelerinin olmasını beklediğiniz bir API için üretilmiş belgeleri bulamıyor veya bunlara erişemiyorsanız aşağıdaki durumlardan biri söz konusu olabilir:

1. Paket, aradığınız API'yi herkese açık bir API olarak sunmuyor.
   `dart doc`, yalnızca diğer paketlerin içe aktarıp kullanabilmesi için sunulan herkese açık kütüphaneler ve üyeler için belge üretir.
   Bir paketin herkese açık kütüphanelerini yapılandırma hakkında daha fazla bilgi için paket düzeni kılavuzundaki [herkese açık kütüphaneler](https://dart.dev/tools/pub/package-layout#public-libraries) bölümüne göz atın.
2. Erişmeye çalıştığınız URL'de büyük/küçük harf kullanımı yanlış.
   `dart doc`, varsayılan olarak büyük/küçük harfe duyarlı, karşılık gelen kaynak bildirimleriyle eşleşen ve `.html` uzantılı dosya adları üretir.
   URL'nin bu beklentilerle eşleştiğini doğrulamayı deneyin.

#### İkonların olması gereken yerde metin görünüyor

Menü ve tema düğmeleri gibi ikonlar yerine metin görüyorsanız tarayıcınız büyük olasılıkla Material Symbols yazı tipini yükleyememiştir.
Bunu çözmek için bazı seçenekler şunlardır:

1. Google Fonts sunucularına erişime izin veren bir proxy kullanmayı deneyin.
2. Üretilen sayfaları yazı tipinin yerel bir sürümünü kullanacak şekilde güncelleyin.

---

## 15. dart fix

> **Kaynak:** <https://dart.dev/tools/dart-fix>

Komut satırı aracı: analiz düzeltmelerini uygular ve API kullanımlarını yeni sürümlere taşır.

`dart fix` komutu iki tür sorunu bulur ve düzeltir:

* [`dart analyze`](https://dart.dev/tools/dart-analyze) tarafından tespit edilen ve otomatik düzeltmesi bulunan analiz sorunları
  (bazen _hızlı düzeltme (quick fix)_ veya _kod eylemi (code action)_ olarak da adlandırılır).

* Dart ve Flutter SDK'larının ya da veri odaklı düzeltmeler (data-driven fixes) sunan bağımlılıkların
  daha yeni sürümlerine geçerken eskimiş API kullanımları.

  Bir paket bakımcısıysanız,
  paketinizin API'sini değiştirdiğinizde kullanıcılarınızın geçişini kolaylaştırmak için
  [veri odaklı düzeltmeler](https://dart.dev/tools/pub/data-driven-fixes) yazabilirsiniz.

> [!TIP]
> `dart fix` komutunu video formatında öğrenmek için
> **Decoding Flutter** üzerindeki bu [ayrıntılı incelemeye](https://www.youtube.com/watch?v=OBIuSrg_Quo) göz atın
> ("Using Dart analyze & Dart fix").

### Düzeltmeleri uygulama

Önerilen değişiklikleri önizlemek için `--dry-run` bayrağını (flag) kullanın:

```console
$ dart fix --dry-run
```

Önerilen değişiklikleri uygulamak için `--apply` bayrağını kullanın:

```console
$ dart fix --apply
```

### `dart fix` için seçenekler

`dart fix` komutuyla aşağıdaki seçenekler kullanılabilir.

#### `-h`, `--help`

`dart fix` için kullanım bilgisini yazdırır.

```console
$ dart fix --help
```

#### `-n`, `--dry-run`

Hiçbir dosyayı değiştirmeden önerilen değişiklikleri önizler.

```console
$ dart fix --dry-run
```

#### `--apply`

Önerilen değişiklikleri doğrudan kaynak dosyalara uygular.

```console
$ dart fix --apply
```

#### `--code`

Düzeltmeleri yalnızca belirli bir veya birkaç tanı (diagnostic) kodu için uygular.
Birden fazla tanı kodunu virgülle ayrılmış liste olarak belirtin.

```console
$ dart fix --apply --code=prefer_single_quotes,use_super_parameters
```

#### `--compare-to-golden`

Düzeltmeleri uygulamanın sonucunu,
beklenen kodu içeren golden dosyalarla karşılaştırır;
kaynak dosyaları değiştirmez.

```console
$ dart fix --compare-to-golden
```

Paket bakımcıları bu seçeneği veri odaklı düzeltmelerini doğrulamak için kullanabilir.
Bu testlerin nasıl yapılandırılıp çalıştırılacağını öğrenmek için
[Düzeltmelerinizi test edin](https://dart.dev/tools/pub/data-driven-fixes#test-your-fixes) bölümüne bakın.

### Analiz tabanlı düzeltmeleri özelleştirme

`dart fix` komutu, düzeltmeleri yalnızca bir tanı (diagnostic) tarafından
bir "sorun" tespit edildiğinde uygular.
Derleme hataları gibi bazı tanılar örtük olarak etkindir;
linter kuralları (lint) gibi diğerleri ise tercihler kişiden kişiye değiştiği için
[analiz seçenekleri dosyasında](https://dart.dev/tools/analysis) açıkça etkinleştirilmelidir.

Ek lint kurallarını etkinleştirerek uygulanabilecek düzeltme sayısını bazen artırabilirsiniz.
Her tanının ilişkili bir düzeltmesi olmadığını unutmayın.

#### Örnek

Şuna benzer bir kodunuz olduğunu düşünün:

```dart
class Vector2d {
  final double x, y;
  Vector2d(this.x, this.y);
}

class Vector3d extends Vector2d {
  final double z;
  Vector3d(final double x, final double y, this.z) : super(x, y);
}
```

Dart 2.17, süper başlatıcılar (super initializers) adlı yeni bir dil özelliği getirdi;
bu özellik `Vector3d` yapıcısını (constructor) daha derli toplu bir biçimde yazmanıza olanak tanır:

```dart
class Vector3d extends Vector2d {
  final double z;
  Vector3d(super.x, super.y, this.z);
}
```

`dart fix` komutunun mevcut kodu bu özelliği kullanacak şekilde yükseltmesini sağlamak
ve daha sonra bu özelliği kullanmayı unuttuğunuzda analyzer'ın sizi uyarmasını garantilemek için
`analysis_options.yaml` dosyanızı şu şekilde yapılandırın:

```yaml title="analysis_options.yaml"
linter:
  rules:
    - use_super_parameters
```

Kodunuzun gerekli [dil sürümünü](https://dart.dev/language/versioning) etkinleştirdiğinden emin olun.
Süper başlatıcılar Dart 2.17'de tanıtıldığı için
`pubspec.yaml` dosyasındaki alt SDK kısıtını en az bu sürüme güncelleyin:

```yaml title="pubspec.yaml"
environment:
  sdk: ">=2.17.0 <4.0.0"
```

Ardından önerilen değişiklikleri görüntülediğinizde aşağıdakini görmelisiniz:

```console
$ dart fix --dry-run
Computing fixes in myapp (dry run)... 9.0s

1 proposed fixes in 1 files.

lib/myapp.dart
  use_super_parameters • 1 fix
```

Analiz sonuçlarını ve davranışını özelleştirme hakkında daha fazla bilgi için
[Statik analizi özelleştirme](https://dart.dev/tools/analysis) sayfasına bakın.

### IDE desteği

Dart desteği olan bir düzenleyicide (editor) bir proje açtığınızda,
Dart analyzer projeyi `dart fix` ile onarılabilecek sorunlar için tarar.
Onarılacak sorunlar bulursa
düzenleyici istemler (prompt) gösterebilir ve hızlı düzeltmeler (kod eylemleri) sunabilir.

#### VS Code

VS Code'da,
düzeltmeler mevcut olduğunda Dart eklentisi (extension) bir istem görüntüler:

![VS Code'da 'dart fix' hakkında bildirim](https://dart.dev/assets/img/tools/vscode/dart_fix_notification.png)

`dart pub get` veya `dart pub upgrade` çalıştırdıktan sonra,
paket değişiklikleri `dart fix` ile onarılabilecek sorunlar ekliyorsa
VS Code bu istemi yine gösterebilir.

`dart fix` komutunu çalıştırmadan önce tüm dosyalarınızı kaydedin.
Bu, Dart'ın dosyalarınızın en güncel sürümlerini kullanmasını sağlar.

#### IntelliJ IDEA ve Android Studio

[JetBrains IDE'lerinde](https://dart.dev/tools/jetbrains-plugin),
vurgulanan herhangi bir kod tanısı üzerinde, kullanılabilir hızlı düzeltmeleri görüntülemek ve uygulamak için
Windows veya Linux'ta `Alt` + `Enter`,
macOS'ta `Option` + `Return` tuşlarına basın.

---

## 16. dart format

> **Kaynak:** <https://dart.dev/tools/dart-format>

Komut satırı aracı: Dart kaynak kodunu biçimlendirir.

Kodunuzu [Dart biçimlendirme yönergelerine](https://dart.dev/effective-dart/style#formatting) uygun hale getirmek için
`dart format` komutunu kullanın.
Bu biçimlendirme, Dart desteği olan bir IDE veya düzenleyici (editor) kullandığınızda elde ettiğiniz sonuçla aynıdır.

> [!TIP]
> Bu ve diğer `dart` komutları hakkında daha fazla bilgi için [Dart komut satırı aracı](https://dart.dev/tools/dart-tool) sayfasına göz atın.

### Biçimlendirilecek dosyaları belirtme

Bir veya daha fazla Dart dosyasını yeniden biçimlendirmek için
istediğiniz dosyaların veya dizinlerin yollarını verin.

#### Tek bir yol belirtme

Tek bir dosyanın veya dizinin yolunu verin.
Bir dizin yolu verirseniz
`dart format` alt dizinlere de iner.

**Örnek:** Geçerli dizindeki ve altındaki tüm Dart dosyalarını biçimlendirmek için:

```console
$ dart format .
```

#### Birden fazla yol belirtme

Birden fazla dosya veya dizin belirtmek için boşlukla ayrılmış bir liste kullanın.

**Örnek:** `lib` dizini altındaki tüm Dart dosyalarını
ve `bin` dizini altındaki bir Dart dosyasını biçimlendirmek için:

```console
$ dart format lib bin/updater.dart 
```

#### Dart dosyalarının üzerine yazmayı engelleme

Varsayılan olarak `dart format`, Dart dosyalarının **üzerine yazar**.

* Dosyaların üzerine yazılmasını istemiyorsanız `--output` veya `-o` bayrağını ekleyin.
* Biçimlendirilmiş dosyaların içeriğini almak için `-o show` veya `-o json` ekleyin.
* Yalnızca hangi dosyaların _değişeceğini_ görmek için `-o none` ekleyin.

```console
$ dart format -o show bin/my_app.dart
```

### Değişiklik olduğunda bildirim alma

Biçimlendirme değişiklikleri olduğunda `dart format` komutunun bir çıkış kodu (exit code) döndürmesini sağlamak için
`--set-exit-if-changed` bayrağını ekleyin.

* Değişiklik olursa `dart format` komutu `1` çıkış kodunu döndürür.
* Değişiklik olmazsa `dart format` komutu `0` çıkış kodunu döndürür.

Çıkış kodlarını sürekli entegrasyon (CI) sistemleriyle kullanarak
bu sistemlerin çıkış koduna karşılık başka bir eylemi tetiklemesini sağlayabilirsiniz.

```console
$ dart format -o none --set-exit-if-changed bin/my_app.dart
```

### Kaydederken biçimlendirme

Dart desteği olan birçok düzenleyici,
bir dosyayı kaydettiğinizde kodunuzu otomatik olarak biçimlendirebilir.

#### VS Code

[VS Code](https://dart.dev/tools/vs-code) içinde kaydederken biçimlendirmeyi etkinleştirmek için
`settings.json` dosyanıza aşağıdaki girdiyi ekleyin:

```json
{
  "[dart]": {
    "editor.formatOnSave": true
  }
}
```

#### IntelliJ ve Android Studio

IntelliJ IDEA ve Android Studio dahil [JetBrains IDE'lerinde](https://dart.dev/tools/jetbrains-plugin)
kaydederken biçimlendirmeyi etkinleştirmek için
[Kaydederken kodu otomatik olarak yeniden biçimlendirme](https://www.jetbrains.com/help/idea/reformat-and-rearrange-code.html#reformat-on-save)
yönergelerini izleyin.

### Neler değişir?

`dart format` aşağıdaki biçimlendirme değişikliklerini yapar:

* Boşlukları kaldırır.
* Her satırı 80 karakter veya daha kısa olacak şekilde böler.
* Birden fazla satıra bölünen her argüman veya parametre listesine sondaki virgül (trailing comma) ekler,
  bölünmeyenlerden ise kaldırır.
* Yorumları bir virgülün öncesine veya sonrasına taşıyabilir.

Dart kodu yazma ve biçimlendirme konusundaki en iyi uygulamalar hakkında daha fazla bilgi için
[Dart stil kılavuzuna](https://dart.dev/effective-dart/style) göz atın.

#### Biçimlendiriciyi yapılandırma

`dart format` çalıştırdığınızda biçimlendirici (formatter) varsayılan olarak
80 karakter veya daha kısa satır uzunluğunu kullanır.
Biçimlendiricinin davranışını, [`analysis_options.yaml`](https://dart.dev/tools/analysis) dosyasına
en üst düzey bir `formatter` bölümü ekleyerek yapılandırabilirsiniz.

##### Sayfa genişliği

Projeniz için satır uzunluğunu yapılandırın:

```yaml title="analysis_options.yaml"
formatter:
  page_width: 123
```

Analiz seçenekleri dosyası genellikle kökte bulunduğundan,
yapılandırılan satır uzunluğu paketteki her şey için geçerli olur.

##### Sondaki virgülleri koruma

Varsayılan olarak `dart format`, yapının birden fazla satıra bölünüp bölünmediğine bağlı olarak
sondaki virgülleri ekler veya kaldırır.
Bir yapının tek satıra sığsa bile bölünmesini zorlamak için
biçimlendiriciyi sondaki virgülleri koruyacak şekilde yapılandırın:

```yaml title="analysis_options.yaml"
formatter:
  trailing_commas: preserve
```

Bu etkinleştirildiğinde, bir argüman listesine, parametre listesine veya diğer yapılara
sondaki virgül eklemek, tek satıra sığsa bile biçimlendiricinin
onu birden fazla satıra bölmesini zorlar. Bu, belirli yapılar için
satır sonları üzerinde elle kontrol sağlar.
Bu, belirli yapılar için satır sonları üzerinde elle kontrol sağlar.

Tek bir dosyanın satır uzunluğunu, analiz seçeneklerini geçersiz kılarak yapılandırmak için
dosyanın en üstüne, diğer tüm kodlardan önce bir işaretçi yorum ekleyin:

```dart
// dart format width=123
```

> [!NOTE]
> Yapılandırılabilir biçimlendirici seçenekleri en az 3.7 [dil sürümü](https://dart.dev/language/versioning) gerektirir.
> `trailing_commas` seçeneği en az 3.8 gerektirir.

### Daha fazla bilgi

Ek komut satırı seçenekleri hakkında bilgi edinmek için
`dart help` komutunu kullanın veya
[dart_style paketinin](https://pub.dev/packages/dart_style) belgelerine bakın.

```console
$ dart help format
```

Biçimlendirme kararlarının ardındaki bağlam için
[biçimlendirici SSS](https://github.com/dart-lang/dart_style/wiki/FAQ) sayfasına göz atın.

---

## 17. dart info

> **Kaynak:** <https://dart.dev/tools/dart-info>

Komut satırı aracı: Dart araçlarına ilişkin tanılama (diagnostic) bilgilerini çıktı olarak verir.

`dart info` komutu,
kurulu `dart` araçları, çalışan Dart süreçleri
ve `pubspec.yaml` dosyası bulunan bir dizindeyseniz proje bilgileri hakkında tanılama bilgilerini çıktı olarak verir.
Çıktıdaki bilgiler, araç sorunlarında hata ayıklamak
veya hata bildirmek için kullanılabilir.

> [!TIP]
> Bu ve diğer `dart` komutları hakkında daha fazla bilgi için [Dart komut satırı aracı](https://dart.dev/tools/dart-tool) sayfasına göz atın.

> [!WARNING]
> `dart info` çıktısını bir hata bildirimine ekliyorsanız,
> çıktının yalnızca herkese açık olarak paylaşmaktan çekinmeyeceğiniz bilgiler
> içerdiğinden emin olmak için lütfen çıktıyı gözden geçirin.

Sisteminiz ve Dart kurulumunuzla ilgili genel bilgileri,
çalışan Dart süreçleri dahil, çıktı olarak almak için
herhangi bir dizinden `dart info` komutunu çalıştırın:

```console
$ dart info
```

Örneğin macOS'ta
çıktı aşağıdakine benzer görünür:

```markdown
#### General info

- Dart 2.19.2 (stable) (Tue Feb 7 18:37:17 2023 +0000) on "macos_arm64"
- on macos / Version 13.1 (Build 22C65)
- locale is en-US

#### Process info

| Memory |   CPU | Elapsed time | Command line                      |
| -----: | ----: | -----------: | ----------------------------------|
| 253 MB | 49.7% |        00:00 | analysis_server.dart.snapshot ... |
|  69 MB | 18.7% |        00:00 | dart analyze                      |   
```

Çıktıya proje bilgilerini dahil etmek için
`dart info` komutunu `pubspec.yaml` dosyası bulunan bir dizinde çalıştırın.
Ortaya çıkan çıktı, ek bir **Project info** bölümü içerir:

```plaintext
#### Project info

- sdk constraint: '>=2.19.2 <3.0.0'
- dependencies: path
- dev_dependencies: lints, test
```

Görüntülenen proje ve süreç bilgilerine dosya yollarını ve yol bağımlılıklarını (path dependencies) dahil etmek için
`--no-remove-file-paths` seçeneğini ekleyin:

```console
$ dart info --no-remove-file-paths
```

---

## 18. dart install

> **Kaynak:** <https://dart.dev/tools/dart-install>

Dart komut satırı araçlarını genel kullanım için kurar.

> [!NOTE]
> `dart install` desteği Dart 3.10'da tanıtıldı.

`dart install` komutu, Dart komut satırı araçlarını genel (global) kullanım için kurar.
`dart pub global activate` komutuna daha yeni bir alternatiftir.

### Paket kurma

Bir paketi kurmanın birkaç yolu vardır. Daha fazla bilgi için
aşağıdaki bölümlere bakın.

#### Genel bir paket kurma

Aşağıdaki komut, bir paketin `pubspec.yaml` dosyasındaki
[executables](https://dart.dev/tools/pub/pubspec#executables) bölümünde belirtilen tüm çalıştırılabilir dosyaları
PATH üzerine kurar.

```console
$ dart install [arguments] <package> [version-constraint]
```

Örneğin:

```console
$ dart install markdown
```

#### pub.dev paketi kurma

Aşağıdaki komut, pub.dev sitesindeki kurulacak bir paketi belirtir.

```console
$ dart install <pub.dev package>
```

Örneğin:

```console
$ dart install markdown
```

#### Git paketi kurma

Aşağıdaki komutlar, bir Git deposundaki bir paketi kurmak için kullanılabilir.

```console
$ dart install <Git URL>
```

Aşağıdaki örnek, `async_await` paketini
[GitHub](https://github.com/)'dan kurar:

```console
$ dart install https://github.com/dart-lang/async_await.git
```

Pub, paketi Git deposunun kökünde bulmayı bekler.
Farklı bir konum belirtmek için, depo köküne göreli bir yolla
`--git-path` seçeneğini kullanın:

```console
$ dart install \
  https://github.com/dart-lang/http.git \
  --git-path pkgs/http/
```

Pub, Git deposunun varsayılan dalını (branch) kullanır. Farklı bir dal veya
commit belirtmek için `--git-ref` seçeneğini kullanın:

```console
$ dart install \
  https://github.com/dart-lang/http.git \
  --git-ref 36f98e900347335af2338a0e087538009b7de2f9
```

### Komut başvurusu

Aşağıdaki komutlar, bir Dart komut satırı aracını kurmak,
kaldırmak ve kurulum durumunu denetlemek için kullanışlıdır.

#### dart install

Dart için bir paket kurar.

```console
$ dart install [arguments] <package> [version-constraint]
```

| Argümanlar             | Açıklama                                                                                                            |
| :--------------------- | :------------------------------------------------------------------------------------------------------------------ |
| **`--git-path`**       | Git paketinin depo içindeki yolu. Yalnızca `<package>` için bir git URL'si kullanıldığında geçerlidir.              |
| **`--git-ref`**        | Alınacak belirli git dalı veya commit. Yalnızca `<package>` için bir git URL'si kullanıldığında geçerlidir.         |
| **`--overwrite`**      | Aynı ada sahip diğer paketlerin çalıştırılabilir dosyalarının üzerine yazılmasına izin verir.                       |
| **`-u, --hosted-url`** | Paket için özel bir pub sunucusu URL'si. Yalnızca `<package>` için bir paket adı kullanıldığında geçerlidir.        |

Aşağıdaki örnekte markdown paketi,
argüman veya sürüm kısıtı olmadan kurulur:

```console
$ dart install markdown
```

#### dart uninstall

Dart için bir paketi kaldırır.

```console
$ dart uninstall <package>
```

Örneğin:

```console
$ dart uninstall markdown
```

#### dart installed

Hangi paketlerin kurulu olduğunu denetler.

```console
$ dart installed
```

### dart install komutu için seçenekler

Bu seçenekler `dart install` komutu için kullanılabilir.
Tüm pub komutları için geçerli seçenekler için
[Genel seçenekler](https://dart.dev/tools/pub/cmd#global-options) bölümüne bakın.

#### -h, --help

Belirli bir komut için yardım almak üzere `-h` veya `--help` seçeneğini kullanın.
Örneğin aşağıdaki komutlar, `dart install` için genel bir bakış ve
kullanılabilir argümanların listesini üretir:

```console
$ dart install --help
```

```console
$ dart install -h
```

#### --git-path

Paketin Git deposundaki yolunu belirtmek için
`--git-path` seçeneğini kullanın.

```console
$ dart install --git-path <path>
```

Örneğin:

```console
$ dart install --git-path https://github.com/dart-lang/async_await.git
```

#### --git-ref

Alınacak Git dalını veya commit'i belirtmek için
`--git-ref` seçeneğini kullanın.

```console
$ dart install --git-ref <ref>
```

Örneğin:

```console
$ dart install --git-ref tmpfixes
```

#### --overwrite

Daha önce kurulmuş, aynı ada sahip genel çalıştırılabilir dosyaların üzerine yazmak için
`--overwrite` seçeneğini kullanın. Bu bayrağı (flag) belirtmezseniz
önceden var olan çalıştırılabilir dosya değiştirilmez.

```console
$ dart install <package> --overwrite
```

Örneğin:

```console
$ dart install markdown --overwrite
```

#### --hosted-url

Paket için özel bir pub sunucusu URL'si belirtmek üzere
`--hosted-url` seçeneğini kullanın. Bu yalnızca `<package>` için
bir paket adı kullanıldığında geçerlidir.

```console
$ dart install --hosted-url <url>
```

Örneğin:

```console
$ dart install --hosted-url https://dart-packages.example.com/
```

#### [version-constraint]

Paketin belirli bir sürümünü belirtmek için
`version-constraint` seçeneğini kullanın.

```console
$ dart install <package> [version-constraint]
```

Örneğin, aşağıdaki komut
`markdown` paketinin 0.6.0 sürümünü getirir:

```console
$ dart install markdown 0.6.0
```

Bir aralık belirtirseniz pub, bu kısıta uyan en iyi sürümü seçer.
Örneğin:

```console
$ dart install foo <3.0.0
```

---

## 19. dart migrate

> **Kaynak:** <https://dart.dev/tools/dart-migrate>

Komut satırı aracı: Dart projelerini daha yeni SDK sürümlerine taşır.

> [!NOTE]
> `dart migrate` desteği Dart 3.14'te tanıtıldı.

Dart projenizi (uygulama veya paket)
daha yeni bir [dil sürümüne](https://dart.dev/language/versioning) yükseltmek için
`dart migrate` komutunu kullanın.
Komut, `pubspec.yaml` dosyanızdaki en düşük Dart SDK sürüm kısıtını (`environment.sdk`) günceller
ve bu sürüm değişikliğinin gerektirdiği otomatik kod düzeltmelerini uygular.
`dart migrate` komutu, en düşük SDK kısıtı
Dart 3.0 veya daha yenisini gerektiren projeleri destekler.

`dart migrate` komutu yalnızca projenizin SDK kısıtını
ve kaynak kodunu günceller.
Makinenizde kurulu Dart veya Flutter SDK'sını yükseltmez.
Kurulu SDK'nızı önce yükseltmek için
[Dart SDK'sını edinin](https://dart.dev/get-dart) sayfasına veya [`flutter upgrade`](https://docs.flutter.dev/release/upgrade) komutuna bakın.

### Bir projeyi taşıma

`dart migrate` komutunu projenizin kök dizininden çalıştırın.
Önce `--dry-run` seçeneğiyle önerilen değişiklikleri önizleyin,
ardından `--apply` seçeneğiyle bunları `pubspec.yaml` dosyanıza ve kaynak dosyalarınıza uygulayın:

```console
$ dart migrate --dry-run
$ dart migrate --apply
```

`dart migrate` komutu sürüm kontrol sisteminde işlenmemiş (uncommitted) değişiklikleri denetlemediği için,
`dart migrate --apply` komutunu çalıştırmadan önce açık tüm dosyaları kaydedin ve
işlenmemiş çalışmanızı commit edin veya stash'leyin.

#### Birden fazla projeyi taşıma

Varsayılan olarak `dart migrate` komutu, geçerli çalışma dizinindeki
projeyi taşır.
Birden fazla projeyi aynı anda taşımak için
dizin yollarını argüman olarak verin:

```console
$ dart migrate --apply my_app packages/my_pkg
```

`dart migrate` komutu [Pub çalışma alanlarını (workspaces)](https://dart.dev/tools/pub/workspaces) otomatik olarak genişletmez.
Bir çalışma alanındaki paketleri taşımak için
her paketin dizin yolunu komuta verin.

### `dart migrate` için seçenekler

`dart migrate` komutu için aşağıdaki seçenekler kullanılabilir.

#### `-h`, `--help`

`dart migrate` komutu için kullanım bilgisini yazdırır.

```console
$ dart migrate --help
```

#### `-n`, `--dry-run`

Hiçbir dosyayı değiştirmeden önerilen geçiş (migration) değişikliklerini önizler.

```console
$ dart migrate --dry-run
```

#### `--apply`

Önerilen değişiklikleri doğrudan `pubspec.yaml` dosyanıza
ve kaynak dosyalarınıza uygular.

```console
$ dart migrate --apply
```

#### `--target-sdk`

Taşınacak hedef Dart SDK sürümünü belirtir.
Bu seçenek olmadan `dart migrate` komutu, `pubspec.yaml` dosyasındaki alt SDK kısıtını
bir minör sürüm yükseltir
(örneğin `^3.12.0` değerinden `^3.13.0` değerine).
Hedef sürüm, makinenizde şu anda kurulu olan Dart SDK sürümünden daha yeni olamaz.

Birkaç minör sürüm ilerideki bir `--target-sdk` sürümü belirttiğinizde,
`dart migrate` komutu geçişi hedef sürüme ulaşana kadar
her seferinde bir minör sürüm olacak şekilde artımlı olarak çalıştırır:

```console
$ dart migrate --apply --target-sdk=3.13.0
```

#### `--step`

Hangi geçiş adımlarının çalıştırılacağını belirtir:
`prepare`, `bump`, `cleanup` veya `all`.
Her adımın ayrıntıları için
bu sayfadaki [Geçiş nasıl çalışır](#geçiş-nasıl-çalışır) bölümüne bakın.
Tek bir adım veya virgülle ayrılmış bir adım listesi verebilirsiniz.
Bu seçeneği atlarsanız
`dart migrate` komutu varsayılan olarak `prepare,bump` adımlarını çalıştırır.

Belirli adımları çalıştırmak, SDK kısıtını yükseltmeden önce veya sonra
düzeltmeleri gözden geçirmek istediğiniz büyük kod tabanlarında kullanışlıdır:

```console
# Run only preparatory fixes without bumping the constraint
$ dart migrate --apply --step=prepare

# After applying preparatory fixes, bump the constraint and apply cleanups
$ dart migrate --apply --step=bump,cleanup
```

> [!NOTE]
> Hedef SDK sürümü için tüm hazırlık düzeltmeleri,
> `bump` adımı çalıştırılmadan önce tamamlanmalıdır.
> Uygulanmamış gerekli `prepare` düzeltmeleri varken `--step=bump` çalıştırırsanız
> `dart migrate` komutu `pubspec.yaml` dosyanızı güncellemeden durur.

### Geçiş nasıl çalışır

`dart migrate` komutunu çalıştırdığınızda,
araç hedef sürüm için ilgili geçiş lint kurallarını ve hızlı düzeltmeleri,
[`analysis_options.yaml`](https://dart.dev/tools/analysis) dosyanız bu lint kurallarını etkinleştirmese bile
otomatik olarak çalıştırır.
Aşağıdaki aşamaları sırasıyla gerçekleştirir:

1. **Bağımlılık denetimi.**
   `pubspec.yaml` dosyasındaki projenizin bağımlılıklarının
   hedef Dart SDK sürümünü destekleyip desteklemediğini doğrular.
   Uyumsuz bağımlılıklar varsa
   araç durur ve önce hangi paketlerin güncellenmesi gerektiğini bildirir.
1. **`prepare` adımı (yükseltme öncesi düzeltmeler).**
   `pubspec.yaml` dosyasını değiştirmeden önce,
   hedef [dil sürümünde](https://dart.dev/language/versioning) bozulan veya davranışı değişen kod için
   otomatik düzeltmeleri uygular.
1. **`bump` adımı (SDK kısıtı güncellemesi).**
   `pubspec.yaml` dosyasındaki alt `environment.sdk` kısıtını yükseltir
   ve projenizi yeni dil sürümü altında yeniden analiz eder.
1. **`cleanup` adımı (isteğe bağlı yükseltme sonrası düzeltmeler).**
   Kodunuzun hedef sürümde tanıtılan yeni dil özelliklerini benimsemesine yardımcı olan
   isteğe bağlı düzeltmeleri uygular.
   Varsayılan olarak `dart migrate` komutu `cleanup` düzeltmelerini
   otomatik olarak uygulamaz.
   Bunun yerine, kullanılabilir temizlikleri özet çıktısında listeler;
   böylece bunları `--step=cleanup` veya `--step=all` seçeneğiyle
   uygulayıp uygulamamaya siz karar verirsiniz.

Herhangi bir adım başarısız olursa `dart migrate` komutu kaynak dosyalarınızı
ve `pubspec.yaml` dosyasını değiştirmeden bırakır.
Bunun yerine, uyumsuz bağımlılıkların veya hatalı dosyaların bir özetini çıktı olarak verir;
böylece bunları elle çözüp
`dart migrate` komutunu yeniden çalıştırabilirsiniz.

#### Örnek

Projenizin (`my_pkg`) `pubspec.yaml` dosyasında
en düşük SDK kısıtının `3.12.0` olduğunu varsayalım:

```yaml title="pubspec.yaml"
name: my_pkg
environment:
  sdk: ^3.12.0
```

Ayrıca `lib/greeter.dart` dosyanızın boş bir istisna (exception) sınıfı tanımladığını
ve bildirici (declaring) olmayan fonksiyon parametrelerinde `final` değiştiricisini kullandığını varsayalım
(bu, Dart 3.13'te [birincil yapıcılar (primary constructors)](https://dart.dev/language/primary-constructors)
`final` ve `var` sözcüklerini bildirici parametreler için ayırdığında
derleme zamanı hatası haline geldi):

```dart title="lib/greeter.dart"
class EmptyNameException implements Exception {}

void greet(final String greeting, final String name) {
  if (name.isEmpty) {
    throw EmptyNameException();
  }
  print('$greeting, $name!');
}
```

Önce `dart migrate --dry-run` komutunu çalıştırarak geçişi önizleyin:

```console
$ dart migrate --dry-run
```

`dart migrate` komutu, önerilen `prepare` ve `bump` değişikliklerinin bir özetini,
hedef sürüm için kullanılabilir isteğe bağlı `cleanup` düzeltmeleriyle birlikte çıktı olarak verir:

```text
my_pkg:
  3.12.0 -> 3.13.0:
    Preparatory changes:
      2 changes would be made in 1 file.

      my_pkg/lib/greeter.dart
        avoid_final_parameters • 2 changes

    SDK constraint:
      Would bump ^3.12.0 -> ^3.13.0

Optional cleanup fixes can modernize your code further:

  my_pkg: 1 change in 1 file
    empty_container_bodies • 1 change

To preview them, apply this migration, run 'dart pub get', and then run 'dart migrate --dry-run --step=cleanup' on the same packages.

To apply the proposed changes, run:
  dart migrate --apply
```

Önizlemeden memnun kaldığınızda `dart migrate --apply` komutunu çalıştırabilirsiniz
(özetteki isteğe bağlı `cleanup` düzeltmelerini de uygulamak istiyorsanız
`--step=all` veya `--step=prepare,bump,cleanup` seçeneğini ekleyin):

```console
$ dart migrate --apply --step=all
```

`dart migrate` komutu aşağıdaki değişiklikleri yapar:

1. `prepare` adımını çalıştırır;
   bu adım `lib/greeter.dart` dosyasındaki parametrelerden
   `final` değiştiricilerini kaldırır ([`avoid_final_parameters`](https://dart.dev/tools/linter-rules/avoid_final_parameters)).
1. `bump` adımını çalıştırır;
   bu adım `pubspec.yaml` dosyasını Dart 3.13 gerektirecek şekilde günceller:

   ```yaml title="pubspec.yaml"
   name: my_pkg
   environment:
     sdk: ^3.13.0
   ```

1. `cleanup` adımını çalıştırır;
   bu adım boş `{}` sınıf gövdesini `;` ile değiştirir
   ([`empty_container_bodies`](https://dart.dev/tools/linter-rules/empty_container_bodies)) ve
   `lib/greeter.dart` dosyası şu hale gelir:

   ```dart title="lib/greeter.dart"
   class EmptyNameException implements Exception;

   void greet(String greeting, String name) {
     if (name.isEmpty) {
       throw EmptyNameException();
     }
     print('$greeting, $name!');
   }
   ```

### `dart migrate` ve `dart fix` komutlarından hangisi ne zaman kullanılmalı

Her iki araç da koda otomatik düzeltmeler uygulasa da
farklı amaçlara hizmet ederler:

* **`dart migrate`** komutu, projenizin `pubspec.yaml` dosyasındaki en düşük
  Dart SDK kısıtını yükseltir ve
  kodunuzu daha yeni bir [dil sürümüne](https://dart.dev/language/versioning) taşır.
  [`analysis_options.yaml`](https://dart.dev/tools/analysis) dosyanızda hangi lint kuralları etkin olursa olsun,
  her SDK sürümü için gerekli ve önerilen kendi geçişlerini çalıştırır.
* **[`dart fix`](https://dart.dev/tools/dart-fix)** komutu, projenizin SDK sürüm kısıtını değiştirmeden
  mevcut kodunuzdaki analyzer tanılarını, lint uyarılarını
  ve eskimiş paket API kullanımlarını ([veri odaklı düzeltmeler](https://dart.dev/tools/pub/data-driven-fixes)) düzeltir.
  Lint kuralları için `dart fix`, yalnızca projenizin [`analysis_options.yaml`](https://dart.dev/tools/analysis) dosyasında
  etkinleştirilmiş lint kuralları için düzeltme uygular.

---

## 20. dart pub

> **Kaynak:** <https://dart.dev/tools/pub/cmd>

Dart için bir paket yönetim aracı olan pub'ın komut satırı arayüzü.

[Pub paket yöneticisi](https://dart.dev/tools/pub/packages), ya
[`flutter` aracı](https://docs.flutter.dev/reference/flutter-cli) ya da [`dart` aracı](https://dart.dev/tools/dart-tool) ile çalışan
bir komut satırı arayüzüne sahiptir.
Her iki araçla da `pub` komutunu ve ardından
`get` gibi bir alt komutu ekleyin:

```console
$ dart pub get    # Gets dependencies for a non-Flutter package
$ flutter pub get # Gets dependencies for a Flutter package
```

Bu site örnekleri için `dart pub <subcommand>` biçimini kullanır,
ancak geçerli dizininiz bir Flutter uygulaması
veya başka Flutter'a özgü kod içeriyorsa
bunun yerine `flutter pub <subcommand>` kullanın.
Daha fazla bilgi için
[Flutter web sitesindeki](https://flutter.dev)
[Paketleri kullanma](https://docs.flutter.dev/development/packages-and-plugins/using-packages) sayfasına bakın.

> [!NOTE]
> `dart pub` komutu Dart 2.10'da ilk kez kullanıma sunuldu.
> `dart pub` veya `flutter pub` yerine tek başına `pub` komutunun
> kullanıldığı örneklere hâlâ rastlayabilirsiniz;
> ancak tek başına `pub` komutu kaldırılmıştır.

Pub aracını kullanırken sorunlarla karşılaşırsanız
[Pub sorun giderme](https://dart.dev/tools/pub/troubleshoot) sayfasına bakın.

### Alt komutların listesi

Aşağıdaki pub alt komutlarının her biri için ayrıntılı belgeler mevcuttur:

* [`add`](https://dart.dev/tools/pub/cmd/pub-add)
* [`cache`](https://dart.dev/tools/pub/cmd/pub-cache)
* [`deps`](https://dart.dev/tools/pub/cmd/pub-deps)
* [`downgrade`](https://dart.dev/tools/pub/cmd/pub-downgrade)
* [`get`](https://dart.dev/tools/pub/cmd/pub-get)
* [`global`](https://dart.dev/tools/pub/cmd/pub-global)
* [`outdated`](https://dart.dev/tools/pub/cmd/pub-outdated)
* [`publish`](https://dart.dev/tools/pub/cmd/pub-lish)
* [`remove`](https://dart.dev/tools/pub/cmd/pub-remove)
* [`token`](https://dart.dev/tools/pub/cmd/pub-token)
* [`unpack`](https://dart.dev/tools/pub/cmd/pub-unpack)
* [`upgrade`](https://dart.dev/tools/pub/cmd/pub-upgrade)

### Alt komutlara genel bakış

Pub'ın alt komutları şu kategorilere ayrılır:

* [Paket bağımlılıklarını yönetme](#paket-bağımlılıklarını-yönetme)
* [Komut satırı uygulamalarını çalıştırma](#komut-satırı-uygulamalarını-çalıştırma)
* [Paketleri ve uygulamaları dağıtma](#paketleri-ve-uygulamaları-dağıtma)

#### Paket bağımlılıklarını yönetme

Pub, [kodunuzun bağımlı olduğu paketleri](https://dart.dev/tools/pub/dependencies)
yönetmek için bir dizi alt komut sağlar.

Bu grupta en sık kullanılan alt komutlar, bir paketin kullandığı bağımlılıkları
getiren veya yükselten `get` ve `upgrade` komutlarıdır.
Bir pubspec dosyasını her değiştirdiğinizde
bağımlılıkların güncel olduğundan emin olmak için
`dart pub get` veya `flutter pub get` komutunu çalıştırın. Bazı IDE'ler
bu adımı, bir proje oluşturulduğunda
veya pubspec her değiştirildiğinde otomatik olarak gerçekleştirir.

- [`cache`](https://dart.dev/tools/pub/cmd/pub-cache): Pub'ın yerel paket önbelleğini (cache) yönetir. Önbelleğinize paket eklemek
  veya önbelleğinizdeki tüm paketlerin temiz bir yeniden kurulumunu yapmak için
  bu alt komutu kullanın.

- [`deps`](https://dart.dev/tools/pub/cmd/pub-deps): Geçerli paketin kullandığı tüm bağımlılıkları listeler.

- [`downgrade`](https://dart.dev/tools/pub/cmd/pub-downgrade): Geçerli paketin kullandığı bağımlılıklar olarak listelenen
  tüm paketlerin en düşük sürümlerini getirir. Paketinizin bağımlılıklarının
  alt aralığını test etmek için kullanılır.

- [`get`](https://dart.dev/tools/pub/cmd/pub-get): Geçerli paketin bağımlılıkları olarak listelenen paketleri getirir.
  Bir `pubspec.lock` dosyası zaten varsa her bağımlılığın
  kilit dosyasında listelenen sürümünü (mümkünse) getirir.
  Gerektiğinde kilit dosyasını oluşturur veya günceller.

- [`outdated`](https://dart.dev/tools/pub/cmd/pub-outdated): Geçerli paketin bağımlı olduğu her pakete bakar,
  hangi paket bağımlılıklarının eskidiğini belirler
  ve bunları nasıl güncelleyeceğiniz konusunda tavsiye verir.
  Paket bağımlılıklarını güncellemek istediğinizde bu alt komutu kullanın.

- [`upgrade`](https://dart.dev/tools/pub/cmd/pub-upgrade): Geçerli paketin kullandığı bağımlılıklar olarak listelenen her paketin
  en son sürümünü getirir. Bir `pubspec.lock` dosyası varsa
  kilit dosyasında listelenen sürümleri yok sayar ve pubspec'teki kısıtlara uyan
  en yeni sürümleri getirir.
  Gerektiğinde kilit dosyasını oluşturur veya günceller.

#### Komut satırı uygulamalarını çalıştırma

[`global`](https://dart.dev/tools/pub/cmd/pub-global) alt komutu, bir paketi genel olarak
kullanılabilir hale getirmenizi sağlar;
böylece o paketin `bin` dizinindeki betikleri çalıştırabilirsiniz.
Genel olarak kullanılabilir betikleri çalıştırmak için
[sistem önbelleği `bin` dizinini PATH'inize eklemeniz](https://dart.dev/tools/pub/cmd/pub-global#running-a-script-from-your-path) gerekir.

#### Paketleri ve uygulamaları dağıtma

Pub ile paketleri ve komut satırı uygulamalarını yayımlayabilirsiniz.

##### Paketler

Dart paketlerinizi dünyayla paylaşmak için
paketi [pub.dev sitesine](https://pub.dev) yüklemek üzere
[`publish`](https://dart.dev/tools/pub/cmd/pub-lish) alt komutunu kullanabilirsiniz.
Diğer kullanıcıların paketinizi değiştirmesine ve yeni sürümlerini yüklemesine izin verme hakkında bilgi için
[Yükleyiciler (Uploaders)](https://dart.dev/tools/pub/publishing#uploaders) bölümüne bakın.

##### Komut satırı uygulamaları

Betik içeren (`bin/` dizini altındaki herhangi bir şey) her paket için
pubspec dosyasına `executables` etiketini eklemeyi düşünün.
Bir betik `executables` altında listelendiğinde kullanıcılar,
komut satırından doğrudan kullanılabilir hale getirmek için
[`dart pub global activate`](https://dart.dev/tools/pub/cmd/pub-global#activating-a-package) komutunu çalıştırabilir.

### Genel seçenekler

Birçok komut satırı seçeneği tüm pub alt komutlarıyla çalışır.
Bunlar şunlardır:

#### `--help` veya `-h`

Kullanım bilgisini yazdırır.

#### `--trace`

Bir hata oluştuğunda hata ayıklama bilgilerini yazdırır.

#### `--verbose` veya `-v`

`--verbosity=all` ile eşdeğerdir.

#### `--directory=<dir>` veya `-C <dir>`

Komutu belirtilen dizinde çalıştırır.

#### `--[no-]color`

Vurgu için çıktıya renk ekler (`--color`).
Varsayılan, bu komutu bir terminalde kullanıp kullanmadığınıza bağlıdır.
Bir terminalde varsayılan `--color`,
aksi halde varsayılan `--no-color` seçeneğidir.
Tüm ortamlarda rengi devre dışı bırakmak için `--no-color` kullanın.

---

## 21. dart run

> **Kaynak:** <https://dart.dev/tools/dart-run>

Komut satırı aracı: Bir Dart programını çalıştırır.

`dart run` komutu; bir dosyada, geçerli pakette
veya geçerli paketin bağımlılıklarından birinde bulunan bir Dart programını
komut satırından çalıştırmayı destekler.
Bu komut, daha önce `pub run` ve Dart VM aracında bulunan işlevselliği sağlar.

```plaintext
dart run [options] [<DART_FILE> | <PACKAGE_TARGET>] [args]
```

Yeni bir uygulama oluşturup çalıştırmaya bir örnek:

```console
$ dart create myapp
$ cd myapp
$ dart run
```

### Uzak bir paketten çalıştırılabilir dosya çalıştırma

> [!NOTE]
> Uzak paket çalıştırılabilir dosyalarını çalıştırma desteği Dart 3.12'de tanıtıldı.

Uzak bir paketin çalıştırılabilir dosyasını, onu bağımlılık olarak eklemeden
veya kurmadan çalıştırmak için paket adını ve ardından bir `@` sembolü belirtin.

Örneğin:

```console
$ dart run dhttpd@
```

Dart paketi pub.dev'den çözümler, gerekirse indirir
ve varsayılan çalıştırılabilir dosyasını derleyip çalıştırır.

Bu biçimi tek seferlik araçlar ve geçici yardımcı programlar için kullanın.

Tam sözdizimi şöyledir:

```plaintext
dart run <PACKAGE>[:<EXECUTABLE>]@[<DESCRIPTOR>] [args]
```

`:<EXECUTABLE>` kısmı çalıştırılacak çalıştırılabilir dosyayı belirtir.
`@[<DESCRIPTOR>]` kısmı paket sürümünü veya sürüm kısıtını belirtir.
Her iki kısım da isteğe bağlıdır.

> [!TIP]
> Bu ve diğer `dart` komutları hakkında daha fazla bilgi için [Dart komut satırı aracı](https://dart.dev/tools/dart-tool) sayfasına göz atın.

### Bir Dart dosyasını çalıştırma

Bir Dart dosyasını göreli yolunu vererek çalıştırabilirsiniz:

```console
$ dart run tool/debug.dart
```

### Bir paketteki programı çalıştırma

Bu bölümdeki yönergeler,
`dart run` komutunu bir Dart paketinin en üstündeki dizinden
(_geçerli paket_) çalıştırdığınızı varsayar.
Dart paketlerinin dizin yapısı hakkında bilgi için
[paket düzeni kuralları](https://dart.dev/tools/pub/create-packages) sayfasına bakın.

#### Bağımlı olunan bir paketteki program

Geçerli paketin bağımlı olduğu herhangi bir paketin
`bin` dizininde dağıtılan programları çalıştırabilirsiniz.
Böyle bir programı çalıştırmak için
bağımlı olunan paketin adını ve program adını belirtin.
Program adı paket adıyla aynıysa program adını atlayabilirsiniz.

Örneğin, `bar` paketine bağımlı bir paketin
en üst dizininde olduğunuzu varsayalım.
`bar` paketindeki ana programı (`bin/bar.dart`) çalıştırmak için
şu komutu kullanabilirsiniz:

```console
$ dart run bar
```

Program adı paket adıyla eşleşmiyorsa
`<package name>:<program name>` biçimini kullanın. Örneğin,
`bar` paketindeki `bin/baz.dart` programını çalıştırmak için
şu komutu kullanın:

```console
$ dart run bar:baz
```

Görünür programların bulunduğu tek yer `bin` dizinidir.
Bağımlı olunan paketteki diğer tüm dizinler özeldir.

#### Geçerli paketteki program

Geçerli dizin paket adıyla eşleştiğinde
(yani pubspec'teki `name` özelliğiyle eşleşen dizindeyseniz)
paket adını atlayabilirsiniz.
Program adı paket adıyla eşleşiyorsa
(yani ana programsa)
program adını da atlayabilirsiniz.

İşte `dart run` komutunun, geçerli paketin ana programını çalıştıran en kısa biçimi.
Örneğin `foo` paketinin en üst dizinindeyseniz
bu komut `bin/foo.dart` dosyasını çalıştırır:

```console
$ dart run
```

Program adı paket adıyla eşleşmiyorsa
iki nokta üst üste ve program adını ekleyin.
Örneğin bu komut, geçerli paketteki `bin/baz.dart` dosyasını çalıştırır:

```console
$ dart run :baz
```

Geçerli paketteki ancak `bin` dizininde bulunmayan bir programı çalıştırmak için
(daha önce gösterildiği gibi) göreli bir yol verin:

```console
$ dart run tool/debug.dart
```

### main() fonksiyonuna argüman verme

[`main()` fonksiyonuna argüman vermek](https://dart.dev/language/functions#the-main-function) için
argümanları komutun sonuna ekleyin:

```console
$ dart run tool/debug.dart arg1 arg2
```

Geçerli paketin ana programını çalıştırırken
paket adını ekleyin.
`foo` paketinin en üst dizinindeyken
`bin/foo.dart` dosyasını argümanlarla çalıştırmaya bir örnek:

```console
$ dart run foo arg1 arg2
```

### Hata ayıklama

Hata ayıklamayı (debugging) etkinleştirmek için
`dart run` komutunuza şu yaygın hata ayıklama seçeneklerinden birini veya birkaçını ekleyin:

- [`assert` ifadelerini](https://dart.dev/language/error-handling#assert) etkinleştirmek için
  `--enable-asserts` bayrağını (flag) ekleyin:

  ```console
  $ dart run --enable-asserts tool/debug.dart
  ```

- [Dart DevTools](https://dart.dev/tools/dart-devtools) aracılığıyla hata ayıklamayı ve performans analizini etkinleştirmek için
  `--observe` bayrağını ekleyin:

  ```console
  $ dart run --observe tool/debug.dart
  ```

  Dart DevTools ile hata ayıklama hakkında daha fazla bilgi için
  [DevTools'u komut satırı uygulamasıyla kullanma](https://dart.dev/tools/dart-devtools#command-line-apps) bölümüne bakın.

Diğer hata ayıklama seçenekleri hakkında daha fazla bilgi için `dart run --help` komutunu çalıştırın.

### Deneysel özellikleri etkinleştirme

Şu anda geliştirilmekte olan yeni özellikleri ve iyileştirmeleri etkinleştirmek için
[deneysel özellik bayraklarını](https://dart.dev/tools/experiment-flags) kullanın.

---

## 22. dart test

> **Kaynak:** <https://dart.dev/tools/dart-test>

Dart projelerini test etmek için komut satırı aracı.

`dart test` komutu, [`test` paketine](https://pub.dev/packages/test) dayanan ve geçerli Dart projesinin `test` dizini altında bulunan testleri çalıştırır.
Test yazma hakkında bilgi için [test belgelerine](https://dart.dev/tools/testing) bakın.
Flutter kodu üzerinde çalışıyorsanız, [Flutter uygulamalarını test etme](https://docs.flutter.dev/testing) sayfasında anlatıldığı gibi bunun yerine `flutter test` komutunu kullanın.

> [!TIP]
> Bu ve diğer `dart` komutları hakkında daha fazla bilgi için [Dart komut satırı aracı](https://dart.dev/tools/dart-tool) sayfasına göz atın.

Aşağıda, geçerli projenin `test` dizini altındaki tüm testleri çalıştırmak için `dart test` kullanımına bir örnek verilmiştir:

```console
$ cd my_app
$ dart test
```

Hangi testlerin çalışacağını denetlemek için `test` dizini altındaki dizinlerin veya dosyaların yollarını ekleyebilirsiniz:

```console
$ dart test test/library_tour/io_test.dart
00:00 +0: readAsString, readAsLines
00:00 +1: readAsBytes
...
```

Testlerin bir alt kümesini çalıştırmanın bir başka yolu da `--name` (`-n`), `--tags` (`-t`) veya `--exclude-tags` (`-x`) bayrağını (flag) kullanmak ve eşleştirilecek dizenin bir kısmını ya da tamamını eklemektir:

```console
$ dart test --name String
00:00 +0: test/library_tour/io_test.dart: readAsString, readAsLines
00:00 +1: test/library_tour/core_test.dart: print: print(nonString)
00:00 +2: test/library_tour/core_test.dart: print: print(String)
00:00 +3: test/library_tour/core_test.dart: numbers: toString()
...
```

Bu bayrakları aynı komut satırında birden fazla kez kullandığınızda, yalnızca _tüm_ koşullarla eşleşen testler çalışır:

```console
$ dart test --name String --name print
00:00 +0: test/library_tour/core_test.dart: print: print(nonString)
00:00 +1: test/library_tour/core_test.dart: print: print(String)
00:00 +2: All tests passed!
```

`dart test` komutunun, hangi testlerin çalışacağını, nasıl çalışacağını (örneğin eşzamanlılık ve zaman aşımı) ve çıktının nerede ve nasıl görüneceğini denetleyen çok daha fazla bayrağı vardır.
Komut satırı seçenekleri hakkında daha fazla bilgi için [`test` paketine](https://pub.dev/packages/test) bakın veya `--help` bayrağını kullanın:

```console
$ dart test --help
```

---

## 23. dartaotruntime

> **Kaynak:** <https://dart.dev/tools/dartaotruntime>

Dart kodunun AOT ile derlenmiş snapshot'larını çalıştırmak için komut satırı aracı.

Dart ile, *AOT snapshot'ları* adı verilen önceden derlenmiş Dart uygulamaları oluşturabilirsiniz.

### AOT snapshot uygulaması oluşturma

AOT snapshot'ları üretmek için [`dart compile` komutunun](https://dart.dev/tools/dart-compile) `aot-snapshot` alt komutunu kullanın.

### AOT snapshot uygulamasını çalıştırma

AOT programlarını çalıştırmak için `dartaotruntime` komutunu kullanın.
Bu araç Windows, macOS ve Linux'u destekler.

> [!NOTE]
> `dartaotruntime` komutunu kullanabilmek için Dart `bin` dizininizin yolunu `PATH` ortam değişkeninize ekleyin.

### Örnek inceleme

Aşağıda bir AOT snapshot'ı oluşturma ve çalıştırma örneği verilmiştir:

```console
$ dart compile aot-snapshot bin/myapp.dart
```

```console
Generated: /Users/me/simpleapp/bin/myapp.aot
```

```console
$ dartaotruntime bin/simpleapp.aot
```

### Diğer seçenekleri öğrenme

Komut satırı seçenekleri hakkında daha fazla bilgi edinmek için `--help` bayrağını kullanın:

```console
$ dartaotruntime --help
```

---

## 24. Deneysel Özellik Bayrakları

> **Kaynak:** <https://dart.dev/tools/experiment-flags>

Dart araçlarıyla deneysel özellik bayraklarını (experiment flags) kullanma.

Dart SDK'sı sıklıkla deneysel özellikler içerir; bunları Dart araçlarına bayrak geçirerek deneyebilirsiniz.

> [!WARNING]
> Deneysel özellikleri üretim kodunda kullanmayın.
> Deneysel özellikler kırıcı değişiklikler içerebilir veya önceden haber verilmeden kaldırılabilir.

### Deneysel özellik bayraklarını komut satırı araçlarıyla kullanma

Bir deneysel özelliği Dart SDK [komut satırı araçlarıyla](https://dart.dev/tools/sdk) kullanmak için ilgili bayrağı araca geçirin.

Örneğin `super-mixins` ve `no-slow-checks` deneysel özelliklerini etkinleştirmek için bu bayrakları `dart` komutuna ekleyin:

```console
$ dart run --enable-experiment=super-mixins,no-slow-checks bin/main.dart
```

Veya `flutter` komutuna ekleyin:

```console
$ flutter run --enable-experiment=super-mixins,no-slow-checks
```

### Deneysel özellik bayraklarını Dart analyzer ile kullanma (komut satırı ve IDE)

Analizi etkileyen deneysel özellikleri etkinleştirmek için [analiz seçenekleri dosyasındaki](https://dart.dev/tools/analysis#the-analysis-options-file) `enable-experiment` anahtarını kullanın.
Aşağıda `analysis_options.yaml` içinde `super-mixins` ve `no-slow-checks` deneysel özelliklerinin etkinleştirilmesine bir örnek verilmiştir:

```yaml
analyzer:
  enable-experiment:
    - super-mixins
    - no-slow-checks
```

### Deneysel özellik bayraklarını IDE'lerle kullanma

IDE'lerde uygulama çalıştırma veya hata ayıklamayla ilgili deneysel özellikleri etkinleştirmek için başlatma yapılandırmasını (launch configuration) düzenleyin.

#### Visual Studio Code

`launch.json` dosyasında `configurations` altına, istenen bayrakları içeren yeni bir `toolArgs` anahtarı ekleyin.
Örnek:

```json
 "configurations": [
        {
            "name": "Dart",
            "program": "bin/main.dart",
            "request": "launch",
            "type": "dart",
            "toolArgs": [
                "--enable-experiment=super-mixins,no-slow-checks",
            ],
        }
    ]
```

Daha fazla bilgi için [VS Code başlatma yapılandırmaları](https://code.visualstudio.com/docs/editor/debugging#_launch-configurations) belgelerine bakın.

#### Android Studio

`VMOptions` altına istenen bayrakları ekleyin.
Örnek:

```xml
<component name="ProjectRunConfigurationManager">
  <configuration default="false" name="Run main" type="DartCommandLineRunConfigurationType" factoryName="Dart Command Line Application">
    <option name="VMOptions" value="--enable-experiment=non-nullable" />
    <option name="filePath" value="$PROJECT_DIR$/bin/main.dart" />
    <method v="2" />
  </configuration>
</component>
```

Daha fazla bilgi için [Android Studio çalıştırma/hata ayıklama yapılandırmaları](https://developer.android.com/studio/run/rundebugconfig) yönergelerine bakın.

### Daha fazla bilgi

* Deneysel özelliklerin tam listesi için Dart SDK'sındaki [`experimental_features.yaml`](https://github.com/dart-lang/sdk/blob/main/tools/experimental_features.yaml) dosyasına bakın.
* Deneysel özellik bayraklarına ilişkin prosedürler ve beklentiler hakkında bilgi için [deneysel bayrakların arkasındaki değişiklikler süreci](https://github.com/dart-lang/sdk/blob/main/docs/process/experimental-flags.md) belgelerine bakın.

---

## 25. build_runner

> **Kaynak:** <https://dart.dev/tools/build_runner>

Dart kodunu derlemek, test etmek ve çalıştırmak için bir araç.

[build_runner](https://pub.dev/packages/build_runner) paketi, dosya üretimi için genel amaçlı komutlar sağlar; bunlar arasında üretilen dosyaları test etmek veya hem kaynak hem de üretilen dosyaları sunmak da vardır.
Bu sayfa `build_runner` aracının nasıl kullanılacağını açıklar.
build_runner'ı belirli bir paketle nasıl kullanacağınızı öğrenmek için o paketin belgelerine bakın.

> [!NOTE]
> Web geliştiricisiyseniz, web uygulamalarını derlemek ve sunmak için [`webdev` aracını](https://dart.dev/tools/webdev) kullanın.

build_runner komutları, _builder'larla_ çalışır; bunlar girdi dosyalarından çıktı dosyaları üretmek için [Dart build sistemini](https://github.com/dart-lang/build) kullanan paketlerdir.
Örneğin [json_serializable](https://pub.dev/packages/json_serializable) ve [built_value_generator](https://pub.dev/packages/built_value_generator) paketleri, Dart kodu üreten builder'lar tanımlar.

Dart build sistemi, yansımaya (reflection; performans sorunları vardır) ve makrolara (Dart'ın derleyicileri bunları desteklemez) iyi bir alternatif olsa da, Dart kodunu okuyup yazmaktan fazlasını yapabilir.
Örneğin [sass_builder](https://pub.dev/packages/sass_builder) paketi, `.scss` ve `.sass` dosyalarından `.css` dosyaları üreten bir builder uygular.

### build_runner'ı kurma

build_runner'ı kullanmak için uygulamanızın pubspec dosyasına **build_runner** için bir [geliştirme bağımlılığı (dev dependency)](https://dart.dev/tools/pub/dependencies#dev-dependencies) ekleyin:

```yaml
dev_dependencies:
  # ···
  build_runner: ^2.15.1
  build_test: ^3.5.16
```

**build_test**'e bağımlı olmak isteğe bağlıdır; kodunuzu test edecekseniz ekleyin.

`pubspec.yaml` değişikliklerinden sonra her zaman olduğu gibi `dart pub get` veya `dart pub upgrade` komutunu çalıştırın:

```console
$ dart pub get
```

### Yerleşik komutları kullanma

Aşağıda build_runner **build** komutunun kullanımına bir örnek verilmiştir:

```console
$ # From a directory that contains a pubspec.yaml file:
$ dart run build_runner build
```

build_runner paketi aşağıdaki komutları içerir:

- **build**: Tek seferlik bir derleme yapar.
- **serve**: Bir geliştirme sunucusu çalıştırır.
  Bu komutu doğrudan kullanmak yerine, kullanışlı varsayılan davranışa sahip olan [`webdev serve`](https://dart.dev/tools/webdev#serve) komutunu kullanabilirsiniz.
- **test**: [Testleri](https://dart.dev/tools/testing) çalıştırır.
- **watch**: Girdi dosyalarındaki düzenlemeleri izleyen bir derleme sunucusu başlatır.
  Değişikliklere artımlı yeniden derlemeler yaparak yanıt verir.

### Daha fazla bilgi

* [webdev](https://dart.dev/tools/webdev) kılavuzu (web'e özgü kod üzerinde çalışıyorsanız kullanın)
* [build_runner](https://pub.dev/packages/build_runner) kılavuzu
* [`build_runner` bağımlılığı olan paketler](https://pub.dev/packages?q=dependency%3Abuild_runner)
* [`build` bağımlılığı olan paketler](https://pub.dev/packages?q=dependency%3Abuild)

---

## 26. package:skills

> **Kaynak:** <https://dart.dev/tools/package-skills>

Dart projelerinde yapay zekâ ajanı becerilerini (AI agent skills) yönetmek için komut satırı aracı.

[`package:skills`](https://pub.dev/packages/skills) paketi, Dart ve Flutter projeleri için yapay zekâ ajanı becerilerini keşfetmeye, yüklemeye ve yönetmeye yarayan komut satırı araçları sağlar.

Ajan becerisi (agent skill), [Agent Skills belirtimini](https://agentskills.io) izleyen; yapılandırılmış bir yönerge, kod örneği ve en iyi uygulama kümesidir.
Çalışma alanınıza (workspace) yüklendiğinde Cursor, Gemini, Claude Code, Cline ve Copilot gibi yapay zekâ kodlama ajanları, bağımlılıklarınıza uygun, doğru ve deyimsel kod yazmak için bu becerileri kullanır.

### package:skills'i çalıştırma

`package:skills` aracını `dart run skills@ <command>` sözdizimiyle çalıştırırsınız:

```console
$ # From the root of your Dart or Flutter project:
$ dart run skills@ get
```

Kullanılabilir tüm komutları ve bayrakları görmek için `dart run skills@ --help` komutunu çalıştırın.

### Yerleşik komutlar

`package:skills` paketi aşağıdaki komutları içerir:

- **get**: `pubspec.yaml` içindeki bağımlılıkların sağladığı becerileri keşfeder ve yükler.
  [Çalışma alanlarında (workspace)](https://dart.dev/tools/pub/workspaces) ve monorepo'larda `dart run skills@ get`, tüm çalışma alanı paketlerindeki becerileri keşfeder ve yükler.
  Etkileşimli seçimi (hepsini aç/kapatmak için <kbd>Ctrl</kbd>+<kbd>A</kbd>), tüm becerileri sormadan yüklemeyi (`--all`) veya belirli paketleri ve becerileri hedeflemeyi (`-p <package>`, `-s <skill>`) destekler:

  ```console
  $ dart run skills@ get
  ```

- **add**: Harici bir Git deposunu beceri kaynağı olarak ekler ve becerilerini yükler:

  ```console
  $ dart run skills@ add <git_repository_url>
  ```

- **create**: Paket yazarları için yeni bir beceri dizini ve şablonu oluşturur:

  ```console
  $ dart run skills@ create -n <skill_name> -d "<skill_description>"
  ```

- **list**: Çalışma alanınızda şu anda yüklü olan tüm yönetilen becerileri görüntüler:

  ```console
  $ dart run skills@ list
  ```

- **prune**: `pubspec.yaml` içinde artık bağımlılık olarak listelenmeyen paketlerin becerilerini otomatik olarak kaldırır:

  ```console
  $ dart run skills@ prune
  ```

- **remove**: Yönetilen becerileri etkileşimli olarak kaldırır veya belirli paketleri ve becerileri hedefler (`-p <package>`, `-s <skill>`):

  ```console
  $ dart run skills@ remove
  ```

### Daha fazla bilgi

Paket becerileri iş akışları hakkında daha fazla bilgi edinmek için şunlara bakın:

* [Paket becerileri kullanıcı kılavuzu](https://dart.dev/ai/package-skills)
  (Geliştirme iş akışlarınızda becerileri yükleme ve kullanma)
* [Paketlerle birlikte beceri gönderme](https://dart.dev/tools/pub/package-skills)
  (Paketlerinizle birlikte becerileri yazma ve yayımlama)
* [pub.dev üzerinde `package:skills`](https://pub.dev/packages/skills)
* [Agent Skills belirtimi](https://agentskills.io)

---

## 27. webdev

> **Kaynak:** <https://dart.dev/tools/webdev>

Dart ile web geliştirme için komut satırı araçları.

Bu sayfa, uygulamanızı derlemek için `webdev` aracının ve uygulamanızı test etmek için `build_runner` aracının nasıl kullanılacağını açıklar.

### Kurulum

`webdev` kullanmaya başlamak için bu yönergeleri izleyin.

`webdev` aracını kullanmadan önce uygulamanıza [build_runner](https://dart.dev/tools/build_runner) ve [build_web_compilers](https://pub.dev/packages/build_web_compilers) paketleri için bağımlılıklar ekleyin. `build_runner` paketi, `webdev` aracına betik yazma yetenekleri kazandırır.

```console
$ dart pub add build_runner build_web_compilers --dev
```

#### webdev'i yükleme ve güncelleme

`webdev` aracını global olarak yüklemek için `dart install` komutunu kullanın.

```console
$ dart install webdev
```

`webdev` aracını güncellemek için aynı komutu kullanın.
Dart SDK'nızı güncellediğinizde veya `webdev` komutları açıklayamadığınız bir şekilde başarısız olduğunda `webdev` aracını güncelleyin.

#### build_* paketlerine bağımlı olma

`webdev` aracını kullanmak için, **build_runner** ve **build_web_compilers** paketlerine bağımlı olan bir paketin kök dizininde bulunmanız gerekir.
Uygulamayı test ediyorsanız, uygulama ayrıca **build_test** paketine de bağımlı olmalıdır.

Bu paketlere bağımlı olmak için uygulamanızın `pubspec.yaml` dosyasına aşağıdaki [dev_dependencies](https://dart.dev/tools/pub/dependencies#dev-dependencies) girdilerini ekleyin:

```yaml
  dev_dependencies:
    # ···
    build_runner: ^2.15.1
    build_test: ^3.5.16
    build_web_compilers: ^4.8.5
```

`pubspec.yaml` değişikliklerinden sonra her zaman olduğu gibi `dart pub get` veya `dart pub upgrade` komutunu çalıştırın:

```console
$ dart pub get
```

### Derleme ve test için Dart paketlerindeki komutları kullanma

Bu araç iki şekilde derleme yapabilir: biri hata ayıklamayı kolaylaştıran (`serve`), diğeri küçük ve hızlı kod üreten (`build`) yöntemdir.

Geliştirme derleyicisi artımlı güncellemeleri destekler ve [Asynchronous Module Definition (AMD) modülleri](https://github.com/amdjs/amdjs-api/blob/master/AMD.md#amd) üretir.
[`webdev serve`](https://dart.dev/tools/webdev#serve) ile Dart dosyalarınızı düzenleyebilir, Chrome'da sayfayı yenileyebilir ve düzenlemelerinizi kısa sürede görebilirsiniz. Bu hız, uygulamanızın gerektirdiği tüm paketlerin değil, yalnızca güncellenen modüllerin derlenmesinden gelir.

İlk derleme tüm uygulamayı derlediği için en uzun sürer.
[`serve`](https://dart.dev/tools/webdev#serve) komutu çalışırken sonraki derlemeler daha hızlı olmalıdır.

Üretim derleyicisi, tek ve küçültülmüş (minified) bir JavaScript dosyası üretir.

Bu bölüm aşağıdaki komutların nasıl kullanılacağını açıklar:

- [webdev serve](https://dart.dev/tools/webdev#serve): JavaScript uygulamasını sürekli derleyen bir geliştirme sunucusu çalıştırır.
- [webdev build](https://dart.dev/tools/webdev#build): Bir JavaScript uygulamasının dağıtıma hazır sürümünü derler.
- [build_runner test](https://dart.dev/tools/webdev#test): Testleri çalıştırır.

Derlemenizi derleme yapılandırma dosyalarını kullanarak özelleştirebilirsiniz.
Derleme yapılandırma dosyaları hakkında daha fazla bilgi için [build_web_compilers](https://pub.dev/packages/build_web_compilers) paketine bakın.

> [!NOTE]
> Sürüm notu: Dart 3.14'ten itibaren (`webdev` 4.1.0 ve [`build_web_compilers`](https://pub.dev/packages/build_web_compilers) 4.9.0 ile),
> kullanımdan kaldırılmış `dart:*` web kütüphanelerini ve bunları içe aktaran paketleri (`package:js` dahil) yasaklamak için
> `webdev serve` ve `webdev build` gibi `webdev` komutlarına `--no-deprecated-js-interop` bayrağını geçirin.
> Bunun yerine `build.yaml` dosyasını doğrudan yapılandırmak için,
> dört `build_web_compilers` builder'ının tümü için (`build_web_compilers:ddc`, `build_web_compilers:ddc_modules`,
> `build_web_compilers:dart2js_modules` ve `build_web_compilers:entrypoint`)
> `global_options` altında `deprecated-js-interop: false` ayarlayın.
> Ayrıntılar için [Kullanımdan kaldırılmış JS birlikte çalışabilirlik kütüphanelerini yasaklama](https://dart.dev/interop/js-interop/past-js-interop#disallow-deprecated-js-interop) bölümüne bakın.

#### webdev serve

Web uygulamanızın bir geliştirme sürümünü sunmak için aşağıdaki komutu çalıştırın.

```plaintext
$ webdev serve [--debug | --release] [ [<directory>[:<port>]] ... ]
```

Bu komut, uygulamanızı sunan ve kaynak kod değişikliklerini izleyen bir geliştirme sunucusu başlatır. Varsayılan olarak bu komut uygulamayı [localhost:8080](http://localhost:8080) adresinde sunar:

```console
$ webdev serve
```

İlk `webdev serve` derlemesi yavaştır. İlk derlemeden sonra varlıkları (assets) diskte önbelleğe alır. Bu, sonraki derlemelerin daha hızlı olmasını sağlar.

> [!NOTE]
> Geliştirme derleyicisi **yalnızca Chrome'u** destekler.
> Uygulamanızı başka bir tarayıcıda görüntülemek için üretim derleyicisini kullanın.
> Üretim derleyicisi Chrome, Edge, Firefox ve Safari'nin en son iki sürümünü destekler.

[Dart DevTools'u](https://dart.dev/tools/dart-devtools) etkinleştirmek için `--debug` bayrağını ekleyin:

```console
$ webdev serve --debug  # enables Dart DevTools
```

Geliştirme derleyicisi yerine üretim derleyicisini kullanmak için `--release` bayrağını ekleyin:

```console
$ webdev serve --release  # uses production compiler
```

Farklı dizin-port yapılandırmaları belirtebilirsiniz.

Örneğin aşağıdaki komut, test portunu varsayılan değerden (8081) 8083'e değiştirir:

```console
$ webdev serve web test:8083 # App: 8080; tests: 8083
```

#### webdev build

Uygulamanızı derlemek için aşağıdaki komutu kullanın:

```plaintext
$ webdev build [--no-release] --output [<dirname>:]<dirname>
```

Varsayılan olarak `build` komutu, uygulamanızın bir üretim sürümünü oluşturmak için üretim JavaScript derleyicisini kullanır. Geliştirme JavaScript derleyicisiyle derlemek için `--no-release` ekleyin. Dart'ın üst düzey proje klasörlerini nereye derleyeceğini ve çıktısını nereye yazacağını denetlemek için `--output` seçeneğini kullanın.

Aşağıdaki komut, projenin üst düzey `web` klasörünün `build` dizinine nasıl derleneceğini gösterir. Bu komut varsayılan olarak üretim JavaScript derleyicisini kullanır.

```console
$ webdev build --output web:build
```

#### build_runner test

Uygulamanızın bileşen testlerini çalıştırmak için `build_runner test` komutunu kullanın:

```console
$ dart run build_runner test [build_runner options] -- -p <platform> [test options]
```

> [!TIP]
> Komut test dosyasını yükleyemezse, uygulamanızın `pubspec` dosyasında `build_test` için bir `dev_dependency` bulunduğundan emin olun.

Örneğin tüm Chrome platformu testlerini şu şekilde çalıştırabilirsiniz:

```console
$ dart run build_runner test -- -p chrome
```

Kullanılabilir tüm build_runner seçeneklerini görmek için `--help` veya `-h` seçeneğini kullanın:

```console
$ dart run build_runner test -h
```

Dart, boş `--` argümanından sonraki argümanları doğrudan [test paketi](https://pub.dev/packages/test) çalıştırıcısına iletir. Test paketi çalıştırıcısının tüm komut satırı seçeneklerini görmek için şu komutu kullanın:

```console
$ dart test -h
```

### Daha fazla bilgi

`webdev` seçeneklerinin tam listesi için `webdev --help` komutunu çalıştırın veya [webdev paketine](https://pub.dev/packages/webdev) bakın.

Ayrıca şu sayfalara da bakın:

* [build_runner:](https://dart.dev/tools/build_runner)
  build_runner'ı ve yerleşik komutlarını tanıtır ve daha fazla bilgiye yönlendirir.
* [build_web_compilers:](https://pub.dev/packages/build_web_compilers)
  Derlemelerin yapılandırılması hakkında bilgi içerir;
  [derleyici seçeneklerini](https://dart.dev/tools/dart-compile#js) belirtmek için `dart2js_args` kullanımına dair bir örnek de vardır.

---

## 28. Statik Analizi Özelleştirme

> **Kaynak:** <https://dart.dev/tools/analysis>

Statik analizi özelleştirmek için bir analiz seçenekleri dosyası ve kod yorumlarını kullanın.

Statik analiz, tek bir satır kod çalıştırmadan önce sorunları bulmanızı sağlar. Hataları önlemek ve kodun stil yönergelerine uymasını sağlamak için kullanılan güçlü bir araçtır.

analyzer'ın yardımıyla basit yazım hatalarını bulabilirsiniz. Örneğin, bir `if` deyiminin içine yanlışlıkla bir noktalı virgül girmiş olabilir:

> ```dart
> void increment() {
>   if (count < 10) ;
>   count++;
> }
> ```
>
> Doğru yapılandırılmışsa analyzer noktalı virgülü işaret eder ve aşağıdaki uyarıyı üretir:
>
> ```plaintext
> info - example.dart:9:19 - Unnecessary empty statement. Try removing the empty statement or restructuring the code. - empty_statements
> ```

analyzer, daha ince sorunları bulmanıza da yardımcı olabilir. Örneğin, bir sink'i kapatmayı unutmuş olabilirsiniz:

> ```dart
> var controller = StreamController<String>();
> ```
>
> ```plaintext
> info - Unclosed instance of 'Sink'. Try invoking 'close' in the function in which the 'Sink' was created. - close_sinks
> ```

Dart ekosisteminde Dart Analysis Server ve diğer araçlar, statik analiz yapmak için [analyzer paketini](https://pub.dev/packages/analyzer) kullanır.

Statik analizi, [Dart dil belirtiminde](https://dart.dev/resources/language/spec) belirtilen hatalar ve uyarılar da dahil olmak üzere çeşitli olası sorunları arayacak şekilde özelleştirebilirsiniz.
Ayrıca kodunuzun [Dart Stil Kılavuzu](https://dart.dev/effective-dart/style) ile [Effective Dart](https://dart.dev/effective-dart) içindeki diğer önerilen yönergelere uyduğundan emin olmak için linter kurallarını yapılandırabilirsiniz.
[`dart analyze`](https://dart.dev/tools/dart-analyze), [`flutter analyze`](https://docs.flutter.dev/testing/debugging#the-dart-analyzer) ve [IDE'ler ile düzenleyiciler](https://dart.dev/tools#editors) gibi araçlar, kodunuzu değerlendirmek için analyzer paketini kullanır.

Bu belge, analyzer'ın davranışını bir analiz seçenekleri dosyası veya Dart kaynak kodundaki yorumlar aracılığıyla nasıl özelleştireceğinizi açıklar. Aracınıza statik analiz eklemek istiyorsanız [analyzer paketi](https://pub.dev/packages/analyzer) belgelerine ve [Analysis Server API Belirtimi'ne](https://htmlpreview.github.io/?https://github.com/dart-lang/sdk/blob/main/pkg/analysis_server/doc/api.html) bakın.

> [!NOTE]
> Çeşitli analyzer tanılarını (diagnostic) açıklamaları ve yaygın düzeltmeleriyle birlikte görmek için [Tanı mesajları](https://dart.dev/tools/diagnostics) sayfasına bakın.

### Analiz seçenekleri dosyası

Analiz seçenekleri dosyasını, `analysis_options.yaml`, paketin kök dizinine, pubspec dosyasıyla aynı dizine yerleştirin.

Aşağıda örnek bir analiz seçenekleri dosyası verilmiştir:

```yaml
include:
  - package:lints/recommended.yaml

analyzer:
  exclude: [build/**]
  language:
    strict-casts: true
    strict-raw-types: true

linter:
  rules:
    - cancel_subscriptions
```

Örnek, en yaygın üst düzey girdileri gösterir:

- Diğer dosyalardan veya paketlerden [paylaşılan analiz seçeneklerini](https://dart.dev/tools/analysis#including-shared-options) (örneğin `package:lints/recommended.yaml` veya `package:flutter_lints/flutter.yaml`) içe aktarmak için `include:` kullanın.
  Tek bir URI veya birden fazla dosya eklemek için bir URI listesi belirtin.
  analyzer, dahil edilen seçenekleri sırayla birleştirir; yerel seçenekler önceliklidir.
- Statik analiz denetimlerini özelleştirmek için `analyzer:` kullanın; örneğin
  [daha sıkı tip denetimlerini etkinleştirme](https://dart.dev/tools/analysis#enabling-additional-type-checks),
  [dosyaları analizin dışında bırakma](https://dart.dev/tools/analysis#excluding-files),
  [belirli kuralları yok sayma](https://dart.dev/tools/analysis#ignoring-rules),
  [kural önem derecesini değiştirme](https://dart.dev/tools/analysis#changing-the-severity-of-rules) veya
  [deneysel özellikleri etkinleştirme](https://dart.dev/tools/experiment-flags#using-experiment-flags-with-the-dart-analyzer-command-line-and-ide).
- Kodlama standartlarını uygulamak, olası hataları yakalamak ve en iyi uygulamaları sürdürmek için [linter kurallarını](https://dart.dev/tools/analysis#enabling-linter-rules) yapılandırmak üzere `linter:` kullanın.

> [!WARNING]
> **YAML boşluklara duyarlıdır.**
> Bir YAML dosyasında sekme kullanmayın ve her girinti düzeyini göstermek için 2 boşluk kullanın.

analyzer, paket kökünde bir analiz seçenekleri dosyası bulamazsa, bir tane bulmak için dizin ağacında yukarı doğru ilerler.
Hiçbir dosya yoksa analyzer varsayılan olarak standart denetimleri uygular.

Büyük bir proje için aşağıdaki dizin yapısını düşünün:

![proje kökü analysis_options.yaml dosyasını (#1) ve 3 paketi içerir; bunlardan biri (my_package) bir analysis_options.yaml dosyası (#2) içerir.](https://dart.dev/assets/img/guides/analysis-options-directory-structure.png)

analyzer, `my_other_package` ve `my_other_other_package` içindeki kodu analiz etmek için 1 numaralı dosyayı, `my_package` içindeki kodu analiz etmek için ise 2 numaralı dosyayı kullanır.

### Daha sıkı tip denetimlerini etkinleştirme

[Dart tip sisteminin](https://dart.dev/language/type-system) gerektirdiğinden daha sıkı statik denetimler istiyorsanız, `strict-casts`, `strict-inference` ve `strict-raw-types` dil modlarını etkinleştirmeyi düşünün:

```yaml
analyzer:
  language:
    strict-casts: true
    strict-inference: true
    strict-raw-types: true
```

Modları birlikte veya ayrı ayrı kullanabilirsiniz; hepsinin varsayılan değeri `false`'tur.

- **`strict-casts: <bool>`**: `true` değeri, tip çıkarım motorunun `dynamic` tipinden daha belirli bir tipe asla örtük (implicit) dönüşüm yapmamasını sağlar.
  Aşağıdaki geçerli Dart kodu, `jsonDecode` tarafından döndürülen `dynamic` değerden `List<String>` tipine, çalışma zamanında başarısız olabilecek örtük bir aşağı dönüşüm (downcast) içerir.
  Bu mod olası hatayı bildirir ve sizden açık bir dönüşüm eklemenizi veya kodunuzu başka şekilde ayarlamanızı ister.

  ```dart
  void foo(List<String> lines) {
    ...
  }

  void bar(String jsonText) {
    foo(jsonDecode(jsonText)); // Implicit cast
  }
  ```

  ```plaintext
  error - The argument type 'dynamic' can't be assigned to the parameter type 'List<String>'. - argument_type_not_assignable
  ```

  > [!NOTE]
  > `strict-casts` modu Dart 2.16'da kullanıma sunuldu.
  > Önceki SDK sürümlerinde benzer denetimleri etkinleştirmek için artık kullanımdan kaldırılmış `implicit-casts` seçeneğini kullanmayı düşünebilirsiniz:
  >
  > ```yaml
  > analyzer:
  >   strong-mode:
  >     implicit-casts: false
  > ```

- **`strict-inference: <bool>`**: `true` değeri, tip çıkarım motorunun statik bir tip belirleyemediğinde `dynamic` tipini asla seçmemesini sağlar.
  Aşağıdaki geçerli Dart kodu, tip argümanı çıkarılamayan bir `Map` oluşturur ve bu mod tarafından bir çıkarım hatası ipucuyla (inference failure hint) sonuçlanır:

  ```dart
  final lines = {}; // Inference failure
  lines['Dart'] = 10000;
  lines['C++'] = 'one thousand';
  lines['Go'] = 2000;
  print('Lines: ${lines.values.reduce((a, b) => a + b)}'); // Runtime error
  ```

  ```plaintext
  warning - The type argument(s) of 'Map' can't be inferred - inference_failure_on_collection_literal
  ```

  > [!TIP]
  > `strict-inference` modu, çıkarım hatasına yol açan birçok durumu belirleyebilir.
  >
  > Çıkarım hatası koşullarının kapsamlı listesi için [Katı çıkarım hatası koşulları (Conditions for strict inference failure)](https://github.com/dart-lang/language/blob/main/resources/type-system/strict-inference.md#conditions-for-strict-inference-failure) belgesine bakın.

- **`strict-raw-types: <bool>`**: `true` değeri, tip argümanlarının atlanması nedeniyle statik bir tip belirlenemediğinde tip çıkarım motorunun `dynamic` tipini asla seçmemesini sağlar.
  Aşağıdaki geçerli Dart kodunda ham tipte (raw type) bir `List` değişkeni vardır ve bu mod tarafından bir ham tip ipucuyla sonuçlanır:

  ```dart
  List numbers = [1, 2, 3]; // List with raw type
  for (final n in numbers) {
    print(n.length); // Runtime error
  }
  ```

  ```plaintext
  warning - The generic type 'List<dynamic>' should have explicit type arguments but doesn't - strict_raw_type
  ```

### Linter kurallarını etkinleştirme ve devre dışı bırakma

analyzer paketi ayrıca bir kod linter'ı da sağlar. Çok çeşitli [linter kuralları](https://dart.dev/tools/linter-rules) mevcuttur. Linter'lar tarafsız olma eğilimindedir; kuralların birbiriyle uyumlu olması gerekmez.
Örneğin bazı kurallar normal Dart paketleri için daha uygundur, diğerleri ise Flutter uygulamaları için tasarlanmıştır.
Statik analizin aksine linter kurallarının yanlış pozitif sonuçlar verebileceğini unutmayın.

#### Dart ekibinin önerdiği linter kurallarını etkinleştirme

Dart ekibi, [lints paketinde](https://pub.dev/packages/lints) iki önerilen linter kuralı kümesi sağlar:

- **Core rules (çekirdek kurallar)**: Dart kodunu çalıştırırken veya kullanırken sorunlara yol açma olasılığı yüksek kritik sorunların belirlenmesine yardımcı olur.
  Tüm kodlar bu linter kurallarını geçmelidir.
  [pub.dev](https://pub.dev)'e yüklenen paketlerin, kısmen bu kuralları geçmeye dayanan bir [paket puanı](https://pub.dev/help/scoring) vardır.
- **Recommended rules (önerilen kurallar)**: Dart kodunu çalıştırırken veya kullanırken sorunlara yol açabilecek ek sorunların belirlenmesine yardımcı olur ve tek, deyimsel bir stil ile biçimin uygulanmasını sağlar.
  Tüm Dart kodunun, çekirdek kuralların üst kümesi olan bu kuralları kullanmasını öneririz.

> [!TIP]
> Flutter kodu üzerinde çalışıyorsanız, `lints` paketini kullanmak yerine önerilen kuralların üst kümesini sağlayan [`flutter_lints`](https://pub.dev/packages/flutter_lints) paketini kullanın.

Kural kümelerinden birini etkinleştirmek için [lints paketini](https://pub.dev/packages/lints) geliştirme bağımlılığı olarak ekleyin:

```console
$ dart pub add --dev lints
```

Ardından `analysis_options.yaml` dosyanızı tercih ettiğiniz kural kümesini içerecek şekilde düzenleyin:

```yaml
include: package:lints/<RULE_SET>.yaml
```

Örneğin önerilen kural kümesini şu şekilde ekleyebilirsiniz:

```yaml
include: package:lints/recommended.yaml
```

> [!IMPORTANT]
> **`lints` paketinin yeni bir sürümü** yayımlandığında, daha önce analizi geçen kod **analizde başarısız olmaya başlayabilir.**
> Kodunuzu yeni kurallarla çalışacak şekilde güncellemenizi öneririz.
> Diğer seçenekler, tek tek linter kurallarını açıkça etkinleştirmek veya [tek tek kuralları devre dışı bırakmaktır](https://dart.dev/tools/analysis#disabling-individual-rules).

> [!NOTE]
> Seçenek dosyalarını dahil etme hakkında daha fazla bilgi için [Paylaşılan seçenekleri dahil etme](https://dart.dev/tools/analysis#including-shared-options) bölümüne göz atın.

#### Tek tek kuralları etkinleştirme

Tek bir linter kuralını etkinleştirmek için analiz seçenekleri dosyasına üst düzey anahtar olarak `linter:`, ikinci düzey anahtar olarak da `rules:` ekleyin.
Sonraki satırlarda, uygulamak istediğiniz kuralları başlarına tire koyarak belirtin (YAML liste sözdizimi).
Örneğin:

```yaml
linter:
  rules:
    - always_declare_return_types
    - annotate_redeclares
    - cancel_subscriptions
    - close_sinks
    - combinators_ordering
    - comment_references
    - invalid_case_patterns
    - only_throw_errors
    - prefer_single_quotes
```

#### Tek tek kuralları devre dışı bırakma

`lints` içindeki gibi bir analiz seçenekleri dosyasını dahil ederseniz, dahil edilen kurallardan bazılarını devre dışı bırakmak isteyebilirsiniz.
Tek tek kuralları devre dışı bırakmak, onları etkinleştirmeye benzer, ancak `rules:` girdisinin değeri olarak liste yerine bir eşleme (map) kullanılmasını gerektirir; bu nedenle her satır bir kuralın adını ve ardından `: false` veya `: true` içermelidir.

Aşağıda, `avoid_shadowing_type_parameters` dışında `lints` içindeki tüm önerilen kuralları kullanan bir analiz seçenekleri dosyası örneği verilmiştir.
Aynı zamanda `await_only_futures` lint'ini de etkinleştirir:

```yaml
include: package:lints/recommended.yaml

linter:
  rules:
    avoid_shadowing_type_parameters: false
    await_only_futures: true
```

> [!NOTE]
> YAML kısıtlamaları nedeniyle, **aynı `rules` girdisinde liste ve anahtar-değer sözdizimini karıştıramazsınız.**
> Dahil edilen bir dosyadaki kurallar için diğer sözdizimini kullanabilirsiniz.

### Paylaşılan seçenekleri dahil etme

Bir analiz seçenekleri dosyası, başka bir seçenekler dosyasında veya hatta bir dizi başka seçenekler dosyasında belirtilen seçenekleri içerebilir.
Bu tür dosyaları üst düzey `include:` alanını kullanarak belirtebilirsiniz:

```yaml
include: package:flutter_lints/recommended.yaml
```

Dahil edilen bir seçenekler dosyası, `package:` URI'si veya göreli bir yol ile belirtilebilir.
Birden fazla analiz seçenekleri dosyası eklemek için bir liste kullanın:

```yaml
include:
  - package:flutter_lints/recommended.yaml
  - ../team_options.yaml
```

Birden fazla dosya eklerken analyzer, seçenekleri liste sırasına göre birleştirir:

1. İlk dahil edilen dosya, özyinelemeli olarak dahil ettiği dosyalar da dahil olmak üzere değerlendirilir.
1. Sonraki her dahil edilen dosya sırayla uygulanır; yeni seçenekler ekler veya çakışanları geçersiz kılar.
1. Son olarak, doğrudan geçerli `analysis_options.yaml` dosyasında tanımlanan seçenekler, dahil edilen tüm seçenekleri geçersiz kılar.

Seçenekleri birleştirirken analyzer, bölümlerin tamamını değiştirmek yerine uyumlu ayarları birleştirir.
Örneğin, daha sonraki bir dosyada tek bir linter kuralını etkinleştirmek, dahil edilen kural kümesinin geri kalanını atmadan önceki dosyalardaki kurallara ekleme yapar veya onları geçersiz kılar.

Örneğin, aşağıdaki seçenekler dosyası verildiğinde (**three.yaml**):

```yaml
include: two.yaml
# ...
```

Ve bunları dahil eden son bir seçenekler dosyası (**analysis_options.yaml**):

```yaml
include:
  - one.yaml
  - three.yaml
# ...
```

analyzer önce `one.yaml`, sonra `two.yaml`, sonra `three.yaml` ve son olarak `analysis_options.yaml` dosyasındaki seçenekleri uygular.

### analyzer eklentilerini etkinleştirme (deneysel)

> [!NOTE]
> Bu bölüm, gelecekteki bir sürümde kullanımdan kaldırılacak olan eski eklenti (plugin) sistemi içindir. Yeni geliştirmeler için yeni [analyzer eklentisi](https://dart.dev/tools/analyzer-plugins) sistemini kullanın.

analyzer, eski eklentiler (legacy plugins) için deneysel destek sunar.
Bu eklentiler, yeni tanılar, hızlı düzeltmeler (quick fix) ve özel kod tamamlama gibi işlevler eklemek için analyzer ile bütünleşir.
Her `analysis_options.yaml` dosyası için yalnızca bir eklentiyi etkinleştirebilirsiniz.
Eski bir analyzer eklentisini etkinleştirmek, analyzer'ın kullandığı bellek miktarını artırır.

Durumunuz aşağıdaki koşullardan birini karşılıyorsa eski analyzer eklentilerini kullanmayın:

* 16 GB'tan az belleğe sahip bir geliştirme makinesi kullanıyorsunuz.
* 10'dan fazla `pubspec.yaml` ve `analysis_options.yaml` dosyası bulunan bir monorepo kullanıyorsunuz.

Birkaç eski analyzer eklentisini [pub.dev'de](https://pub.dev/packages?q=dependency%3Aanalyzer_plugin) bulabilirsiniz.

Eski bir eklentiyi etkinleştirmek için:

 1. Eklentiyi içeren paketi geliştirme bağımlılığı olarak ekleyin.

    ```console
    $ dart pub add --dev <your_favorite_analyzer_plugin_package>
    ```

 2. Eklentiyi etkinleştirmek için `analysis_options.yaml` dosyanızı düzenleyin.

    ```yaml
    analyzer:
      plugins:
        - your_favorite_analyzer_plugin_package
    ```

    Yeni tanılar gibi belirli eklenti işlevlerini etkinleştirmek için ek kurulum gerekebilir.

### Kodu analizin dışında bırakma

Bazen bazı kodların analizde başarısız olması sorun değildir.
Örneğin, sahibi olmadığınız bir paketin ürettiği koda güvenebilirsiniz; üretilen kod çalışır ancak statik analiz sırasında uyarılar üretir.
Ya da bir linter kuralı, bastırmak istediğiniz bir yanlış pozitif sonuca yol açabilir.

Kodu analizin dışında bırakmanın birkaç yolu vardır:

* Tüm dosyaları analizin dışında bırakmak.
* Hata olmayan belirli kuralların tek tek dosyalara uygulanmasını durdurmak.
* Hata olmayan belirli kuralların tek tek kod satırlarına uygulanmasını durdurmak.

Ayrıca tüm dosyalar için [belirli kuralları devre dışı bırakabilir](https://dart.dev/tools/analysis#disabling-individual-rules) veya [kuralların önem derecesini değiştirebilirsiniz](https://dart.dev/tools/analysis#changing-the-severity-of-rules).

#### Dosyaları analizin dışında bırakma

Dosyaları statik analizin dışında bırakmak için `exclude:` analyzer seçeneğini kullanın.
Tek tek dosyaları listeleyebilir veya [glob](https://pub.dev/packages/glob) desen sözdizimini kullanabilirsiniz.
Glob desenlerinin tüm kullanımları, `analysis_options.yaml` dosyasını içeren dizine göre göreli olmalıdır.

```yaml
analyzer:
  exclude:
    - lib/client.dart
    - lib/server/*.g.dart
    - test/_data/**
```

#### Bir dosya için tanıları bastırma

Belirli bir dosya için hata olmayan belirli bir tanıyı yok saymak üzere dosyaya bir `ignore_for_file` yorumu ekleyin:

```dart
// ignore_for_file: unused_local_variable
```

Bu, yorumdan önce veya sonra olsun tüm dosya için geçerlidir ve özellikle üretilmiş kod için kullanışlıdır.

Birden fazla tanıyı bastırmak için virgülle ayrılmış bir liste kullanın:

```dart
// ignore_for_file: unused_local_variable, duplicate_ignore, dead_code
```

Tüm linter kurallarını bastırmak için bir `type=lint` belirticisi ekleyin:

```dart
// ignore_for_file: type=lint
```

> [!NOTE]
> `type=lint` belirticisi desteği Dart 2.15'te eklendi.

#### Bir kod satırı için tanıları bastırma

Belirli bir Dart kodu satırında hata olmayan belirli bir tanıyı bastırmak için kod satırının üstüne bir `ignore` yorumu koyun.
Aşağıda, bir dil testinde yapabileceğiniz gibi çalışma zamanı hatasına neden olan kodu yok saymaya bir örnek verilmiştir:

```dart
// ignore: invalid_assignment
int x = '';
```

Birden fazla tanıyı bastırmak için virgülle ayrılmış bir liste verin:

```dart
// ignore: invalid_assignment, const_initialized_with_non_constant_value
const x = y;
```

Alternatif olarak, ignore yorumunu uygulandığı satırın sonuna ekleyin:

```dart
int x = ''; // ignore: invalid_assignment
```

#### Bir pubspec dosyasında tanıları bastırma

Bir `pubspec.yaml` dosyasında analyzer'dan gelen hata olmayan bir tanıyı bastırmanız gerekiyorsa, etkilenen satırın üstüne bir `ignore` yorumu ekleyin.

Aşağıdaki örnek, `flutter` bağımlılığını ilk sıraya koymak istediği için [`sort_pub_dependencies`](https://dart.dev/tools/linter-rules/sort_pub_dependencies) lint'ini yok sayar:

```yaml
dependencies:
  flutter:
    sdk: flutter

  # ignore: sort_pub_dependencies
  collection: ^1.19.0
```

> [!NOTE]
> `pubspec.yaml` dosyalarında ignore yorumları desteği Dart 3.3'te eklendi.
> Dart 3.2 veya daha eski bir sürüm kullanıyorsanız, yok sayılan tanı yine de tetiklenir.

### Analiz kurallarını özelleştirme

Her [analyzer tanısının](https://dart.dev/tools/diagnostics) ve [linter kuralının](https://dart.dev/tools/linter-rules) varsayılan bir önem derecesi (severity) vardır.
Tek tek kuralların önem derecesini değiştirmek veya bazı kuralları her zaman yok saymak için analiz seçenekleri dosyasını kullanabilirsiniz.

analyzer üç önem derecesini destekler:

- **`info`**: Analizin başarısız olmasına neden olmayan bilgilendirme mesajı.
  Örnek: [`dead_code`](https://dart.dev/tools/diagnostics/dead_code)
- **`warning`**: analyzer uyarıları hata olarak ele alacak şekilde yapılandırılmadıkça analizin başarısız olmasına neden olmayan uyarı.
  Örnek: [`invalid_null_aware_operator`](https://dart.dev/tools/diagnostics/invalid_null_aware_operator)
- **`error`**: Analizin başarısız olmasına neden olan hata.
  Örnek: [`invalid_assignment`](https://dart.dev/tools/diagnostics/invalid_assignment)

#### Kuralları yok sayma

[Analyzer tanılarını](https://dart.dev/tools/diagnostics) ve [linter kurallarını](https://dart.dev/tools/linter-rules) `errors:` alanını kullanarak yok sayabilirsiniz.
Kuralı listeleyin ve ardından <code>:&nbsp;ignore</code> yazın. Örneğin aşağıdaki analiz seçenekleri dosyası, analiz araçlarına TODO kuralını yok saymalarını söyler:

```yaml
analyzer:
  errors:
    todo: ignore
```

#### Kuralların önem derecesini değiştirme

Belirli bir kuralın önem derecesini genel olarak değiştirebilirsiniz.
Bu teknik, normal analiz sorunları için olduğu gibi lint'ler için de çalışır.
Örneğin aşağıdaki analiz seçenekleri dosyası, analiz araçlarına geçersiz atamaları uyarı, eksik return'leri hata olarak ele almalarını ve ölü kod hakkında (uyarı veya hata değil) bilgi vermelerini söyler:

```yaml
analyzer:
  errors:
    invalid_assignment: warning
    missing_return: error
    dead_code: info
```

### dart format'ı yapılandırma

Analiz seçenekleri dosyasına bir `formatter` bölümü ekleyerek [`dart format`](https://dart.dev/tools/dart-format) komutunun davranışını yapılandırabilirsiniz.

#### Yapılandırılabilir seçenekler

##### page_width

Tercih ettiğiniz `page_width` (satır uzunluğu) değerini belirtebilirsiniz.
Varsayılan değer 80 karakterdir.

Daha fazla bilgi için [Biçimlendirici sayfa genişliğini yapılandırma](https://dart.dev/tools/dart-format#page-width) bölümünü okuyun.

##### trailing_commas

Biçimlendiricinin (formatter) argüman ve parametre listelerindeki sondaki virgülleri nasıl ele alacağını `trailing_commas` seçeneğiyle yapılandırabilirsiniz.
İki değerden birini kabul eder:

- **`automate`** (varsayılan): Biçimlendirici, çevreleyen yapıyı bölme kararına göre sondaki virgülleri ekler ve kaldırır.
- **`preserve`**: Sondaki bir virgül, çevreleyen yapının bölünmesini zorlar.
  Biçimlendirici bir yapıyı böldüğünde sondaki virgül ekler ancak mevcut olanı kaldırmaz.

```yaml
formatter:
  page_width: 120
  trailing_commas: preserve
```

### Kaynaklar

Dart'ta statik analiz hakkında daha fazla bilgi edinmek için aşağıdaki kaynakları kullanın:

* [Dart'ın tip sistemi](https://dart.dev/language/type-system)
* [Dart linter kuralları](https://dart.dev/tools/linter-rules)
* [analyzer paketi](https://pub.dev/packages/analyzer)
* [analyzer performansında sorun giderme](https://dart.dev/tools/analyzer-performance)

---

## 29. Tip Yükseltme Hatalarını Düzeltme

> **Kaynak:** <https://dart.dev/tools/non-promotion-reasons>

Bir alanın tipi hakkında Dart'ın belirleyebildiğinden daha fazlasını bildiğiniz durumlar için çözümler.

[Tip yükseltme (type promotion)](https://dart.dev/null-safety/understanding-null-safety#type-promotion-on-null-checks), akış analizinin (flow analysis) `T` tipindeki bir değişkenin aslında `T`'nin bir alt tipi olan `S` tipinde bir nesneye başvurduğunu güvenli biçimde doğrulayabildiği durumlarda gerçekleşir. Bu durumda değişken `S` tipine yükseltilir.
Özel bir durum olarak değişkenin [null olabilen (nullable) bir tipi](https://dart.dev/null-safety/understanding-null-safety#non-nullable-and-nullable-types) olabilir ve akış analizi bu değişkenin *null olmadığını* doğrulayabilir. Bu durumda değişken, karşılık gelen null olamayan (non-nullable) tipe yükseltilir.
Birçok durum bir tipin güvenilirliğini zayıflatabilir ve tip yükseltmenin başarısız olmasına neden olabilir.

Bu sayfada tip yükseltme hatalarının neden oluştuğu ve bunların nasıl düzeltileceğine dair ipuçları listelenmiştir.
Akış analizi ve tip yükseltme hakkında daha fazla bilgi edinmek için [Null güvenliğini anlama](https://dart.dev/null-safety/understanding-null-safety) sayfasına göz atın.

### Alan Yükseltme İçin Desteklenmeyen Dil Sürümü

**Neden:**
Bir alanı yükseltmeye çalışıyorsunuz, ancak alan yükseltme (field promotion) dil sürümüne bağlıdır
ve kodunuz 3.2'den önceki bir dil sürümüne ayarlı.

Zaten Dart 3.2 veya üzeri bir SDK sürümü kullanıyor olsanız bile
kodunuz hâlâ açıkça daha eski bir [dil sürümünü](https://dart.dev/language/versioning) hedefliyor olabilir.
Bunun nedeni şunlardan biri olabilir:

* [`pubspec.yaml`](https://dart.dev/tools/pub/pubspec) dosyanız alt sınırı 3.2'nin altında olan bir SDK kısıtı bildiriyordur veya
* Dosyanın en üstünde `// @dart=version` yorumu vardır ve buradaki `version` 3.2'den düşüktür.

**Örnek:**

```dart
// @dart=3.1

class C {
  final int? _i;
  C(this._i);

  void f() {
    if (_i != null) {
      int i = _i;  // ERROR
    }
  }
}
```

**Mesaj:**

```plaintext
'_i' refers to a field. It couldn't be promoted because field promotion is only available in Dart 3.2 and above.
```

**Çözüm:**

Kütüphanenizin 3.2'den önceki bir [dil sürümünü](https://dart.dev/language/versioning) kullanmadığından emin olun.
Dosyanızın en üstünde eskimiş bir `// @dart=version` yorumu olup olmadığını
veya `pubspec.yaml` dosyanızda eskimiş bir [SDK kısıtı alt sınırı](https://dart.dev/tools/pub/pubspec#sdk-constraints) bulunup bulunmadığını kontrol edin.

### Yalnızca Yerel Değişkenler Yükseltilebilir (Dart 3.2 Öncesi)

**Neden:**
Bir özelliği (property) yükseltmeye çalışıyorsunuz,
ancak 3.2'den önceki Dart sürümlerinde yalnızca yerel değişkenler yükseltilebilir
ve siz 3.2'den eski bir sürüm kullanıyorsunuz.

**Örnek:**

```dart
class C {
  int? i;
  void f() {
    if (i == null) return;
    print(i.isEven);       // ERROR
  }
}
```

**Mesaj:**

```plaintext
'i' refers to a property so it couldn't be promoted.
```

**Çözüm:**

Dart 3.1 veya daha eski bir sürüm kullanıyorsanız [3.2 veya üzerine yükseltin](https://dart.dev/get-dart).

Eski bir sürümü kullanmaya devam etmeniz gerekiyorsa
[Diğer nedenler ve geçici çözümler](https://dart.dev/tools/non-promotion-reasons#other-causes-and-workarounds) bölümünü okuyun.

### Diğer Nedenler ve Geçici Çözümler

Bu sayfadaki kalan örnekler, sürüm uyumsuzluklarıyla ilgisi olmayan tip yükseltme hatalarının nedenlerini
hem alan hem de yerel değişken hataları için örnekler ve geçici çözümlerle birlikte belgelemektedir.

Genel olarak tip yükseltme hatalarının olağan çözümleri
aşağıdakilerden bir veya daha fazlasıdır:

* Özelliğin değerini, ihtiyacınız olan null olamayan tipe sahip bir yerel değişkene atayın.
* Açık bir null denetimi ekleyin (örneğin `i == null`).
* Bir ifadenin `null` olamayacağından eminseniz `!` veya `as` işlecini
  [gereksiz bir denetim (redundant check)](https://dart.dev/tools/non-promotion-reasons#redundant-check) olarak kullanın.

Aşağıda, `i` değerini tutan bir yerel değişken oluşturma örneği
(bu değişkene yine `i` adı verilebilir) yer almaktadır:

```dart
class C {
  int? i;
  void f() {
    final i = this.i;
    if (i == null) return;
    print(i.isEven);
  }
}
```

Bu örnekte bir örnek (instance) alanı kullanılmıştır,
ancak bunun yerine bir örnek getter'ı, statik bir alan veya getter,
üst düzey (top-level) bir değişken veya getter ya da [`this`](https://dart.dev/tools/non-promotion-reasons#this) de kullanılabilir.

> [!TIP]
> Bir alanın değerini tutmak için yerel değişken oluştururken
> **değişkeni `final` yapın**.
> Böylece alanı güncellemek isterken yanlışlıkla
> yerel değişkeni güncelleyemezsiniz.

Ve işte `i!` kullanımına bir örnek:

```dart
print(i!.isEven);
```

> [!NOTE]
> Bu yükseltme yapılamayan örneklerin tümünü,
> _gereksiz bir denetim_ ekleyerek aşabilirsiniz; bu, daha önce denetlenmiş
> bir koşulu yeniden doğrulayan koddur.
> Başarısız olan yükseltme bir null denetimiyse `!` kullanın;
> bir tip denetimiyse `as` kullanabilirsiniz.
>
> Gereksiz denetimler, tip yükseltme hatalarına kolay ama hataya açık bir çözümdür.
> Derleyicinin kararını geçersiz kıldıkları için,
> diğer çözümlerin yol açmadığı biçimde hatalara yol açabilirler.
>
> Tiplerin yükseltilmesini sağlamak için ek iş yapmak
> (kodun doğru olduğundan emin olmanızı sağlar)
> ya da gereksiz bir denetim yapmak
> (muhakemeniz yanlışsa bir hata doğurabilir)
> sizin tercihinizdir.

#### `this` Yükseltilemez

**Neden:**
`this` ifadesini yükseltmeye çalışıyorsunuz,
ancak `this` için tip yükseltme henüz desteklenmiyor.

Yaygın bir `this` yükseltme senaryosu, [extension metotları](https://dart.dev/language/extension-methods) yazarken ortaya çıkar.
Extension metodunun [`on` tipi](https://dart.dev/language/extension-methods#implementing-extension-methods) null olabilen bir tipse,
`this` değerinin `null` olup olmadığını görmek için bir null denetimi yapmak istersiniz:

**Örnek:**

```dart
extension on int? {
  int get valueOrZero {
    return this == null ? 0 : this; // ERROR
  }
}
```

**Mesaj:**

```plaintext
`this` can't be promoted. 
```

**Çözüm:**

`this` değerini tutan bir yerel değişken oluşturun,
ardından null denetimini yapın.

```dart
extension on int? {
  int get valueOrZero {
    final self = this;
    return self == null ? 0 : self;
  }
}
```

#### Yalnızca Özel (Private) Alanlar Yükseltilebilir

**Neden:**
Bir alanı yükseltmeye çalışıyorsunuz, ancak alan özel (private) değil.

Programınızdaki diğer kütüphanelerin genel (public) alanları
bir getter ile geçersiz kılması (override) mümkündür.
[Getter'lar kararlı bir değer döndürmeyebileceği](https://dart.dev/tools/non-promotion-reasons#not-field) için
ve derleyici diğer kütüphanelerin ne yaptığını bilemeyeceğinden,
özel olmayan alanlar yükseltilemez.

**Örnek:**

```dart
class Example {
  final int? value;
  Example(this.value);
}

void test(Example x) {
  if (x.value != null) {
    print(x.value + 1); // ERROR
  }
}
```

**Mesaj:**

```plaintext
'value' refers to a public property so it couldn't be promoted.
```

**Çözüm:**

Alanı özel yapmak, derleyicinin dış kütüphanelerin
değerini geçersiz kılamayacağından emin olmasını sağlar; bu nedenle yükseltmek güvenlidir.

```dart
class Example {
  final int? _value;
  Example(this._value);
}

void test(Example x) {
  if (x._value != null) {
    print(x._value + 1);
  }
}
```

#### Yalnızca `final` Alanlar Yükseltilebilir

**Neden:**
Bir alanı yükseltmeye çalışıyorsunuz, ancak alan `final` değil.

Derleyiciye göre `final` olmayan alanlar, prensipte
test edildikleri an ile kullanıldıkları an arasında herhangi bir zamanda
değiştirilebilir.
Bu nedenle derleyicinin, `final` olmayan null olabilen bir tipi
null olamayan bir tipe yükseltmesi güvenli değildir.

**Örnek:**

```dart
class Example {
  int? _mutablePrivateField;
  Example(this._mutablePrivateField);

  void f() {
    if (_mutablePrivateField != null) {
      int i = _mutablePrivateField; // ERROR
    }
  }
}
```

**Mesaj:**

```plaintext
'_mutablePrivateField' refers to a non-final field so it couldn't be promoted.
```

**Çözüm:**

Alanı `final` yapın:

```dart
class Example {
  final int? _immutablePrivateField;
  Example(this._immutablePrivateField);

  void f() {
    if (_immutablePrivateField != null) {
      int i = _immutablePrivateField; // OK
    }
  }
}
```

#### Getter'lar Yükseltilemez

**Neden:** Bir getter'ı yükseltmeye çalışıyorsunuz,
ancak yalnızca örnek *alanları* yükseltilebilir; örnek getter'ları yükseltilemez.

Derleyicinin, bir getter'ın her seferinde aynı sonucu döndüreceğini
garanti etmesinin bir yolu yoktur.
Kararlılıkları doğrulanamadığı için
getter'ları yükseltmek güvenli değildir.

**Örnek:**

```dart
import 'dart:math';

abstract class Example {
  int? get _value => Random().nextBool() ? 123 : null;
}

void f(Example x) {
  if (x._value != null) {
    print(x._value.isEven); // ERROR
  }
}
```

**Mesaj:**

```plaintext
'_value' refers to a getter so it couldn't be promoted.
```

**Çözüm:**

Getter'ı bir yerel değişkene atayın:

```dart
import 'dart:math';

abstract class Example {
  int? get _value => Random().nextBool() ? 123 : null;
}

void f(Example x) {
  final value = x._value;
  if (value != null) {
    print(value.isEven); // OK
  }
}
```

> [!NOTE]
> Akış analizi, çakışan bildirimler olmadığı sürece `abstract` getter'ları
> tip yükseltmeye izin verecek kadar kararlı kabul eder.

#### `external` Alanlar Yükseltilemez

**Neden:**
Bir alanı yükseltmeye çalışıyorsunuz, ancak alan `external` olarak işaretlenmiş.

`external` alanlar esasen harici getter'lar oldukları için yükseltilmezler;
uygulamaları Dart dışından gelen koddur,
dolayısıyla derleyici için bir `external` alanın
her çağrıldığında aynı değeri döndüreceğine dair bir garanti yoktur.

**Örnek:**

```dart
class Example {
  external final int? _externalField;

  void f() {
    if (_externalField != null) {
      print(_externalField.isEven); // ERROR
    }
  }
}
```

**Mesaj:**

```plaintext
'_externalField' refers to an external field so it couldn't be promoted.
```

**Çözüm:**

`external` alanın değerini bir yerel değişkene atayın:

```dart
class Example {
  external final int? _externalField;

  void f() {
    final i = _externalField;
    if (i != null) {
      print(i.isEven); // OK
    }
  }
}
```

#### Kütüphanenin Başka Bir Yerindeki Getter ile Çakışma

**Neden:**
Bir alanı yükseltmeye çalışıyorsunuz,
ancak aynı kütüphanedeki başka bir sınıf,
aynı ada sahip somut (concrete) bir getter içeriyor.

**Örnek:**

```dart
import 'dart:math';

class Example {
  final int? _overridden;
  Example(this._overridden);
}

class Override implements Example {
  @override
  int? get _overridden => Random().nextBool() ? 1 : null;
}

void testParity(Example x) {
  if (x._overridden != null) {
    print(x._overridden.isEven); // ERROR
  }
}
```

**Mesaj:**

```plaintext
'_overridden' couldn't be promoted because there is a conflicting getter in class 'Override'.
```

**Çözüm:**

Getter ile alan birbiriyle ilişkiliyse ve adlarını paylaşmaları gerekiyorsa
(yukarıdaki örnekte olduğu gibi, biri diğerini geçersiz kılıyorsa),
değeri bir yerel değişkene atayarak tip yükseltmeyi etkinleştirebilirsiniz:

```dart
import 'dart:math';

class Example {
  final int? _overridden;
  Example(this._overridden);
}

class Override implements Example {
  @override
  int? get _overridden => Random().nextBool() ? 1 : null;
}

void testParity(Example x) {
  final i = x._overridden;
  if (i != null) {
    print(i.isEven); // OK
  }
}
```

##### İlişkisiz Sınıflar Hakkında Not

Yukarıdaki örnekte `_overridden` alanını yükseltmenin
neden güvensiz olduğu açıktır:
çünkü alan ile getter arasında bir geçersiz kılma ilişkisi vardır.
Ancak çakışan bir getter, sınıflar ilişkisiz olsa bile
alan yükseltmeyi engeller. Örneğin:

```dart
import 'dart:math';

class Example {
  final int? _i;
  Example(this._i);
}

class Unrelated {
  int? get _i => Random().nextBool() ? 1 : null;
}

void f(Example x) {
  if (x._i != null) {
    int i = x._i; // ERROR
  }
}
```

Başka bir kütüphane, bu iki ilişkisiz sınıfı
aynı sınıf hiyerarşisinde birleştiren bir sınıf içerebilir;
bu da `f` fonksiyonundaki `x._i` başvurusunun
`Unrelated._i` üzerine yönlendirilmesine yol açar. Örneğin:

```dart
class Surprise extends Unrelated implements Example {}

void main() {
  f(Surprise());
}
```

**Çözüm:**

Alan ile çakışan öğe gerçekten ilişkisizse,
onlara farklı adlar vererek sorunu aşabilirsiniz:

```dart
class Example {
  final int? _i;
  Example(this._i);
}

class Unrelated {
  int? get _j => Random().nextBool() ? 1 : null;
}

void f(Example x) {
  if (x._i != null) {
    int i = x._i; // OK
  }
}
```

#### Kütüphanenin Başka Bir Yerindeki Yükseltilemeyen Alanla Çakışma

**Neden:**
Bir alanı yükseltmeye çalışıyorsunuz, ancak aynı kütüphanedeki başka bir sınıf
aynı ada sahip ve (bu sayfada listelenen diğer nedenlerden herhangi biri yüzünden)
yükseltilemeyen bir alan içeriyor.

**Örnek:**

```dart
class Example {
  final int? _overridden;
  Example(this._overridden);
}

class Override implements Example {
  @override
  int? _overridden;
}

void f(Example x) {
  if (x._overridden != null) {
    print(x._overridden.isEven); // ERROR
  }
}
```

Bu örnek başarısız olur, çünkü çalışma zamanında `x` aslında
`Override` sınıfının bir örneği olabilir; dolayısıyla yükseltme güvenli olmaz.

**Mesaj:**

```plaintext
'overridden' couldn't be promoted because there is a conflicting non-promotable field in class 'Override'.
```

**Çözüm:**

Alanlar gerçekten ilişkiliyse ve bir adı paylaşmaları gerekiyorsa,
değeri yükseltilecek `final` bir yerel değişkene atayarak
tip yükseltmeyi etkinleştirebilirsiniz:

```dart
class Example {
  final int? _overridden;
  Example(this._overridden);
}

class Override implements Example {
  @override
  int? _overridden;
}

void f(Example x) {
  final i = x._overridden;
  if (i != null) {
    print(i.isEven); // OK
  }
}
```

Alanlar ilişkisiz ise
alanlardan birini çakışmayacak şekilde yeniden adlandırın.
[İlişkisiz sınıflar hakkında not](https://dart.dev/tools/non-promotion-reasons#note-about-unrelated-classes) bölümünü okuyun.

#### Örtük `noSuchMethod` Yönlendiricisi ile Çakışma

**Neden:**
Özel (private) ve `final` bir alanı yükseltmeye çalışıyorsunuz,
ancak aynı kütüphanedeki başka bir sınıf, alanla aynı ada sahip bir
[örtük `noSuchMethod` yönlendiricisi (forwarder)](https://dart.dev/language/extend#nosuchmethod) içeriyor.

Bu güvenli değildir (unsound), çünkü `noSuchMethod`'un
bir çağrıdan diğerine kararlı bir değer döndüreceğine dair bir garanti yoktur.

**Örnek:**

```dart
import 'package:mockito/mockito.dart';

class Example {
  final int? _i;
  Example(this._i);
}

class MockExample extends Mock implements Example {}

void f(Example x) {
  if (x._i != null) {
    int i = x._i; // ERROR
  }
}
```

Bu örnekte `_i` yükseltilemez, çünkü derleyicinin `MockExample` içinde
ürettiği (yine `_i` adlı) güvenli olmayan örtük `noSuchMethod`
yönlendiricisine çözümlenebilir.

Derleyici bu örtük `_i` uygulamasını oluşturur, çünkü
`MockExample`, bildiriminde `Example` sınıfını uygularken (implements)
`_i` için bir getter desteği vaat eder ancak bu vaadi yerine getirmez.
Dolayısıyla tanımsız getter uygulaması,
aynı adda örtük bir `noSuchMethod` yönlendiricisi oluşturan
[`Mock`'un `noSuchMethod` tanımı](https://pub.dev/documentation/mockito/latest/mockito/Mock/noSuchMethod.html) tarafından ele alınır.

Bu hata, [ilişkisiz sınıflardaki](https://dart.dev/tools/non-promotion-reasons#note-about-unrelated-classes)
alanlar arasında da oluşabilir.

**Mesaj:**

```plaintext
'_i' couldn't be promoted because there is a conflicting noSuchMethod forwarder in class 'MockExample'.
```

**Çözüm:**

İlgili getter'ı, uygulamasını `noSuchMethod`'un örtük olarak
ele almasına gerek kalmayacak biçimde tanımlayın:

```dart
import 'package:mockito/mockito.dart';

class Example {
  final int? _i;
  Example(this._i);
}

class MockExample extends Mock implements Example {
  @override
  late final int? _i;
}

void f(Example x) {
  if (x._i != null) {
    int i = x._i; // OK
  }
}
```

Getter, mock'ların genellikle kullanılış biçimiyle tutarlı olması için `late` olarak bildirilmiştir;
mock içermeyen senaryolarda bu tip yükseltme hatasını çözmek için
getter'ı `late` olarak bildirmek gerekmez.

> [!NOTE]
> Yukarıdaki örnek [mock'ları](https://pub.dev/packages/mockito) yalnızca
> `Mock` zaten bir `noSuchMethod` tanımı içerdiği için kullanır;
> böylece rastgele bir tanım yapmamız gerekmez
> ve örnek kodu kısa tutabiliriz.
>
> Mock'larla bu tür sorunların uygulamada çok sık ortaya çıkmasını beklemiyoruz,
> çünkü mock'lar genellikle taklit ettikleri sınıftan
> farklı bir kütüphanede bildirilir.
> İlgili sınıflar farklı kütüphanelerde bildirildiğinde
> özel adlar `noSuchMethod`'a yönlendirilmez
> (çünkü bu, gizlilik beklentilerini ihlal ederdi);
> dolayısıyla alanı yükseltmek hâlâ güvenlidir.

#### Yükseltmeden Sonra Muhtemelen Değer Atanmış

**Neden:**
Yükseltildiğinden beri değer atanmış olabilecek bir değişkeni
yükseltmeye çalışıyorsunuz.

**Örnek:**

```dart
void f(bool b, int? i, int? j) {
  if (i == null) return;
  if (b) {
    i = j;           // (1)
  }
  if (!b) {
    print(i.isEven); // (2) ERROR
  }
}
```

**Çözüm:**

Bu örnekte akış analizi (1) noktasına geldiğinde
`i` değişkenini null olamayan `int` tipinden tekrar null olabilen `int?` tipine düşürür (demote).
Bir insan, (1) ve (2) noktalarını birlikte içeren hiçbir kod yolu olmadığı için
(2) noktasındaki erişimin güvenli olduğunu görebilir; ancak
akış analizi bunu görecek kadar akıllı değildir,
çünkü ayrı `if` deyimlerindeki koşullar arasındaki ilişkileri izlemez.

Sorunu iki `if` deyimini birleştirerek çözebilirsiniz:

```dart
void f(bool b, int? i, int? j) {
  if (i == null) return;
  if (b) {
    i = j;
  } else {
    print(i.isEven);
  }
}
```

Bunun gibi düz akışlı (döngü içermeyen) durumlarda
akış analizi, düşürme kararını verirken atamanın sağ tarafını dikkate alır.
Bu nedenle bu kodu düzeltmenin bir başka yolu
`j` değişkeninin tipini `int` olarak değiştirmektir.

```dart
void f(bool b, int? i, int j) {
  if (i == null) return;
  if (b) {
    i = j;
  }
  if (!b) {
    print(i.isEven);
  }
}
```

#### Önceki Bir Döngü Yinelemesinde Muhtemelen Değer Atanmış

**Neden:**
Bir döngünün önceki bir yinelemesinde
değer atanmış olabilecek bir şeyi yükseltmeye çalışıyorsunuz;
bu nedenle yükseltme geçersiz kılınmıştır.

**Örnek:**

```dart
void f(Link? p) {
  if (p != null) return;
  while (true) {    // (1)
    print(p.value); // (2) ERROR
    var next = p.next;
    if (next == null) break;
    p = next;       // (3)
  }
}
```

Akış analizi (1) noktasına ulaştığında
ileriye bakar ve (3) noktasında `p` değişkenine yapılan atamayı görür.
Ancak ileriye baktığı için
atamanın sağ tarafının tipini henüz belirlememiştir;
dolayısıyla yükseltmeyi korumanın güvenli olup olmadığını bilemez.
Güvenli tarafta kalmak için yükseltmeyi geçersiz kılar.

**Çözüm:**

Bu sorunu, null denetimini döngünün başına taşıyarak çözebilirsiniz:

```dart
void f(Link? p) {
  while (p != null) {
    print(p.value);
    p = p.next;
  }
}
```

Bu durum, bir `case` bloğunun etiketi (label) varsa `switch` deyimlerinde de
ortaya çıkabilir,
çünkü etiketli `switch` deyimleriyle döngüler oluşturabilirsiniz:

```dart
void f(int i, int? j, int? k) {
  if (j == null) return;
  switch (i) {
    label:
    case 0:
      print(j.isEven); // ERROR
      j = k;
      continue label;
  }
}
```

Yine sorunu, null denetimini döngünün başına taşıyarak çözebilirsiniz:

```dart
void f(int i, int? j, int? k) {
  switch (i) {
    label:
    case 0:
      if (j == null) return;
      print(j.isEven);
      j = k;
      continue label;
  }
}
```

#### `try` İçindeki Olası Atamadan Sonra `catch` Bloğunda

**Neden:**
Değişkene bir `try` bloğunda değer atanmış olabilir
ve yürütme şu anda bir `catch` bloğundadır.

**Örnek:**

```dart
void f(int? i, int? j) {
  if (i == null) return;
  try {
    i = j;                 // (1)
    // ... Additional code ...
    if (i == null) return; // (2)
    // ... Additional code ...
  } catch (e) {
    print(i.isEven);       // (3) ERROR
  }
}
```

Bu durumda akış analizi `i.isEven` (3) ifadesini güvenli saymaz,
çünkü istisnanın `try` bloğunun hangi noktasında
oluşmuş olabileceğini bilmesinin bir yolu yoktur;
bu nedenle temkinli davranarak istisnanın (1) ile (2) arasında,
yani `i` değişkeni potansiyel olarak `null` iken oluşmuş olabileceğini varsayar.

Benzer durumlar `try` ve `finally` blokları arasında ile
`catch` ve `finally` blokları arasında da oluşabilir.
Uygulamanın nasıl yapıldığına dair tarihsel bir kalıntı nedeniyle
bu `try`/`catch`/`finally` durumları,
döngülerde olduğu gibi atamanın sağ tarafını dikkate almaz.

**Çözüm:**

Sorunu düzeltmek için `catch` bloğunun,
`try` bloğunun içinde değiştirilen değişkenlerin durumu hakkındaki
varsayımlara dayanmadığından emin olun.
İstisnanın `try` bloğu sırasında herhangi bir anda,
muhtemelen `i` değişkeni `null` iken oluşabileceğini unutmayın.

En güvenli çözüm, `catch` bloğunun içine bir null denetimi eklemektir:

```dart
try {
  // ···
} catch (e) {
  if (i != null) {
    print(i.isEven); // (3) OK due to the null check in the line above.
  } else {
    // Handle the case where i is null.
  }
}
```

Ya da bir istisnanın `i` değişkeni `null` iken oluşamayacağından eminseniz
doğrudan `!` işlecini kullanın:

```dart
try {
  // ···
} catch (e) {
  print(i!.isEven); // (3) OK because of the `!`.
}
```

#### Alt Tip Uyumsuzluğu

**Neden:**
Değişkenin mevcut yükseltilmiş tipinin alt tipi olmayan
(veya yükseltme denendiği sırada alt tip olmayan) bir tipe yükseltmeye çalışıyorsunuz.

**Örnek:**

```dart
void f(Object o) {
  if (o is Comparable /* (1) */ ) {
    if (o is Pattern /* (2) */ ) {
      print(o.matchAsPrefix('foo')); // (3) ERROR
    }
  }
}
```

Bu örnekte `o`, (1) noktasında `Comparable` tipine yükseltilir, ancak
(2) noktasında `Pattern` tipine yükseltilmez,
çünkü `Pattern`, `Comparable`'ın alt tipi değildir.
(Gerekçe şudur: yükseltilseydi,
`Comparable` üzerindeki metotları kullanamazdınız.)
`Pattern`'in `Comparable`'ın alt tipi olmaması,
(3) noktasındaki kodun ölü kod (dead code) olduğu anlamına gelmez;
`o`, örneğin `String` gibi hem `Comparable` hem de `Pattern` tipini
uygulayan bir tipe sahip olabilir.

**Çözüm:**

Olası bir çözüm, yeni bir yerel değişken oluşturmaktır; böylece
asıl değişken `Comparable` tipine,
yeni değişken ise `Pattern` tipine yükseltilir:

```dart
void f(Object o) {
  if (o is Comparable /* (1) */ ) {
    Object o2 = o;
    if (o2 is Pattern /* (2) */ ) {
      print(
        o2.matchAsPrefix('foo'),
      ); // (3) OK; o2 was promoted to `Pattern`.
    }
  }
}
```

Ancak kodu daha sonra düzenleyen biri `Object o2` ifadesini
`var o2` olarak değiştirmeye heveslenebilir.
Bu değişiklik `o2` değişkenine `Comparable` tipini verir;
bu da nesnenin `Pattern` tipine yükseltilememesi sorununu geri getirir.

Gereksiz bir tip denetimi daha iyi bir çözüm olabilir:

```dart
void f(Object o) {
  if (o is Comparable /* (1) */ ) {
    if (o is Pattern /* (2) */ ) {
      print((o as Pattern).matchAsPrefix('foo')); // (3) OK
    }
  }
}
```

Bazen işe yarayan bir başka çözüm de daha kesin bir tip kullanabildiğiniz durumdur.
3. satır yalnızca dizgilerle (string) ilgileniyorsa
tip denetiminizde `String` kullanabilirsiniz.
`String`, `Comparable`'ın bir alt tipi olduğu için yükseltme çalışır:

```dart
void f(Object o) {
  if (o is Comparable /* (1) */ ) {
    if (o is String /* (2) */ ) {
      print(o.matchAsPrefix('foo')); // (3) OK
    }
  }
}
```

#### Yerel Fonksiyon Tarafından Yazma Yakalaması

**Neden:**
Değişken, bir yerel fonksiyon veya fonksiyon ifadesi tarafından
yazma amaçlı yakalanmıştır (write-captured).

**Örnek:**

```dart
void f(int? i, int? j) {
  var foo = () {
    i = j;
  };
  // ... Use foo ... 
  if (i == null) return; // (1)
  // ... Additional code ...
  print(i.isEven);       // (2) ERROR
}
```

Akış analizi, `foo` tanımına ulaşıldığı anda
fonksiyonun her an çağrılabileceğini düşünür;
dolayısıyla `i` değişkenini yükseltmek artık hiçbir şekilde güvenli değildir.
Döngülerde olduğu gibi bu düşürme de atamanın sağ tarafının tipinden
bağımsız olarak gerçekleşir.

**Çözüm:**

Bazen mantığı, yükseltme yazma yakalamasından önce gelecek şekilde
yeniden yapılandırmak mümkündür:

```dart
void f(int? i, int? j) {
  if (i == null) return; // (1)
  // ... Additional code ...
  print(i.isEven); // (2) OK
  var foo = () {
    i = j;
  };
  // ... Use foo ...
}
```

Bir başka seçenek de yazma amaçlı yakalanmaması için bir yerel değişken oluşturmaktır:

```dart
void f(int? i, int? j) {
  var foo = () {
    i = j;
  };
  // ... Use foo ...
  var i2 = i;
  if (i2 == null) return; // (1)
  // ... Additional code ...
  print(i2.isEven); // (2) OK because `i2` isn't write captured.
}
```

Ya da gereksiz bir denetim yapabilirsiniz:

```dart
void f(int? i, int? j) {
  var foo = () {
    i = j;
  };
  // ... Use foo ...
  if (i == null) return; // (1)
  // ... Additional code ...
  print(i!.isEven); // (2) OK due to `!` check.
}
```

#### Geçerli Closure veya Fonksiyon İfadesinin Dışında Yazılmış

**Neden:**
Değişkene bir closure veya fonksiyon ifadesinin dışında değer atanmıştır
ve tip yükseltme noktası
closure veya fonksiyon ifadesinin içindedir.

**Örnek:**

```dart
void f(int? i, int? j) {
  if (i == null) return;
  var foo = () {
    print(i.isEven); // (1) ERROR
  };
  i = j;             // (2)
}
```

Akış analizi, `foo` fonksiyonunun ne zaman çağrılabileceğini
belirlemenin bir yolu olmadığını,
dolayısıyla (2) noktasındaki atamadan sonra çağrılabileceğini
ve bu yüzden yükseltmenin artık geçerli olmayabileceğini düşünür.
Döngülerde olduğu gibi bu düşürme de atamanın sağ tarafının tipinden
bağımsız olarak gerçekleşir.

**Çözüm:**

Bir çözüm, yerel bir değişken oluşturmaktır:

```dart
void f(int? i, int? j) {
  if (i == null) return;
  var i2 = i;
  var foo = () {
    print(i2.isEven); // (1) OK because `i2` isn't changed later.
  };
  i = j; // (2)
}
```

**Örnek:**

Özellikle can sıkıcı bir durum şöyle görünür:

```dart
void f(int? i) {
  i ??= 0;
  var foo = () {
    print(i.isEven); // ERROR
  };
}
```

Bu durumda bir insan, `i` değişkenine yapılan tek atamanın null olmayan bir değer kullandığını
ve `foo` oluşturulmadan önce gerçekleştiğini görebildiği için
yükseltmenin güvenli olduğunu anlar.
Ancak [akış analizi bu kadar akıllı değildir](https://github.com/dart-lang/language/issues/1536).

**Çözüm:**

Yine bir çözüm, yerel bir değişken oluşturmaktır:

```dart
void f(int? i) {
  var j = i ?? 0;
  var foo = () {
    print(j.isEven); // OK
  };
}
```

Bu çözüm işe yarar, çünkü `j` değişkeninin tipi, başlangıç değeri (`i ?? 0`) sayesinde
null olamayan bir tip (`int`) olarak çıkarsanır.
`j` null olamayan bir tipe sahip olduğundan,
daha sonra bir atama yapılsın ya da yapılmasın
`j` hiçbir zaman null bir değere sahip olamaz.

#### Geçerli Closure veya Fonksiyon İfadesinin Dışında Yazma Amaçlı Yakalanmış

**Neden:**
Yükseltmeye çalıştığınız değişken, bir closure veya fonksiyon ifadesinin dışında
yazma amaçlı yakalanmıştır,
ancak değişkenin bu kullanımı, onu yükseltmeye çalışan
closure veya fonksiyon ifadesinin içindedir.

**Örnek:**

```dart
void f(int? i, int? j) {
  var foo = () {
    if (i == null) return;
    print(i.isEven); // ERROR
  };
  var bar = () {
    i = j;
  };
}
```

Akış analizi, `foo` ve `bar` fonksiyonlarının hangi sırayla
çalıştırılabileceğini bilmenin bir yolu olmadığını düşünür;
hatta `bar`, `foo` yürütülürken yarı yolda bile çalıştırılabilir
(`foo` fonksiyonunun `bar` fonksiyonunu çağıran bir şeyi çağırması nedeniyle).
Dolayısıyla `foo` içinde `i` değişkenini yükseltmek hiçbir şekilde güvenli değildir.

**Çözüm:**

En iyi çözüm muhtemelen yerel bir değişken oluşturmaktır:

```dart
void f(int? i, int? j) {
  var foo = () {
    var i2 = i;
    if (i2 == null) return;
    print(i2.isEven); // OK because i2 is local to this closure.
  };
  var bar = () {
    i = j;
  };
}
```

#### `await` veya `yield` Boyunca Kaybolan Yükseltme

**Neden:**
Akış analizi, yürütme bir `await` ifadesi veya `yield` deyimi boyunca
askıya alındığında tip yükseltmeyi bırakır.

Bu yükseltme hatasının oluşması için
aşağıdaki koşulların sağlanması gerekir:

1. Bir fonksiyon veya metot, bir yerel değişkene ya da parametreye değer atar.
1. Bu fonksiyon, değişkeni yükselten bir iç fonksiyon
   veya closure içerir.
1. İç fonksiyon, `await` veya `yield` kullanarak kendini askıya alır
   ve dış fonksiyonun yürütmeye devam etmesine izin verir.
1. İç fonksiyon, askıya almadan sonra yerel değişkeni yeniden kullanmaya çalışır.

Önceki SDK sürümlerinde, yerel değişkenin askıya almadan sonra kullanılması
yükseltilmiş tipini koruyordu.
Ancak bu davranış güvenli değildi (unsound):
iç fonksiyon askıdayken
dış fonksiyon çalışmaya devam edip değişkenin değerini değiştirebilir.
Dart 3.13'ten itibaren, güvenliği (soundness) garanti etmek için
akış analizi, iç fonksiyon askıya alındığında yükseltmeyi bırakır.

**Örnek:**

Derleyici, yükseltmeyi korumanın güvenli olduğu açık olsa bile
askıya alma noktaları boyunca yükseltmeyi bırakır.

```dart
import 'dart:async';

Future<void> example(String? extraInfo) async {
  extraInfo ??= 'No extra info'; // (1)
  unawaited(() async {
    log('Doing some asynchronous task...');
    log(extraInfo!);
    await longTask(); // (2)
    log('Done!');
    log(extraInfo); // (3) ERROR
  }());
}

Future<void> longTask() async {
  await Future<void>.delayed(const Duration(seconds: 10));
}

void log(String s) {
  print(s);
}
```

Bu örnekte `(1)` noktasında `extraInfo` değişkenine değer atanması,
değişkenin fiilen `final` olmadığı anlamına gelir.
Akış analizi, bir closure tarafından yakalanan ve değiştirilmiş herhangi bir değişkenin,
closure `(2)` noktasında askıdayken değişebileceğini
temkinli biçimde varsayar;
oysa `(1)` noktasındaki atama her zaman closure çalışmadan önce gerçekleşir.
Güvenliği sağlamak için akış analizi yükseltmeyi bırakır.
Sonuç olarak `(3)` noktasında `extraInfo`, tekrar `String?` tipine düşürülür;
bu tip `log(String s)` ile uyumlu değildir ve derleme zamanı hatası üretir.

**Mesaj:**

Bu durum oluştuğunda derleyici veya analyzer bir hata ve bağlam mesajı üretir:

```plaintext
example.dart:10:9: Error: The argument type 'String?' can't be assigned to the parameter type 'String'.
    log(extraInfo);
        ^
example.dart:8:5: Context: Variable 'extraInfo' could not be promoted due to an 'await' or 'yield'.
Try checking the type of the variable after the 'await' or 'yield'.  See http://dart.dev/go/non-promo-suspension
    await longTask();
    ^
```

**Çözüm:**

Bu derleme zamanı hatasını düzeltmek için
askıya alma noktasından sonra değişkenin null olamayan tipini yeniden doğrulayın,
açık bir null denetimi ekleyin
veya null olmama iddiası (`!`) kullanın:

```dart
import 'dart:async';

Future<void> example(String? extraInfo) async {
  extraInfo ??= 'No extra info';
  unawaited(() async {
    log('Doing some asynchronous task...');
    log(extraInfo!);
    await longTask();
    log('Done!');
    log(extraInfo!);
  }());
}

Future<void> longTask() async {
  await Future<void>.delayed(const Duration(seconds: 10));
}

void log(String s) {
  print(s);
}
```

Alternatif olarak, askıya almadan önce değişkeni `final` bir yerel değişkene atayın
veya `await` ifadesinden sonra `extraInfo != null` koşulunu yeniden denetleyin.

---

## 30. Linter Kuralları

> **Kaynak:** <https://dart.dev/tools/linter-rules>

Dart kodunuzdaki olası sorunları belirlemek için Dart linter'ı kullanın.
Linter'ı IDE'niz üzerinden ya da [`dart analyze`](https://dart.dev/tools/dart-analyze) komutuyla kullanabilirsiniz.
Tek tek linter kurallarını nasıl etkinleştirip devre dışı bırakacağınızı öğrenmek için
[analyzer belgelerinin](https://dart.dev/tools/analysis) [tekil kurallar bölümüne](https://dart.dev/tools/analysis#individual-rules) bakın.

Bu sayfa tüm linter kurallarını listeler;
her kuralı ne zaman kullanmak isteyebileceğiniz,
hangi kod kalıplarının kuralı tetiklediği ve
kodunuzu nasıl düzeltebileceğiniz gibi ayrıntılarla birlikte.

> [!TIP]
> Linter kuralları (bazen _lint_ olarak da adlandırılır) yanlış pozitif sonuçlar verebilir
> ve hepsi birbiriyle uyumlu değildir.
> Örneğin bazı kurallar sıradan Dart paketleri için daha uygundur,
> bazıları ise Flutter uygulamaları için tasarlanmıştır.

### Kural Kümeleri (Sets)

Uyumlu linter kurallarını tek tek seçme zahmetinden kurtulmak için
aşağıdaki paketlerin sağladığı bir linter kural kümesiyle başlamayı düşünebilirsiniz:

- [lints](https://pub.dev/packages/lints):
  Dart ekibi tarafından hazırlanmış iki kural kümesi içerir.
  En azından `core` kural kümesini kullanmanızı öneririz;
  bu küme, [pub.dev](https://pub.dev)'e yüklenen paketlerin
  [puanlanmasında](https://pub.dev/help/scoring) kullanılır.
  Daha iyisi, `core` kümesinin üst kümesi olan `recommended` kural kümesini kullanın;
  bu küme ek sorunları tespit eder ve stil ile biçim kurallarını uygular.
  Flutter kodu yazıyorsanız, `lints` üzerine inşa edilen
  [`flutter_lints`](https://dart.dev/tools/linter-rules#flutter_lints) paketindeki kural kümesini kullanın.

- [flutter_lints](https://pub.dev/packages/flutter_lints):
  Flutter ekibinin Flutter uygulamalarında, paketlerinde ve eklentilerinde (plugin)
  kullanmanızı önerdiği `flutter` kural kümesini içerir.
  Bu kural kümesi, kendisi de [`core`](https://dart.dev/tools/linter-rules#lints) kümesinin üst kümesi olan
  [`recommended`](https://dart.dev/tools/linter-rules#lints) kümesinin bir üst kümesidir;
  `core` kümesi ise [pub.dev](https://pub.dev)'e yüklenen paketlerin
  [puanını](https://pub.dev/help/scoring) kısmen belirler.

Belirli bir kural kümesinin nasıl kullanılacağını öğrenmek için
[linter kurallarını etkinleştirme ve devre dışı bırakma](https://dart.dev/tools/analysis#enabling-linter-rules) belgelerini ziyaret edin.

Daha fazla hazır kural kümesi bulmak için
pub.dev üzerindeki [`#lints` konusuna](https://pub.dev/packages?q=topic:lints) göz atın.

### Durum (Status)

Her kuralın bir durumu veya olgunluk düzeyi vardır:

- **Stable (Kararlı):** Bu kuralların kullanımı güvenlidir ve
  Dart dilinin en son sürümleriyle çalıştığı doğrulanmıştır.
  Deneysel, kullanımdan kaldırılmış veya kaldırılmış olarak işaretlenmedikçe
  tüm kurallar kararlı kabul edilir.
- **Experimental (Deneysel):** Bu kurallar hâlâ değerlendirme aşamasındadır ve
  hiçbir zaman kararlı hâle getirilmeyebilir.
  Dikkatli kullanın ve karşılaştığınız sorunları bildirin.
- **Deprecated (Kullanımdan kaldırılmış):** Bu kuralların kullanılması artık önerilmez ve
  gelecekteki bir Dart sürümünde kaldırılabilir.
- **Removed (Kaldırılmış):** Bu kurallar en son kararlı Dart sürümünde
  zaten kaldırılmıştır.

### Hızlı Düzeltmeler

Bazı kurallar hızlı düzeltmeler (quick fix) ile otomatik olarak düzeltilebilir.
Hızlı düzeltme, linter kuralının bildirdiği sorunu gidermeye
yönelik otomatik bir düzenlemedir.

Kuralın hızlı düzeltmesi varsa,
[`dart fix`](https://dart.dev/tools/dart-fix) ile
veya [Dart destekli düzenleyiciniz](https://dart.dev/tools#editors) aracılığıyla uygulanabilir.
Daha fazla bilgi için [Analiz sorunları için hızlı düzeltmeler](https://dart.dev/blog/quick-fixes-for-analysis-issues) yazısına bakın.

### Kurallar

Aşağıda tüm linter kurallarının bir dizini ve
işlevlerinin kısa bir açıklaması yer alır.
Belirli bir kural hakkında daha fazla bilgi edinmek için
kartındaki **Learn more** düğmesine tıklayın.

Dart 3.14 sürümündeki tüm linter kurallarını içeren otomatik üretilmiş bir liste için
[Tüm linter kuralları](https://dart.dev/tools/linter-rules/all) sayfasına göz atın.

Katalogun tamamı için bkz. <https://dart.dev/tools/linter-rules>

### Öne Çıkan Kurallar

Aşağıdaki tablo, yayımlanmış kural dizininden seçilmiş bazı kuralları ve sayfadaki kısa açıklamalarının Türkçesini içerir.

| Kural | Kısa açıklama |
|---|---|
| `always_declare_return_types` | Metotların dönüş tiplerini bildirin. |
| `always_specify_types` | Tip açıklamalarını (type annotation) belirtin. |
| `avoid_catches_without_on_clauses` | `on` yan tümcesi olmayan `catch` kullanmaktan kaçının. |
| `avoid_dynamic_calls` | `dynamic` hedef üzerinde metot çağrısı veya özellik erişiminden kaçının. |
| `avoid_empty_else` | `else` yan tümcelerinde boş ifadelerden kaçının. |
| `avoid_init_to_null` | Değişkenleri açıkça `null` ile ilklendirmeyin. |
| `avoid_print` | Üretim kodunda `print` çağrılarından kaçının. |
| `avoid_redundant_argument_values` | Gereksiz argüman değerlerinden kaçının. |
| `cancel_subscriptions` | `dart:async` `StreamSubscription` örneklerini iptal edin. |
| `empty_catches` | Boş `catch` bloklarından kaçının. |
| `prefer_const_constructors` | Sabit (constant) kurucularla `const` kullanmayı tercih edin. |
| `prefer_const_declarations` | Bildirimlerde `final` yerine `const` kullanmayı tercih edin. |
| `prefer_double_quotes` | Kaçış dizisi gerektirmediği yerlerde çift tırnağı tercih edin. |
| `prefer_final_locals` | Yeniden atanmayan değişken bildirimlerinde `final` kullanmayı tercih edin. |
| `prefer_is_empty` | `Iterable` ve `Map` için `isEmpty` kullanın. |
| `prefer_single_quotes` | Çift tırnağı yalnızca tek tırnak içeren dizeler için kullanın. |
| `require_trailing_commas` | Tüm parametre ve argüman listelerinde sondaki virgülü kullanın. |
| `unawaited_futures` | `async` fonksiyon gövdelerindeki `Future` sonuçları `await` edilmeli veya `dart:async`'ten `unawaited` ile işaretlenmelidir. |
| `unnecessary_new` | Gereksiz `new` anahtar sözcüğü. |
| `use_super_parameters` | Mümkün olduğunda super-initializer parametrelerini kullanın. |

---

## 31. Analyzer Eklentileri (Plugins)

> **Kaynak:** <https://dart.dev/tools/analyzer-plugins>

Analyzer eklentileri (plugin), Dart projeleriniz için özel lint'ler, uyarılar ve IDE hızlı düzeltmeleri (quick fix) oluşturmanıza olanak tanır.

> [!NOTE]
> Analyzer eklentileri desteği Dart 3.10 sürümünde eklendi.

Analyzer eklentileri, özel tanıları (diagnostic; lint'ler ve uyarılar) bildirmek, hızlı düzeltmeler sunmak
ve yardımcı düzenlemeler (assist) sağlamak için [Dart analyzer'ı](https://dart.dev/tools/analysis) genişletir.
Bu işlevsellik doğrudan IDE'nizde ve komut satırında
`dart analyze` veya `flutter analyze` çalıştırdığınızda kullanılabilir.

### Analyzer eklentilerini kullanma

Paketinizin veya çalışma alanınızın (workspace) kökündeki `analysis_options.yaml`
dosyasında etkinleştirerek bir analyzer eklentisini Dart projenizde kullanmaya başlayabilirsiniz.

Analyzer eklentilerini
[pub.dev'de](https://pub.dev/packages?q=dependency%3Aanalysis_server_plugin) arayabilirsiniz.

#### Eklenti etkinleştirme

Bir analyzer eklentisini etkinleştirmek için, `analysis_options.yaml` dosyanızdaki
en üst düzey `plugins` bölümüne ekleyin. [pub.dev](https://pub.dev)'den bir eklentiyi sürüm kısıtlamasıyla ekleyebilirsiniz:

**analysis_options.yaml**

```yaml
plugins:
  my_plugin: ^1.0.0
```

Veya bir eklentiyi yerel olarak geliştiriyorsanız,
yerel bir yol kullanabilirsiniz:

**analysis_options.yaml**

```yaml
plugins:
  my_plugin:
    path: /path/to/my_plugin
```

`plugins` bölümünde değişiklik yaptıktan sonra,
etkilerini görmek için Dart Analysis Server'ı yeniden başlatın.

#### Tanıları yapılandırma

Bir eklenti iki tür tanı bildirebilir: uyarılar ve lint'ler.
Analyzer bunları varsayılan olarak farklı ele alır:

* Bir eklentinin tanımladığı uyarılar varsayılan olarak etkindir
  (standart analyzer uyarıları gibi).

* Bir eklentinin tanımladığı lint kuralları varsayılan olarak devre dışıdır
  ve analiz seçenekleri dosyanızda açıkça etkinleştirilmelidir.

Bir eklentinin `diagnostics` bölümü altında belirli lint kurallarını etkinleştirebilir
veya devre dışı bırakabilirsiniz:

**analysis_options.yaml**

```yaml
plugins:
  my_plugin:
    path: /path/to/my_plugin
    diagnostics:
      rule_1: true
      rule_2: true
      rule_3: false
```

Yukarıdaki örnekte `rule_1` ve `rule_2` etkindir.
`rule_3` açıkça devre dışı bırakılmıştır; bu, bir
[`include:`](https://dart.dev/tools/analysis#including-shared-options) dosyasından etkinleştirilmiş olabilecek
bir kuralı geçersiz kılmak için yararlıdır.

#### Tanıları bastırma

Bir eklentinin tanılarını, [yerleşik Dart tanıları](https://dart.dev/tools/analysis#suppressing-diagnostics-for-a-file)
için kullandığınız `ignore` yorumlarıyla bastırabilirsiniz.
Belirli bir eklentiden gelen tanıyı hedeflemek için,
tanı kodunun önüne eklenti adını ve ardından bir eğik çizgiyi (`/`) ekleyin.

Örneğin, `some_plugin` adlı bir eklentiden gelen `some_code` kodlu bir tanıyı bastırmak için
aşağıdaki biçimlerden birini kullanın:

Tek bir satır için bastırmak:

```dart
// ignore: some_plugin/some_code
```

Tüm dosya için bastırmak:

```dart
// ignore_for_file: some_plugin/some_code
```

### Analyzer eklentisi yazma

Dart geliştirme deneyimine özel statik analiz, hızlı düzeltmeler veya
[yardımcı düzenlemeler (assist)](https://dart.dev/resources/glossary#assist) eklemek için kendi analyzer eklentinizi oluşturun.

#### Eklenti paketini hazırlama

Analyzer eklentisi, belirli bağımlılıklara ve yapıya sahip standart bir Dart paketidir.
Birincil bağımlılık, temel `Plugin` sınıfını sağlayan
[`analysis_server_plugin` paketidir](https://pub.dev/packages/analysis_server_plugin).

1. `pubspec.yaml` dosyasını oluşturun. Örneğin:

   ```yaml
   name: test_analyzer_plugin
   version: 0.0.1
   
   environment:
     sdk: ^3.10.0
   
   dependencies:
     analysis_server_plugin: ^0.3.0
     analyzer_plugin: ^0.13.0
     analyzer: ^8.0.0
   ```

2. Eklentinin giriş noktasını oluşturun. Örneğin:

   **lib/main.dart**

   ```dart
   import 'package:analysis_server_plugin/plugin.dart';
   import 'package:analysis_server_plugin/registry.dart';
   
   final plugin = SimplePlugin();
   
   class SimplePlugin extends Plugin {
     @override
     String get name => 'Simple plugin';
   
     @override
     void register(PluginRegistry registry) {
       // Register diagnostics, quick fixes, and assists.
     }
   }
   ```
   
   Yukarıdaki kod, bir eklenti giriş noktasının temel yapısını gösterir.
   Paketinizde bir `lib/main.dart` dosyası bulunduğundan emin olun;
   çünkü bu dosya, analysis server'ın eklentinizi yüklemesi için giriş noktasıdır.

Önemli noktalar:

* `plugin` adlı, sınıfınızdan bir örnek oluşturan en üst düzey bir değişkene ihtiyacınız vardır.
  Dart Analysis Server bu değişkeni arar.
* Sınıfınız `package:analysis_server_plugin/plugin.dart` içindeki `Plugin` sınıfını genişletmelidir.
* Eklentinizin özelliklerini eklemek için `register` metodunu geçersiz kılın (override).
  Bu metot, özel analiz kurallarınızı,
  hızlı düzeltmelerinizi ve yardımcı düzenlemelerinizi analyzer'a kaydetmek için ana giriş noktası görevi görür.

> [!TIP]
> Eklentinizde değişiklik yaptıktan sonra, etkilerini görmek için
> Dart Analysis Server'ı yeniden başlatın.

#### Eklenti özelliklerini uygulama

Temel eklenti paketinizi hazırladıktan sonra,
`register` metodunu uygulayarak özel işlevsellik eklemeye başlayabilirsiniz.

Belirli işlevlerin nasıl uygulanacağını öğrenmek için aşağıdaki kılavuzları okuyun:

* [Kural yazma (Writing rules)](https://github.com/dart-lang/sdk/blob/main/pkg/analysis_server_plugin/doc/writing_rules.md)
* [Düzeltme yazma (Writing fixes)](https://github.com/dart-lang/sdk/blob/main/pkg/analysis_server_plugin/doc/writing_fixes.md)
* [Yardımcı düzenleme yazma (Writing assists)](https://github.com/dart-lang/sdk/blob/main/pkg/analysis_server_plugin/doc/writing_assists.md)
* [Kuralları test etme (Testing rules)](https://github.com/dart-lang/sdk/blob/main/pkg/analysis_server_plugin/doc/testing_rules.md)

Kural, düzeltme ve yardımcı düzenleme örnekleri için Dart Analysis Server'a göz atın:

* [Dart Analysis Server'ın kuralları](https://github.com/dart-lang/sdk/tree/main/pkg/linter/lib/src/rules)
* [Dart Analysis Server'ın düzeltmeleri](https://github.com/dart-lang/sdk/tree/main/pkg/analysis_server/lib/src/services/correction/dart)
* [Dart Analysis Server'ın yardımcı düzenlemeleri](https://github.com/dart-lang/sdk/tree/main/pkg/analysis_server/lib/src/services/correction/dart)

#### Eklenti hata ayıklama

Eklentiniz beklendiği gibi çalışmıyorsa,
hata ayıklamak için önerilen yollar şunlardır:

* İlk başvuracağınız yer [analyzer tanı sayfaları](https://github.com/dart-lang/sdk/blob/main/pkg/analysis_server/doc/tutorial/instrumentation.md#open-the-analyzer-diagnostics-pages) olmalıdır.
  Eklentinizin isolate'i çökerse, "plugins" ekranı
  çökme bilgisini ve yığın izini (stack trace) gösterir.
* `print` ifadeleri çalışmaz.
  Eklentiler ayrı bir isolate'te çalışır ve standart çıktıları
  konsolunuza bağlı değildir.
* Eklentinizin çalışmasını izlemenin ve değerleri incelemenin en güvenilir yolu,
  eklentinizin kodundan bir günlük dosyasına yazmaktır.

---

## 32. Tanı (Diagnostic) Mesajları

> **Kaynak:** <https://dart.dev/tools/diagnostics>

Dart analyzer'ın ürettiği tanı (diagnostic) mesajlarının bir dizini.

Bu sayfa, Dart analyzer'ın ürettiği tanı mesajlarını listeler;
bu mesajların ne anlama geldiğini ve kodunuzu nasıl düzeltebileceğinizi açıklar.
Analyzer hakkında daha fazla bilgi için
[Statik analizi özelleştirme](https://dart.dev/tools/analysis) sayfasına bakın.

### Tanı Dizini

Analyzer, dil belirtimine uymayan veya
beklenmedik şekillerde çalışabilecek kodlar için aşağıdaki tanıları üretir.

Bir tanının ek belgeleri ve yönlendirmesi varsa,
bunları görüntülemek için **Learn more** düğmesine tıklayın.

Tanı kataloğunun tamamı için bkz. <https://dart.dev/tools/diagnostics>

---

## 33. Dart ile Test Yazma

> **Kaynak:** <https://dart.dev/tools/testing>

Flutter, web ve VM uygulamalarını nasıl test edeceğiniz.

Uygulama geliştirmenin önemli bir parçası olan yazılım testi,
uygulamanızı yayımlamadan önce doğru çalıştığını doğrulamanıza yardımcı olur.
Bu Dart test kılavuzu birkaç test türünü özetler ve
[Flutter](https://flutter.dev), [web](https://dart.dev/web)
ve [sunucu tarafı uygulamalarınızı ve betiklerinizi](https://dart.dev/server) nasıl test edeceğinizi
öğrenebileceğiniz yerlere yönlendirir.

Testleri komut satırında [`dart test`](https://dart.dev/tools/dart-test) komutuyla
(Flutter uygulamaları için [`flutter test`](https://docs.flutter.dev/reference/flutter-cli)) çalıştırabilirsiniz.

### Test türleri

Dart test belgeleri, bilmeniz muhtemel
[pek çok test türünden](https://en.wikipedia.org/wiki/Software_testing)
üçüne odaklanır: birim (unit), bileşen (component) ve uçtan uca (end-to-end; bir tür entegrasyon testi).
Test terminolojisi değişiklik gösterir,
ancak Dart teknolojilerini kullanırken karşılaşma olasılığınız yüksek olan terimler ve kavramlar şunlardır:

* _Birim (unit)_ testleri, test edilebilir en küçük yazılım parçasını
  (bir fonksiyon, metot veya sınıf gibi) doğrulamaya odaklanır. Test takımlarınızda
  diğer test türlerinden daha fazla birim testi bulunmalıdır.

* _Bileşen (component)_ testleri (Flutter'da _widget_ testleri olarak adlandırılır),
  bir bileşenin (genellikle birden çok sınıftan oluşur) beklendiği gibi
  davrandığını doğrular.
  Bir bileşen testi çoğunlukla kullanıcı eylemlerini ve olayları taklit edebilen,
  yerleşim (layout) gerçekleştirebilen ve alt bileşenleri örnekleyebilen
  sahte nesnelerin (mock object) kullanılmasını gerektirir.

* _Entegrasyon (integration)_ ve _uçtan uca (end-to-end)_ testleri, bir uygulamanın tamamının
  veya büyük bir bölümünün davranışını doğrular. Bir entegrasyon testi
  genellikle simüle edilmiş veya gerçek bir cihazda
  ya da bir tarayıcıda (web için) çalışır ve iki parçadan oluşur:
  uygulamanın kendisi ve uygulamayı çeşitli senaryolardan geçiren test uygulaması.
  Entegrasyon testi çoğunlukla performansı da ölçer;
  bu yüzden test uygulaması genellikle test edilen uygulamadan
  farklı bir cihazda veya işletim sisteminde çalışır.

### Genel olarak yararlı kütüphaneler

Testleriniz kısmen kodunuzun hedeflendiği platforma (örneğin Flutter, web veya sunucu tarafı)
bağlı olsa da, aşağıdaki paketler Dart platformlarının tamamında yararlıdır:

* [package:test](https://pub.dev/packages/test)<br>
  Dart'ta test yazmak için standart bir yol sağlar. test paketiyle şunları yapabilirsiniz:
    * Tek tek testler veya test grupları yazmak.
    * Testlerin yalnızca belirli ortamlarda çalışmasını kısıtlamak için `@TestOn` açıklamasını (annotation) kullanmak.
    * Eşzamansız (asynchronous) testleri, eşzamanlı testler yazar gibi yazmak.
    * Testleri `@Tag` açıklamasıyla etiketlemek. Örneğin, bazı testler için özel bir yapılandırma
      oluşturmak veya bazı testleri tamamlanması daha fazla zaman gerektiren testler olarak belirlemek için bir etiket tanımlayın.
    * Etiketli testleri birden çok dosyada veya bir paketin tamamında yapılandırmak için
      bir `dart_test.yaml` dosyası oluşturmak.


* [package:mockito](https://pub.dev/packages/mockito)<br>
  Sabit senaryolarda kullanılmak üzere kolayca yapılandırılabilen
  [sahte nesneler (mock objects)](https://en.wikipedia.org/wiki/Mock_object)
  oluşturmanın bir yolunu sağlar ve test edilen sistemin sahte nesneyle
  beklenen biçimlerde etkileşime girdiğini doğrulamanıza olanak tanır.
  Hem package:test hem de package:mockito kullanan bir örnek için,
  [mockito paketindeki](https://github.com/dart-lang/mockito)
  [Uluslararası Uzay İstasyonu API kütüphanesi ve birim testlerine](https://github.com/dart-lang/mockito/tree/master/example/iss)
  bakın.

### Flutter ile test yazma

Flutter uygulamalarını test etme hakkında daha fazla bilgi edinmek için aşağıdaki kaynakları kullanın:

* [Flutter Uygulamalarını Test Etme](https://docs.flutter.dev/testing)<br>
  Bir Flutter uygulamasında birim, widget veya entegrasyon testlerinin nasıl yapılacağı.
* [flutter_test](https://api.flutter.dev/flutter/flutter_test/flutter_test-library.html)<br>
  package:test üzerine kurulu bir Flutter test kütüphanesi.
* [flutter_driver](https://api.flutter.dev/flutter/flutter_driver/flutter_driver-library.html)<br>
  Flutter uygulamalarını gerçek cihazlarda ve emülatörlerde
  (ayrı bir süreçte) test etmek için bir test kütüphanesi.
* [flutter_gallery](https://github.com/flutter/gallery)<br>
  Flutter galeri örneğinin kaynak kodu ve testleri.
* [flutter/dev/manual_tests](https://github.com/flutter/flutter/tree/master/dev/manual_tests)<br>
  Flutter SDK'sındaki çok sayıda test örneği.

### Diğer araçlar ve kaynaklar

Dart uygulamalarını geliştirirken ve hata ayıklarken
aşağıdaki kaynaklar da işinize yarayabilir.

#### IDE

Hata ayıklama söz konusu olduğunda, ilk savunma hattınız IDE'nizdir.
Dart eklentileri (plugin), [yaygın olarak kullanılan pek çok IDE](https://dart.dev/tools#editors) için mevcuttur.

#### Dart DevTools

Dart DevTools, Dart ve Flutter için bir performans araçları paketidir.
Ayrıntılar için
[Dart DevTools belgelerine](https://dart.dev/tools/dart-devtools) bakın.

#### Sürekli entegrasyon (Continuous integration)

Her işlemeden (commit) sonra projenizi derlemek ve testlerini çalıştırmak için
sürekli entegrasyon (CI) kullanmayı düşünün. GitHub için iki CI hizmeti
[GitHub Actions](https://github.com/features/actions) ve
[AppVeyor](https://www.appveyor.com/) hizmetleridir.

GitHub Actions hakkında daha fazla bilgi edinin:

* Dart ekibinin sağladığı pek çok paket GitHub Actions kullanır.
  Bir örnek için markdown paketinin deposundaki
  [`markdown.yaml`](https://github.com/dart-lang/tools/blob/main/.github/workflows/markdown.yaml) dosyasına bakın.
  Bu deponun Travis CI'dan GitHub Actions'a nasıl geçtiğini görmek için
  [PR #353](https://github.com/dart-lang/markdown/pull/353) sayfasına göz atın.

---

## 34. Dart Web Uygulamalarında Hata Ayıklama

> **Kaynak:** <https://dart.dev/web/debugging>

Dart web uygulamanızda nasıl hata ayıklayacağınızı öğrenin.

Dart web uygulamalarında [Dart IDE'nizi](https://dart.dev/tools#editors), [Dart DevTools'u](https://dart.dev/tools/dart-devtools)
ve [Chrome DevTools](https://developer.chrome.com/docs/devtools/) gibi tarayıcı araçlarını kullanarak hata ayıklayabilirsiniz.

* **Uygulama mantığı ve durumu:** `.dart` dosyalarında kesme noktaları (breakpoint) koymak,
  değişkenleri incelemek ve Dart ifadelerini değerlendirmek için IDE'nizin yerleşik hata ayıklayıcısını (debugger)
  veya Dart DevTools'u kullanın.
* **DOM, CSS ve ağ etkinliği:** [Chrome DevTools](https://developer.chrome.com/docs/devtools/)
  gibi tarayıcı geliştirici araçlarını kullanın.

### IDE'de hata ayıklama

Geliştirme sırasında bir Dart web uygulamasında hata ayıklamanın en hızlı yolu,
VS Code veya IntelliJ IDEA gibi [Dart destekli bir IDE](https://dart.dev/tools#editors) kullanmaktır.
Projenizi açın, düzenleyici kenar boşluğunda kesme noktaları koyun ve bir hata ayıklama
oturumu başlatın.
Düzenleyici uygulamanızı `dartdevc` ile derler, Chrome'u başlatır ve hata ayıklayıcıyı
otomatik olarak bağlar.

Kaynak eşlemeli (source-mapped) Dart dosyalarını istediğiniz an doğrudan Chrome DevTools'ta incelemek için
<kbd>Control</kbd>+<kbd>Shift</kbd>+<kbd>I</kbd> tuşlarına basın
(macOS'ta <kbd>Command</kbd>+<kbd>Option</kbd>+<kbd>I</kbd>).
Chrome, derlenmiş JavaScript veya WebAssembly yerine özgün `.dart` kaynak dosyalarınızı göstermek için
[kaynak eşlemelerini (source maps)](https://developer.chrome.com/docs/devtools/javascript/source-maps/) kullanır.

### Dart DevTools ile komut satırından hata ayıklama

En son [Dart SDK](https://dart.dev/get-dart) ve
[Google Chrome](https://www.google.com/chrome) ile komut satırından hata ayıklamak için,
[`webdev`](https://dart.dev/tools/webdev) CLI aracını [`dart pub global`](https://dart.dev/tools/pub/cmd/pub-global) ile
genel olarak etkinleştirin:

```console
$ dart pub global activate webdev
```

> [!NOTE]
> Dart SDK'yı her güncellediğinizde, `webdev` aracının etkin SDK sürümünüzle eşleşmesi için
> `dart pub global activate webdev` komutunu yeniden çalıştırın.

![Kaynak kodu ve kesme noktalarını gösteren Dart DevTools hata ayıklayıcısı](https://dart.dev/assets/img/dart-devtools-screenshot.png)

1. [Dart web uygulamanızın](https://dart.dev/web) kök dizininde paket bağımlılıklarını getirin:

   ```console
   $ dart pub get
   ```

1. Geliştirme sunucusunu hata ayıklama modunda başlatın (dosya değişikliklerinde hot restart
   yapmak için isteğe bağlı olarak `--auto restart` ekleyin):

   * **Chrome'un yeni bir hata ayıklama örneğini başlatın:**

     ```console
     $ webdev serve --debug --auto restart
     ```

   * **Mevcut bir Chrome penceresini kullanın**
     ([Dart Debug Extension](https://chromewebstore.google.com/detail/dart-debug-extension/eljbmlghnomdjgdjmbdekegdkbabckhm) gerektirir):

     ```console
     $ webdev serve --debug-extension --auto restart
     ```

1. Chrome'da zaten açık değilse `http://localhost:8080` adresini açın.

1. **Dart DevTools**'u açın:

   * `--debug` ile <kbd>Alt</kbd>+<kbd>D</kbd> tuşlarına basın
     (macOS'ta <kbd>Option</kbd>+<kbd>D</kbd>).
   * `--debug-extension` ile Chrome araç çubuğundaki Dart simgesine
     ![Dart logosu](https://dart.dev/assets/img/logo/dart-64.png)
     tıklayın.

1. **Debugger** sekmesinde, kesme noktası koymak için `.dart` dosyanızdaki bir satır numarasına tıklayın,
   ardından uygulamanızda o kod yolunu tetikleyin.
   Yürütme durduğunda, **Variables** bölmesinde değişkenleri inceleyin ve
   **Step In**, **Step Over** ve **Step Out** ile kodda adım adım ilerleyin.

   > [!NOTE]
   > Dart DevTools varsayılan olarak SDK uygulama koduna adım atmayı atlar
   > (örneğin `print()` içine adım atmak, uygulamanızdaki sonraki satıra ilerler).

1. `stdout`, `stderr` ve sistem olaylarını incelemek için **Logging** görünümünü açın.

### Web testlerini çalıştırma ve kapsam (coverage) toplama

Tarayıcı birim testlerini çalıştırmak için [`dart test`](https://dart.dev/tools/dart-test) komutuna
`-p` (`--platform`) geçirin:

```console
$ dart test -p chrome
```

Firefox (`-p firefox`) veya Safari'yi (`-p safari`) de hedefleyebilirsiniz.

Testleriniz çalışmadan önce tarayıcı DevTools'u açıp kesme noktaları koyabilmeniz için
yüklemeden sonra yürütmeyi duraklatmak üzere `--pause-after-load` geçirin:

```console
$ dart test -p chrome --pause-after-load
```

Chrome'da JavaScript (`dart2js`) web testleri için kod kapsamını (coverage) toplamak üzere
`test_with_coverage` komutuna `-p chrome` geçirin
([`package:coverage`](https://pub.dev/packages/coverage) 1.16.0 veya üzeri gerektirir):

```console
$ dart run coverage:test_with_coverage -p chrome
```

> [!NOTE]
> Chrome kapsamı V8 JavaScript kapsamını kullanır ve WebAssembly
> (`--compiler dart2wasm`) testlerini desteklemez.

### Üretim kodunda hata ayıklama

Chrome, Edge, Firefox ve Safari, hem JavaScript (`.js.map`) hem de WebAssembly (`.wasm.map`)
üretim derlemeleri için kaynak eşlemelerini destekler.

> [!TIP]
> Mümkün olduğunda üretim kodu yerine geliştirme derlemelerinde (`webdev serve --debug`) hata ayıklayın;
> çünkü optimizasyonlar fonksiyonları satır içine alır (inline) ve sembolleri küçültür (minify).

[`dart compile wasm`](https://dart.dev/tools/dart-compile#wasm) ile WebAssembly'ye derlerken,
derleyici `<name>.wasm` dosyasının yanına bir `<name>.wasm.map` kaynak eşlemesi üretir ve
varsayılan olarak statik sembol adlarını `.wasm` ikilisinden çıkarır (ayrıca `-O2` ve üzerinde
çalışma zamanı tip adlarını küçültür).
Tarayıcı DevTools yığın izlerinde (stack trace) ve alev grafiklerinde (flamechart) okunabilir statik sembol adlarını korumak için
`--no-strip-wasm` geçirin:

```console
$ dart compile wasm -O2 --no-strip-wasm web/main.dart -o build/main.wasm
```

Tarayıcının Dart kaynak dosyalarını çözümleyebilmesi için web sunucunuzun, üretilen `.js.map` veya `.wasm.map` dosyasını
derlenmiş çıktının yanında sunduğundan emin olun.

Hangi tarayıcıyı kullanırsanız kullanın, en azından yakalanmamış istisnalarda (uncaught exception) duraklatmayı etkinleştirin.
Kullanıcı kodunu `try`-`catch` bloklarına saran `dart:async` gibi çatılarda (framework),
yakalanan hataları görünür kılmak için tüm istisnalarda duraklatmayı etkinleştirin.

#### Chrome

1. [Chrome DevTools](https://developer.chrome.com/docs/devtools/)'u açın.
1. [Önceden işlenmiş kodu kaynak koda eşleme](https://developer.chrome.com/docs/devtools/javascript/source-maps/)
   bölümünde açıklandığı gibi, kaynak eşlemelerinin etkin olduğunu doğrulayın (varsayılan olarak açıktır).
1. [Kodunuzu kesme noktalarıyla duraklatma](https://developer.chrome.com/docs/devtools/javascript/breakpoints/)
   bölümünde açıklandığı gibi, tüm istisnalarda veya yakalanmayan istisnalarda duraklatmayı etkinleştirin.
1. Uygulamanızı yeniden yükleyin.

#### Edge

1. [Microsoft Edge DevTools](https://learn.microsoft.com/en-us/microsoft-edge/devtools/landing/)'u açın (<kbd>F12</kbd>).
1. **Sources** aracında **Breakpoints** bölmesini açın ve
   [Kodunuzu kesme noktalarıyla duraklatma](https://learn.microsoft.com/en-us/microsoft-edge/devtools/javascript/breakpoints#exception-breakpoints)
   bölümünde açıklandığı gibi **Pause on uncaught exceptions** (veya **Pause on caught exceptions**) seçeneğini etkinleştirin.
1. Kaynak eşlemeli `.dart` dosyalarını **Sources** aracında incelemek için uygulamanızı yeniden yükleyin.

#### Firefox

1. [**Firefox Web Developer Tools**](https://firefox-source-docs.mozilla.org/devtools-user/index.html)'u açın.
1. **Pause on exceptions** seçeneğini etkinleştirin:

   ![Firefox hata ayıklayıcısında Pause on exceptions seçeneğini etkinleştirme](https://dart.dev/assets/img/ff-debug.png)

1. Kaynak eşlemeli dosyaları **Debugger** sekmesinde görüntülemek için uygulamanızı yeniden yükleyin.

#### Safari

1. [Web Inspector'ı etkinleştirme](https://webkit.org/web-inspector/enabling-web-inspector/)
   bölümünde açıklandığı gibi **Develop** menüsünü açın.
1. Tüm istisnalarda veya yakalanmayan istisnalarda kesme noktalarını etkinleştirin; bkz.
   [Safari Developer Help](https://support.apple.com/guide/safari-developer/welcome/mac) içindeki
   [JavaScript kesme noktası ekleme](https://support.apple.com/guide/safari-developer/add-a-javascript-breakpoint-dev5e4caf347/mac).
1. Uygulamanızı yeniden yükleyin.

### Kaynaklar

* [Dart IDE'leri ve düzenleyicileri](https://dart.dev/tools#editors)
* [Dart DevTools belgeleri](https://dart.dev/tools/dart-devtools)
* [`webdev` aracı belgeleri](https://dart.dev/tools/webdev)
* [pub.dev'deki `webdev` paketi](https://pub.dev/packages/webdev)
