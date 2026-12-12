**DART**

**PACKAGES VE PUB**

Resmî Dokümantasyondan Türkçe Çeviri ve Açıklamalı Ders Kaynağı

How to use packages • Creating packages • Publishing • Pub reference

**Mobil Programlama / Dart**

*Teknik terimler, kodlar, komutlar ve dosya adları kaynak biçiminde korunmuştur.*

21 Kasım 2026

# Çeviri ve kaynak hakkında

Bu doküman, Dart’ın resmî web dokümantasyonunda verilen ve aşağıda kaynakça bağlantıları listelenen “Packages” ve “Pub” başlıklarının Türkçe çeviri çalışmasıdır. Başlıkların sırası ve kaynak sayfalardaki bölüm yapısı izlenmiştir. Açıklama metinleri Türkçeye çevrilmiş; Dart kodu, YAML, shell/terminal komutları, API adları, dosya adları, package isimleri, URL’ler ve sürüm ifadeleri kaynakta göründükleri biçimde bırakılmıştır.

> **Görsel sadakati hakkında**
>
> Kaynak sayfalardaki ekran görüntüsü ve raster görsellerin tüm dosyaları bu çalışma ortamında doğrudan elde edilemedi. Bu nedenle metin içinde açıklanan dosya ağacı ve akış ilişkileri, kaynak görsellerin bilgi içeriğini koruyan yeniden çizilmiş şemalarla gösterilmiştir. Bu şemalar orijinal ekran görüntüsü değildir; kaynak görsellerin birebir piksel kopyası olarak sunulmaz.

> **Lisans ve atıf**
>
> Dart dokümantasyonu, aksi ayrıca belirtilmedikçe CC BY 4.0 lisansıyla yayımlanır. Dart dokümantasyonundaki kod örnekleri için 3-Clause BSD License notu bulunur. Bu çeviri, Dart/Google tarafından hazırlanmış veya onaylanmış resmî bir Türkçe sürüm değildir. Kaynak metinlerin sahibi olan Dart dokümantasyonuna atıf yapılmıştır; lisans koşulları ve her sayfadaki özel bildirimler için kaynak sayfaları esas alınmalıdır.

*Eğitim amacı beyanı: Bu çalışma, Mobil Programlama / Dart dersi kapsamında eğitim ve öğretim amacıyla hazırlanmıştır. Ticari ürünleştirme amacı taşımaz.*

Sürüm notu: Kaynaklar 21 Kasım 2026 tarihinde erişilen dart.dev sayfalarıdır. Dart SDK ve pub.dev davranışları zaman içinde değişebileceğinden, üretim ortamında kullanılacak bilgiler için ilgili güncel resmî sayfa kontrol edilmelidir.

# İçindekiler

**BÖLÜM I — Packages**

- 1\. How to use packages

- 2\. Creating packages

- 3\. Packaging and distributing Dart CLI tools

- 4\. Publishing packages

- 5\. Data-driven fixes

- 6\. Writing package pages

- 7\. Pub workspaces (monorepo support)

- 8\. Hooks

- 9\. Ship skills with packages

- 10\. Commonly used packages

- 11\. Dart team packages

**BÖLÜM II — Packages reference**

- 12\. Package dependencies

- 13\. Package layout conventions

- 14\. Configuring pub environment variables

- 15\. The pubspec file

- 16\. Troubleshooting pub

- 17\. Verified publishers

- 18\. Security advisories

- 19\. Package versioning

- 20\. Custom package repositories

# 1. How to use packages

*Pub, Dart package’larını yönetmek için kullanılan araçtır.*

Dart ekosistemi, library ve tool gibi paylaşılan yazılımları yönetmek için packages kullanır. Dart package edinmek için pub package manager kullanılır. Herkese açık package’lar pub.dev üzerinden bulunabilir; ayrıca package’lar yerel dosya sisteminden veya Git repository gibi başka kaynaklardan yüklenebilir. Package hangi kaynaktan gelirse gelsin pub, version dependencies yönetimini üstlenir ve birbiriyle ve kullanılan SDK sürümüyle uyumlu package sürümlerini bulmaya çalışır.

Dart desteği bulunan IDE’lerin çoğu; package oluşturma, indirme, güncelleme ve yayımlama işlemlerini pub ile yapmayı kolaylaştırır. Bu işlemler komut satırından da `dart pub` kullanılarak yürütülebilir.

En azından bir Dart package, bir pubspec file içeren dizindir. Pubspec, package metadata bilgilerini taşır. Package ayrıca dependencies, Dart libraries, apps, resources, tests, images ve examples içerebilir.

## Bir package kullanmak için temel adımlar

> 1\. Bir pubspec oluşturun. Bu dosyanın adı `pubspec.yaml` olur; package dependencies listesini ve version gibi diğer metadata bilgilerini içerir.
>
> 2\. `dart pub get` komutunu kullanarak package dependencies öğelerini indirin ve çözümleyin.
>
> 3\. Dart kodunuz package içindeki bir library’ye bağlıysa o library’yi import edin.

## Creating a pubspec

Pubspec, uygulamanızın en üst dizininde bulunan `pubspec.yaml` adlı dosyadır. En basit pubspec yalnızca package adını içerir:

``` yaml
name: my_app
```

Aşağıdaki örnek, pub.dev üzerinde barındırılan `intl` ve `path` package’larına dependency tanımlar:

``` yaml
name: my_app

dependencies:
  intl: ^0.20.3
  path: ^1.9.1
```

`pubspec.yaml` dosyasını elle düzenlemek yerine `dart pub add` komutunu kullanabilirsiniz. Aşağıdaki komut `vector_math` dependency’sini ekler:

``` bash
$ dart pub add vector_math
Resolving dependencies...
+ vector_math 2.1.3
Downloading vector_math 2.1.3...
Changed 1 dependency!
```

Pubspec oluşturma hakkında ayrıntılar için bu dokümanın “The pubspec file” bölümüne ve kullanmak istediğiniz package’ın kendi dokümantasyonuna bakın.

## Getting packages

Bir pubspec oluşturduktan sonra uygulamanızın en üst dizininden `dart pub get` komutunu çalıştırın. Bu işleme “getting the dependencies” denir.

``` bash
$ cd <path-to-my_app>
$ dart pub get
```

`dart pub get`, uygulamanızın hangi package’lara bağlı olduğunu belirler ve bunları merkezi system cache içine yerleştirir. Uygulama yayımlanmış bir package kullanıyorsa pub package’ı pub.dev sitesinden indirir. Bir Git dependency için Git repository clone edilir. Transitive dependencies de bu işleme dahildir. Örneğin `web` package’ı `test` package’ına bağlıysa pub hem `web` hem `test` package’ını edinir.

Pub, `.dart_tool/` dizininin altında `package_config.json` dosyasını oluşturur. Bu dosya, uygulamanızın dependency olarak kullandığı her package adını system cache içindeki karşılık gelen package konumuyla eşleştirir.

## Importing libraries from packages

Package library’lerini import etmek için `package:` URI kullanılır. Örneğin `web` ve `intl` package’larından library import etmek:

``` dart
import 'package:web/web.dart' as web;
import 'package:intl/intl.dart' as intl;
```

Kendi package’ınızın içindeki library dosyalarını import etme kuralları dosyaların konumuna bağlıdır. Her iki dosya da `lib` içinde veya her ikisi de `lib` dışında ise relative path kullanılabilir. Import edilen dosya `lib` içindeyken import eden dosya `lib` dışındaysa `package:` URI kullanın.

## Upgrading a dependency

Bir dependency ilk kez edinildiğinde pub, diğer dependencies ile uyumlu olan en yeni sürümü indirir ve `pubspec.lock` adında bir lockfile oluşturarak package’ı bu sürüme kilitler. Lockfile, hem immediate hem de transitive dependencies için kullanılan belirli sürümleri listeler.

Projeniz bir application package ise `pubspec.lock` dosyasını source control sistemine ekleyin. Böylece uygulama üzerinde çalışan herkes aynı dependency sürümlerini kullanır ve deploy edilen uygulama da aynı kod sürümleriyle oluşturulur.

``` bash
$ dart pub upgrade
```

`dart pub upgrade`, lockfile dosyasını yeniden oluşturarak dependencies için mevcut en yeni sürümleri kullanır. Yalnızca tek bir dependency’yi güncellemek isterseniz package adını komuta ekleyin:

``` bash
$ dart pub upgrade transmogrify
```

Bu komut `transmogrify` package’ını en yeni uyumlu sürüme yükseltir ve diğer dependencies sürümlerini değiştirmemeye çalışır. Pubspec içindeki version constraints birbiriyle çakıştığı için her package her zaman en son sürümüne yükseltilemeyebilir. Pubspec düzenlemesi gerektiren eski package’ları belirlemek için `dart pub outdated` komutunu kullanın.

## Get dependencies for production

Bazı durumlarda `dart pub get`, `pubspec.lock` içinde kilitlenmiş package sürümlerinin aynısını edinmeyebilir. Bu durum şu koşullarda ortaya çıkabilir:

- `pubspec.lock` en son güncellendikten sonra `pubspec.yaml` dosyasına yeni dependencies eklenmiş veya dependencies kaldırılmışsa.

- Lockfile içinde belirtilen sürüm package repository’de artık bulunmuyorsa.

- Farklı bir Dart SDK sürümüne geçilmiş ve bazı package’lar yeni SDK sürümüyle uyumsuz hâle gelmişse.

Bu durumlarda `dart pub get`, çözümleme yapılabilmesi için gerekli sayıda kilitli dependency sürümünün kilidini açar ve mevcut `pubspec.lock` dosyasına kıyasla değişen dependencies hakkında bilgi verir. Örneğin `retry: ^3.0.0` dependency’si eklendikten sonra:

``` bash
$ dart pub get
Resolving dependencies... (1.0s)
Downloading packages...
+ retry 3.1.2
```

Pub, `pubspec.lock` içindeki SDK sürümünün, dependency listesinin ve package içerik hash değerlerinin geçerliliğini de kontrol eder. Yayımlanmış package sürümünün content hash değeri lockfile içindeki hash ile uyuşmuyorsa uyarı verir ve lockfile içindeki değeri günceller. Bu, sunucudaki içeriğin lockfile oluşturulduktan sonra değiştiğini veya lockfile dosyasının bozulduğunu gösterebilir.

``` bash
$ dart pub get
Resolving dependencies...
Downloading packages...
~ retry 3.1.2 (was 3.1.2)
The existing content-hash from pubspec.lock doesn't match contents for:
* retry-3.1.2 from "https://pub.dev"
The content-hashes in pubspec.lock has been updated.
Changed 1 dependency!
```

> **Production için lockfile kontrolü**
>
> Projeyi production ortamına deploy ederken dependencies edinmek için `dart pub get --enforce-lockfile` kullanın. Bu seçenek, çözümlemenin lockfile ile tutarlı olmasını zorunlu kılar; lockfile ile uyuşmayan bir sonuçla deploy işlemine devam edilmesini engeller.

## More information

Pub hakkında daha fazla bilgi için Dart dokümantasyonundaki How to guides, Reference, Pub subcommands ve Troubleshooting bölümlerini kullanın. İlgili komutlara `dart pub add`, `cache`, `deps`, `downgrade`, `get`, `global`, `login`, `logout`, `outdated`, `publish`, `remove`, `token` ve `upgrade` dahildir.

# 2. Creating packages

*Dart package oluşturma, düzenleme, platformlara göre library seçme ve dağıtma.*

Dart ekosistemi, library ve tool gibi yazılımları paylaşmak için packages kullanır. Bu bölüm, standart ve paylaşılabilir bir package oluşturma sürecini ele alır.

## Creating a new package

Bir package için başlangıç dizinini ve temel yapıyı oluşturmak üzere `dart create` komutunu ve `package` template’ini kullanın:

``` bash
$ dart create -t package <PACKAGE_NAME>
```

Kullanılabilir template’ler ve `-t` flag’inin kullanımı için `dart create` dokümantasyonuna bakın.

## What makes a package

Bir library için en azından `pubspec.yaml` dosyası ve `lib` dizini gerekir. Library package için kullanılan pubspec, application package için kullanılan pubspec ile aynıdır; package’ın library olduğunu belirten ayrı bir işaret yoktur. Library kodu `lib` dizini altında bulunur ve diğer package’lar tarafından görülebilir.

`lib` altında ihtiyaç duyduğunuz hiyerarşiyi kurabilirsiniz. Geleneksel olarak implementation code `lib/src` altında tutulur. `lib/src` altındaki kod private kabul edilir; diğer package’ların `src/...` dosyalarını doğrudan import etmesi beklenmez. `lib/src` içindeki API’leri public yapmak için bu dosyaları doğrudan `lib` altında bulunan bir dosyadan `export` edebilirsiniz.

> my_package/  
>   pubspec.yaml  
>   lib/  
>     my_package.dart  
>     src/  
>       implementation.dart

*En basit yapı: package kökünde pubspec ve public library için lib dizini bulunur.*

## Organizing a package

Package’lar küçük, bağımsız library’ler (mini libraries) biçiminde tasarlandığında bakımı, genişletilmesi ve test edilmesi daha kolay olur. Çoğu durumda her class kendi mini library’sinde bulunmalıdır; yalnızca birbiriyle sıkı biçimde ilişkili iki class için birlikte tutulmaları düşünülebilir.

> **part directive hakkında**
>
> `part` directive, bir library’yi birden fazla Dart dosyasına ayırmaya izin verir. Part dosyaları özellikle generated code’u bir library’ye dahil etmek için kullanılabilse de Dart team bu yaklaşımı önermemektedir. Bunun yerine küçük library’ler oluşturulması önerilir.

`lib` altında, package adını taşıyan bir “main” library file oluşturun: `lib/\<package-name\>.dart`. Bu dosya bütün public API’leri export eder. Böylece kullanıcılar tek bir dosyayı import ederek library’nin tüm işlevlerine erişebilir. `lib` dizini, `src` dışında kalan ve ayrı ayrı import edilebilen başka library’ler de içerebilir.

Örneğin ana library platformlar arasında çalışabilirken `dart:io` veya `dart:js_interop` kullanan ayrı library’ler sunabilir. Bazı package’larda ana library yerine prefix ile import edilmesi beklenen bağımsız mini library’ler bulunur.

Dart dokümantasyonundaki örneklerden biri `shelf` package’ıdır. `shelf`, Dart ile web server oluşturmayı kolaylaştırır. Bu package, ana API’yi ve `dart:io` `HttpRequest` nesnelerini işleyen `shelf_io` adapter’ını ayrı library’lerde sunar. Ana kütüphane ile platform adapter’larını ayırmak, farklı platformlarda kullanılabilecek API’leri daha net tutar.

## Importing library files

Başka bir package içindeki library dosyasını import ederken dosyanın URI’sini belirtmek için `package:` directive kullanın:

``` dart
import 'package:utilities/utilities.dart';
```

Kendi package’ınızın içindeki library dosyasını import ederken iki dosya da `lib` içinde veya ikisi de `lib` dışındaysa relative path kullanın. Import edilen dosya `lib` içindeyken import eden dosya `lib` dışındaysa `package:` URI kullanın.

| **Dosya konumları**                                             | **Kullanılacak import yaklaşımı** |
|-----------------------------------------------------------------|-----------------------------------|
| İki dosya da `lib` içinde                                     | Relative path                     |
| İki dosya da `lib` dışında                                    | Relative path                     |
| Import edilen dosya `lib` içinde; import eden `lib` dışında | `package:` URI                  |

**Import ilişkisini gösteren temsili örnek**

``` dart
// lib/bar/b.dart içinden lib/foo/a.dart
import '../foo/a.dart';

// web/main.dart içinden lib/foo/a.dart
import 'package:my_package/foo/a.dart';
```

## Conditionally importing and exporting library files

Library’niz birden fazla platformu destekliyorsa koşullu import veya export kullanmanız gerekebilir. Yaygın örneklerden biri hem web hem de native platformlarda desteklenen bir library’dir. Koşullu import/export için `dart:\*` library’lerinin mevcut olup olmadığını kontrol edin.

``` text
export 'hw_none.dart'
    if (dart.library.io) 'hw_io.dart'
    if (dart.library.js_interop) 'hw_web.dart';
```

Bu yapıda varsayılan olarak `hw_none.dart` kullanılır. Ortam `dart:io` library’sini destekliyorsa `hw_io.dart`; `dart:js_interop` destekliyorsa `hw_web.dart` seçilir. Koşullu dosyalar aynı public API’yi sağlamalıdır; böylece uygulama hangi platformda çalışırsa çalışsın aynı library adını import edebilir.

**Koşullu dosyaların sunduğu API’nin eşleşmesi gerekir**

``` dart
// lib/src/hw_io.dart
import 'dart:io';

void alarm([String? text]) => stderr.writeln(text ?? 'alarm');
String get message => 'IO platform';

// lib/src/hw_none.dart
void alarm([String? text]) => throw UnsupportedError('hw_none alarm');
String get message => throw UnsupportedError('hw_none message');
```

``` dart
import 'package:hw_mp/hw_mp.dart';

void main() {
  print(message);
}
```

## Providing additional files

İyi tasarlanmış bir package test edilmesi kolay olacak şekilde düzenlenir. Test kodunu package kökündeki `test` dizinine yerleştirmeniz ve `test` package’ını kullanmanız önerilir.

- Kullanıcıların doğrudan çalıştıracağı public command-line tools için `bin` dizinini kullanın.

- Bir tool’un `dart pub global activate` ile etkinleştirilmesini sağlayın. Pubspec içindeki `executables` bölümü, kullanıcının `dart pub global run` yazmadan executable adını doğrudan çalıştırmasına izin verir.

- Library’nin nasıl kullanılacağını gösteren örnekleri package kökündeki `example` dizinine ekleyin.

- Yalnızca development sırasında kullanılan ve public olmayan tools veya executables dosyalarını `tool` dizinine koyun.

- Yayımlama için gerekli `README.md` ve `CHANGELOG.md` gibi dosyalar için Publishing packages ve Package layout conventions bölümlerini izleyin.

## Documenting a library

Library’nin public API’sini açıklamak için `///` biçimindeki documentation comments kullanın. `dart doc` aracı bu açıklamalardan API documentation üretir. Library’nin tüm dosyalarına ait açıklamaların nasıl ilişkilendirileceği gibi ayrıntılar için Dart documentation comments rehberini izleyin.

``` dart
/// A utility library for transforming values.
library my_package;

/// Converts [input] to its normalized representation.
String normalize(String input) => input.trim();
```

## Distributing an open source library

Open source library’nizi Dart geliştiricilerinin kullanabilmesi için pub.dev üzerinde yayımlayabilirsiniz. Yayımlamadan önce package layout, `pubspec.yaml`, README, CHANGELOG, LICENSE ve testlerinizi kontrol edin. `dart pub publish --dry-run` ile yayımlanacak dosyaları ve uyarıları kontrol edin; ardından `dart pub publish` komutuyla yayımlayın. Pub.dev, package için API documentation oluşturabilir ve package sayfasında README, sürüm ve platform bilgilerini gösterebilir.

# 3. Packaging and distributing Dart CLI tools

*Dart command-line applications için paketleme, AOT compilation ve dağıtım.*

> **Sürüm notu**
>
> Dart 3.10, `dart install` ve stable build hooks desteğini tanıttı. Dart 3.9, CLI uygulamalarını derlemek için `dart build cli` komutunu tanıttı.

Dart CLI tool’ları bağımsız uygulama olarak geliştirilebilir ve Pub üzerinden dağıtılabilir. CLI uygulamasının entrypoint dosyaları package içindeki `bin/` dizinine yerleştirilir. Kullanıcının doğrudan çalıştırabileceği executable adları `pubspec.yaml` dosyasındaki `executables` alanında tanımlanabilir.

## CLI executable oluşturma ve çalıştırma

**pubspec.yaml**

``` yaml
name: my_tool
version: 1.0.0
executables:
  my_tool:
```

**Örnek entrypoint dosyası**

``` text
bin/my_tool.dart
```

`dart build cli`, CLI uygulamasını AOT (Ahead-of-Time) biçiminde derler. `dart install`, package bağımlılıklarını çözer, build hooks çalıştırır, executable’ı AOT olarak derler ve uygulama bundle’ı içine yerleştirir.

``` bash
$ dart build cli
```

``` bash
$ dart install my_package
```

## Platform.resolvedExecutable behavior in AOT

Legacy `dart pub global activate` yaklaşımında uygulama Dart JIT VM içinde çalışıyordu ve `Platform.resolvedExecutable` doğrudan `\<dart-sdk\>/bin/dart` dosyasını gösteriyordu. Birçok eski package, SDK library konumunu bu yola göre hesaplıyordu. `dart install` ve `dart compile exe` altında ise `Platform.resolvedExecutable`, Dart SDK runtime’ını değil derlenmiş uygulamanın executable dosyasını gösterir.

``` dart
// AOT compilation altında güvenli değildir
final sdkDir = path.dirname(path.dirname(Platform.resolvedExecutable));
```

Bu varsayım iki tür soruna yol açabilir:

- SDK lookups başarısız olabilir; çünkü uygulama bundle’ı SDK compiler artifacts dosyalarını içermez.

- `Platform.resolvedExecutable` veya `Platform.executable` yeniden çağrıldığında `dart` executable yerine uygulamanın kendi binary’si başlatılabilir ve subprocess spawning loop oluşabilir.

## Recommended solution: package:cli_util

Hem JIT hem AOT altında host Dart SDK’yı ve `dart` binary konumunu bulmak için `package:cli_util` kullanılması önerilir. Dokümantasyonda `^0.6.0` veya daha yeni sürüm önerilir.

``` yaml
dependencies:
  cli_util: ^0.6.0
```

``` dart
import 'dart:io';
import 'package:cli_util/cli_util.dart';

void runTool() {
  // 1. Get the path to the Dart SDK root directory (or null if not found)
  final String? sdk = sdkPath;
  if (sdk != null) {
    print('Found Dart SDK at: $sdk');
  }

  // 2. Get the path to the host `dart` executable for subprocess spawning
  final String? dart = dartExecutable;

  if (dart != null) {
    // Safely spawn a child Dart process
    Process.runSync(dart, ['format', '.']);
  }
}
```

`cli_util`, SDK yolunu bulmak için aktif runtime yolu, `DART_SDK` environment variable, sistem `PATH` (Flutter ile gelen SDK dahil) ve `FLUTTER_ROOT` gibi olası konumları kontrol eder.

## Adding build hooks

CLI tool’unuz native C/C++ library’lerine bağlıysa veya belirli data assets dosyalarını bundle etmesi gerekiyorsa code assets ve build hooks kullanabilirsiniz. `hook/build.dart` dosyasında yazılan script, kullanıcı package’ı kurduğunda Dart SDK’ya native dependencies derletme veya indirtme talimatı verir. `dart install`, bu hooks mekanizmasını destekler; oluşturulan dynamic libraries ve assets, AOT executable ile birlikte application bundle içine yerleştirilir.

## Distribution

Package pub.dev üzerinde yayımlandıktan veya Git repository’ye push edildikten sonra kullanıcılar `dart install` ile global kurulum yapabilir. Komut dependencies çözümler, build hooks çalıştırır, executable’ı AOT derler ve binary’yi `\$DART_DATA_HOME/install/bin` dizinine yerleştirir.

| **Platform** | **Varsayılan install/bin konumu**                                            |
|--------------|------------------------------------------------------------------------------|
| macOS        | \$HOME/Library/Application Support/Dart/install/bin                          |
| Linux        | \$HOME/.local/share/dart/install/bin (veya \$XDG_DATA_HOME/dart/install/bin) |
| Windows      | %LOCALAPPDATA%\Dart\install\bin                                              |

# 4. Publishing packages

*Bir Dart package’ını pub.dev üzerinde yayımlamak ve yayımlama izinlerini yönetmek.*

Pub package manager yalnızca başkalarının package’larını kullanmak için değildir; kendi package’larınızı da paylaşmanızı sağlar. Kullanışlı bir projeniz varsa ve başkalarının kullanmasını istiyorsanız `dart pub publish` komutunu kullanabilirsiniz.

## Remember: Publishing is forever

Yayımlanmış bir package kalıcıdır. Package yayımlandığı anda kullanıcılar ona dependency tanımlayabilir. Kullanıcılar dependency olarak kullanmaya başladıktan sonra package’ı kaldırmak onların projelerini bozabilir. Bu nedenle pub.dev policy, yalnızca çok az sayıdaki özel durumda package unpublish edilmesine izin verir. Yeni sürümler yayımlayabilirsiniz; fakat eski sürümler henüz yükseltme yapamayan kullanıcılar için kullanılabilir kalır. Güncelliğini yitirmiş veya artık bakımı yapılmayan package’ları kaldırmak yerine discontinued olarak işaretleyebilirsiniz.

## Prepare your package for publication

Yayımlamadan önce pubspec format ve package layout conventions kurallarını izleyin. Pub, package’ın Dart ekosistemiyle uyumlu çalışması için yapılabilecek değişiklikleri kontrol eder ve uyarılar verir. Ek olarak şu koşullar yerine getirilmelidir:

- Package içine bir `LICENSE` dosyası ekleyin. Dart ve Flutter team genellikle BSD 3-clause license kullanır; ancak package’ınız için uygun başka bir lisans da seçebilirsiniz.

- Yüklediğiniz her şeyi yeniden dağıtmak için gerekli yasal haklara sahip olduğunuzu doğrulayın.

- Package boyutunu mümkünse gzip sonrasında 100 MB’ın, sıkıştırılmamış durumda 256 MB’ın altında tutun.

- Yayımlanan package’ın dependencies kaynaklarının pub.dev üzerinde bulunabilir olmasına dikkat edin; package yayımlama kısıtlarını kontrol edin.

- pub.dev üzerinde oturum açmak ve package’ı yayımlamak için Google Account kullanın.

## Populate your pub.dev web page

Package sayfasındaki temel içerik `README.md`, `CHANGELOG.md` ve `pubspec.yaml` içindeki metadata bilgilerinden oluşur. README, package’ın ne yaptığını ve nasıl kullanılacağını açıklar. CHANGELOG her sürümdeki önemli değişiklikleri kaydeder. Pubspec; package adı, version, description, repository, issue tracker ve diğer metadata bilgilerini sağlar.

## Create a verified publisher

Verified publisher, bir package’ın belirli bir domain ile ilişkili kuruluş tarafından yayımlandığını doğrulamak için kullanılır. Publisher oluşturma adımları:

> 1\. pub.dev sitesine gidin ve Google Account ile oturum açın.
>
> 2\. Sağ üstteki user menu üzerinden \*\*Create Publisher\*\* seçeneğini seçin.
>
> 3\. Publisher ile ilişkilendirmek istediğiniz domain adını girin (örneğin `dart.dev`).
>
> 4\. \*\*Create Publisher\*\* düğmesini seçin ve confirmation dialog içinde \*\*OK\*\* seçeneğini onaylayın.
>
> 5\. İstenirse Google Search Console üzerinden doğrulama adımını tamamlayın. DNS kayıtlarının Search Console tarafından görülmesi birkaç saat sürebilir; işlem bittiğinde pub.dev akışına geri dönün.

> **Kuruluş erişimini koruma**
>
> Kuruluşunuzun diğer üyelerini de verified publisher üyeleri olarak davet etmeniz önerilir. Böylece bir üye erişilebilir olmadığında kuruluş publisher üzerindeki erişimini kaybetmez.

## Publish your package

Yayımlamadan önce `dart pub publish --dry-run` komutuyla yayımlama işlemini test edin. Dry run, pubspec ve package layout uygunluğunu doğrular ve yayımlanması planlanan bütün dosyaları gösterir.

``` bash
$ dart pub publish --dry-run
```

``` text
Publishing transmogrify 1.0.0
    .gitignore
    CHANGELOG.md
    README.md
    lib
        transmogrify.dart
        src
            transmogrifier.dart
            transmogrification.dart
    pubspec.yaml
    test
        transmogrify_test.dart

Package has 0 warnings.
```

Dry run çıktısını gözden geçirdikten ve hataları düzelttikten sonra gerçek yayımlama için `--dry-run` parametresini kaldırın:

``` bash
$ dart pub publish
```

Gerçek yayımlama sırasında pub, pubspec ve package layout kurallarını doğrular, Git durumunu kontrol eder ve commit edilmemiş değişiklikler varsa uyarır. Yayımlanacak dosyaların listesini gösterir ve kullanıcıdan yayımlama onayı ister. Yayımlanan package dosyaları `.pubignore` ve `.gitignore` kurallarına göre belirlenir; gizli veya hariç tutulması gereken dosyaları kontrol edin.

## Detect supported platforms

pub.dev, package’ın desteklediği platformları algılayıp package sayfasında gösterir. Kullanıcılar aramalarını platforma göre filtreleyebilir. Gösterilen platform listesini değiştirmek için `pubspec.yaml` dosyasındaki `platforms` alanını kullanın.

## Automate publishing

Package’ın ilk sürümünü yayımladıktan sonra GitHub Actions veya Google Cloud service accounts aracılığıyla automated publishing yapılandırabilirsiniz. Ayrıntılar için Dart dokümantasyonundaki Automated publishing of packages to pub.dev rehberine bakın.

## Publish prerelease versions

Package’ın bir sonraki major sürümünü geliştirirken, beta tester’lardan geri bildirim alırken veya package henüz kararlı olmayan Dart/Flutter SDK sürümüne bağlıyken prerelease yayımlamak yararlı olabilir. Prerelease version numaraları `-dev`, `-alpha`, `-beta` veya `-rc` gibi suffix içerir. Sürüm kısıtlarının prerelease kullanımını desteklediğinden emin olun.

## Publish preview versions

Preview version’lar daha sınırlı bir senaryoya yöneliktir. Bunları ancak şu koşulların tümü doğruysa değerlendirin: sonraki stable package sürümü tamamlanmış olmalı; bu sürüm henüz stable olarak yayımlanmamış SDK API veya feature’ına bağlı olmalı; bağlı olunan API’nin kararlı olduğu ve SDK stable olmadan değişmeyeceği bilinmelidir.

**Preview sürümüne bağlı bir pubspec örneği**

``` yaml
name: args
version: 2.0.0
environment:
  sdk: '^3.0.0-417.1.beta'
```

## Manage publishing permissions

### Locate the package publisher

Package verified publisher üzerinden yayımlanmışsa pub.dev package sayfasında publisher domain’i gösterilir. Verified publisher kullanmadan yayımlanan package’larda gizlilik nedeniyle publisher bilgisi açıklanmaz; Publisher alanında “unverified uploader” görünür.

### Manage package uploaders

Package’ın ilk sürümünü yayımlayan kişi, sonraki sürümleri yükleme yetkisine sahip ilk ve tek kişidir. Başka kişilere yetki vermek veya yetkiyi kaldırmak için package admin sayfasını kullanabilir ya da package’ı bir verified publisher’a transfer edebilirsiniz. Verified publisher üyelerinin tamamı package sürümü yükleme yetkisine sahiptir.

### Transfer a package to a publisher

> 1\. Package uploader olarak listelenen Google Account ile pub.dev üzerinde oturum açın.
>
> 2\. Package details sayfasını açın ve \*\*Admin\*\* tab’ına geçin.
>
> 3\. Publisher adını girin ve \*\*Transfer to Publisher\*\* seçeneğini kullanın.

## Manage your package

### Retract a package version

Yayımlanmış bir sürümde ciddi bir sorun varsa version retract edilebilir. Retraction, sürümü tamamen silmek yerine sürümün kullanılmasını engelleyen bir durum bildirir. Sürümün retract edilmesi için sınırlı bir zaman aralığı vardır; pub.dev policy çerçevesinde yedi günlük süre içinde retract/restore işlemleri değerlendirilebilir. Retracted version kullanan bir package, daha yeni uygun sürüme yükseltilmeli veya en yeni non-retracted sürüme düşürülmelidir.

### How to migrate away from a retracted package version

Daha yeni bir sürüm yayımlandıysa `dart pub upgrade \<package\>` komutuyla yükseltin. Daha yeni sürüm yoksa `dart pub downgrade \<package\>` ile constraints’i karşılayan en düşük sürümü seçip ardından `dart pub upgrade \<package\>` ile en yeni compatible ve non-retracted sürüme geçmeyi değerlendirin.

``` bash
$ dart pub upgrade <package>
$ dart pub downgrade <package>
```

### Discontinue a package

Artık önerilmeyen veya bakımı bırakılmış package’ları discontinued olarak işaretleyebilirsiniz. Discontinued durumu kullanıcılara package’ın yeni projelerde önerilmediğini bildirir; package’ın geçmiş sürümleri ve bunlara ilişkin bilgiler korunur.

# 5. Data-driven fixes

*Package API değişiklikleri için kullanıcıların `dart fix` ile kodlarını taşımasına yardımcı olma.*

Package maintainer olarak public API’leri değiştirmek veya deprecate etmek, kullanıcıların mevcut kodunu bozabilir. Kullanıcıların yeni API’ye sorunsuz geçebilmesi için data-driven fixes sağlayabilirsiniz. Bu yöntem, migration kurallarını package içinde tanımlamanızı ve IDE ya da `dart fix` tarafından otomatik uygulanmasını sağlar.

## Add data-driven fixes to your package

Migration verilerini `lib/fix_data.yaml` dosyasına yerleştirin. Tek bir package birden fazla fix tanımlayabilir. Dosyanın en üstünde `version: 1` bulunur; her transform, taşınacak API ve değişikliğin biçimini açıklar.

**lib/fix_data.yaml**

``` yaml
version: 1
transforms:
  - title: 'Rename oldMethod to newMethod'
    date: 2026-09-18
    element:
      uris: ['my_package.dart']
      method: 'oldMethod'
      inClass: 'MyClass'
    changes:
      - kind: 'rename'
        newName: 'newMethod'
```

`date`, değişikliğin tanıtıldığı `YYYY-MM-DD` biçimindeki tarihi belirtir. `uris`, API’yi export eden library URI’lerinin `lib/` dizinine göreli listesidir (örneğin `my_package.dart`). `element` alanı, hangi API öğesinin hedeflendiğini tanımlar; `changes` alanı uygulanacak dönüşümü belirtir.

> **Best practice: API’yi deprecate ederken fix ekleyin**
>
> Bir API’yi deprecate ettiğiniz anda, onu daha sonraki breaking release içinde kaldırmadan önce `fix_data.yaml` içine transform ekleyin. Böylece kullanıcılar eski API henüz derlenebilir durumdayken migration yapabilir.

## Test your fixes

Migration kurallarının beklendiği gibi çalıştığından emin olmak için eşleştirilmiş test files ve golden files hazırlayın. `test_fixes/` dizinine eski API’yi kullanan test kodunu, aynı adın `.expect` uzantılı dosyasına ise migration sonrası beklenen kodu yerleştirin.

``` text
test_fixes/
  example.dart
  example.dart.expect
```

``` bash
$ dart fix test_fixes --compare-to-golden
```

Bu komut, fix’leri test input üzerinde çalıştırır ve çıkan kodu golden file ile karşılaştırır. Çıkış kodu başarılıysa dönüşüm beklendiği gibi çalışmıştır. Transform türleri, koşullar ve code templates için data-driven fixes specification sayfasına bakın.

# 6. Writing package pages

*README ve pub.dev package sayfasının yararlı, bulunabilir ve anlaşılır olması için öneriler.*

Bir package sayfası çoğu kullanıcının package ile ilk karşılaştığı yerdir. Sayfa, package’ın ne yaptığını, hangi platformlarda çalıştığını ve nasıl kullanılacağını kısa sürede anlatmalıdır. README dosyası hem repository içinde hem de pub.dev package sayfasında gösterilir.

## 1. Put a brief description at the top

README’nin başında package’ı tanımlayan kısa bir açıklama bulunmalıdır. Package adı zaten sayfanın başlığında yer aldığı için aynı adı açıklama cümlesinde gereksiz yere tekrar etmeyin. Platform compatibility veya belirli bir sınırlama gibi kullanıcıyı etkileyen uyarıları sayfanın üst kısmında verin. Package durumunu gösteren badge’ler de yararlı olabilir.

## 2. Add visual content

Görseller, GIF’ler ve videolar package’ın nasıl çalıştığını metinden daha hızlı gösterebilir. Özellikle widget veya kullanıcı arayüzü sunan package’larda görsel içeriği README’nin üst kısmına yakın konumlandırın. Görseller için absolute URL kullanın; böylece README nerede yayımlanırsa yayımlansın görsellerin yüklenmesi daha güvenilir olur. Görselleri package repository içinde barındırmak da bir seçenektir.

## 3. Use lists to present important information

Listeler README içindeki önemli bilgileri görünür kılar. Aşağıdaki bilgiler için listeler veya tablolar kullanabilirsiniz:

- Package’ın temel features listesi.

- Parameters, attributes veya properties.

- Olağandışı requirements ve özel setup adımları.

- Package kapsamı dışında kalan functionality.

- Bir sayfanın veya uzun bölümün içeriğinin özeti / table of contents.

### Key features of the package

Package’ın neler yapabildiğini açıkça listeleyin. Bazı kullanıcılar çok belirli bir feature arıyor olabilir; liste, package’ın ihtiyaçlarını karşılayıp karşılamadığını anlamalarını sağlar.

### Parameters, attributes, or properties

Package’ın parametrelerini, configuration seçeneklerini ve properties alanlarını tablo veya liste biçiminde sunun. Adları, kabul edilen değerleri, varsayılanları ve etkilerini açık biçimde yazın.

### Unusual requirements

Package, bütün package’larda bulunmayan ek bir kurulum gerektiriyorsa README içinde bu adımları açıklayın. Örneğin `google_maps_flutter` gibi bir package, Google Maps Platform ile çalışmak için ayrı bir başlangıç yapılandırması gerektirebilir.

### Functionality that is out of scope of your package

Kullanıcıların bekleyebileceği ancak package’ın desteklemediği özellikleri de yazın. Örneğin yalnızca text buttons sağlayan bir package icon buttons sağlamıyorsa veya belirli Android sürümlerini destekliyorsa bu sınırlamalar README’de açıkça belirtilmelidir.

### Contents

Uzun README veya bölüm içinde table of contents kullanmak, kullanıcıların ilgilendikleri örneğe doğrudan gitmesini kolaylaştırır. Özellikle çok sayıda kullanım örneği içeren “Usage” bölümlerinde alt başlıkları açıkça listeleyin.

## 4. Include usage examples

Kullanıcıların package’ı denemeye başlamasını kolaylaştırın. Önce en kısa çalışan örneği ve gerekli dependency ekleme adımlarını verin. Kopyalanıp doğrudan çalıştırılabilen örnekler kullanın. Birden fazla önemli kullanım senaryosu varsa bunları ayrı örnekler hâlinde sunun ve her birinin neyi gösterdiğini açıklayın.

## 5. Use Dart code formatting

Dart kod örneklerinde üç backtick ile birlikte `dart` language identifier kullanın. Bu biçim pub.dev üzerinde Dart syntax highlighting sağlar. Yalnızca üç backtick kullanılırsa kod bloğu düz metin olarak biçimlendirilir.

**README içinde önerilen Markdown code fence**

```` text
```dart
final like = 'this';
```
````

## 6. Mention related terms

Kullanıcılar README içinde Cmd/Ctrl+F ile aradıkları özelliği bulabilir. Bu nedenle package ile ilişkili önemli terms ve yaygın eş anlamlıları README’de anın. Aynı kavram için farklı terimleri kullanıyorsanız bunları tanımlayın ve sayfa boyunca tutarlı biçimde kullanın.

## 7. Tell users where to learn more

Kullanıcıların yardım alabileceği ve daha fazla bilgi edinebileceği yerleri belirtin. Documentation, issue tracker, discussion forum, planned work veya contribution rehberi gibi bağlantıları ekleyin. Desteklenen iletişim kanallarını ve katkı yöntemini açıkça yazın.

## Documentation style

README dışındaki dokümantasyonda da okunabilir başlıklar, açıklayıcı alt text, kısa ve doğrudan cümleler, biçimlendirilmiş code blocks ve anlamlı cross-references kullanın. Dart style guide ve package page checklist rehberlerini dikkate alın. Her öneri her package için aynı ölçüde uygun olmayabilir; package’ın hedef kitlesine göre düzenleme yapın.

# 7. Pub workspaces (monorepo support)

*Bir Git repository içinde birden fazla Dart package’ını tek bir shared dependency resolution ile yönetme.*

Bir proje üzerinde çalışırken aynı version control repository içinde birden fazla Dart package geliştirebilirsiniz. Bu yapı monorepo olarak adlandırılır. Pub workspaces, bu package’ları ortak bir dependency resolution ile yönetmenizi sağlar.

## Why use a workspace?

Workspace olmadan monorepo içindeki her package için ayrı ayrı `pub get` çalıştırmanız gerekir. Her package farklı bir dependency sürümü çözebilir; bu da package’lar arasında aynı dependency’nin farklı sürümlerinin kullanılmasına ve IDE içinde ayrı analysis context’lerinin oluşmasına neden olabilir. Workspace, package’ları ortak çözümlemede birleştirir.

Workspace içinde bir dependency için tek bir sürüm kullanılır. Bu nedenle workspace üyelerinin constraints değerleri aynı dependency sürümüyle çözümlenebilmelidir. Bir üye diğer üyelerle uyumsuz bir constraint isterse resolver çözüm bulamayabilir; workspace tasarlanırken bu kısıt dikkate alınmalıdır.

## Set up a workspace

Workspace root dizininde bir `pubspec.yaml` oluşturun ve `workspace` alanında package dizinlerini listeleyin. Workspace üyesi olan her package kendi `pubspec.yaml` dosyasında `resolution: workspace` belirtmelidir. Örnek:

**Root pubspec.yaml**

``` yaml
name: my_workspace

workspace:
  - packages/shared
  - packages/client_package
  - packages/server_package
```

**Workspace üyesi packages/shared/pubspec.yaml**

``` yaml
name: shared

resolution: workspace
environment:
  sdk: ^3.6.0
```

Root dizininde `dart pub get` çalıştırdığınızda pub, workspace members içindeki dependencies için tek bir shared resolution gerçekleştirir.

``` bash
$ dart pub get
```

## Shared lockfile and package configuration

Workspace, root dizininde tek bir `pubspec.lock` ve `.dart_tool/package_config.json` dosyası kullanır. Workspace üyeleri ortak çözümlemeden yararlanır. Bir package bağımsız şekilde kendi lockfile’ını kullanmak yerine root workspace çözümlemesine katılır. Workspace üyeleri arasında aynı dependency sürümü paylaşılır.

## Glob pattern support

> **Version note**
>
> Glob pattern desteği Dart 3.11 veya daha yeni sürüm gerektirir. Daha eski SDK sürümlerinde explicit path listesi kullanın.

``` yaml
workspace:
  - packages/*
```

Bu pattern, `packages/` altındaki `pubspec.yaml` içeren alt dizinleri otomatik olarak workspace’e dahil eder. Büyük veya sık büyüyen monorepo’larda her yeni package’ı listeye elle ekleme ihtiyacını ortadan kaldırır.

## Nested workspaces

Büyük repository’lerde package’ları hiyerarşik olarak düzenlemek için nested workspaces kullanabilirsiniz. Bir workspace member, root `pubspec.yaml` gibi kendi `workspace` alanını tanımlayabilir. Örneğin `server` package’ı kendi `auth` ve `api` sub-packages öğelerine sahipse:

**packages/server/pubspec.yaml**

``` yaml
name: server

resolution: workspace
environment:
  sdk: ^3.6.0
workspace:
  - auth
  - api
```

**packages/server/auth/pubspec.yaml**

``` yaml
name: auth

resolution: workspace
environment:
  sdk: ^3.6.0
```

Root `pubspec.yaml` dosyasında yalnızca `packages/server` listelenmesi yeterlidir. Pub, `server` package’ının `workspace` alanını tarayarak `auth` ve `api` package’larını keşfeder ve ortak dependency resolution içine dahil eder.

## Stray files

Mevcut bir monorepo workspace’e dönüştürülürken her package yanında eski `pubspec.lock` ve `.dart_tool/package_config.json` dosyaları bulunabilir. Bu dosyalar root dizindeki ortak dosyaları gölgeler. Bu nedenle `pub get`, root ile workspace package arasındaki dizinlerde bulunan eski lockfile ve package configuration dosyalarını siler.

Workspace root dizini ile workspace package arasında kalan konumlarda başka bir `pubspec.yaml` bulunması da hata oluşturabilir. Workspace yapısına geçerken eski package metadata dosyalarını ve nested package dizinlerini gözden geçirin.

## Interdependencies

Workspace içindeki bir package başka bir workspace member’a dependency tanımlıyorsa pub, uygun koşullarda yerel workspace package’ını kullanır. Bununla birlikte dependency constraints, yerel package’ın version ve SDK koşullarıyla uyumlu olmalıdır. Workspace üyeleri arasında kullanılan local package’lar için pubspec dependency tanımlarını yine doğru biçimde yazın; yalnızca aynı repository’de bulunmaları yeterli değildir.

# 8. Hooks

*Custom build scripts çalıştırma, native assets üretme ve link aşamasında assets kullanımını azaltma.*

> **Version note**
>
> Build hooks desteği Dart 3.10 ile tanıtıldı. Link hooks ve recorded usage tree-shaking desteği Dart 3.13 ile tanıtıldı.

Hooks, Dart SDK’nın package build sürecinde özel script’leri çalıştırmasına olanak tanır. Package, SDK’nın keşfedip çalıştıracağı hook dosyalarını belirli dizinlerde sunar. Hooks özellikle C/C++ veya Rust gibi dillerle yazılmış native kodu derlemek, native library indirmek, platforma uygun assets üretmek ve bundle içeriğini optimize etmek için kullanılabilir.

## Introduction

Build hook, package’ın build aşamasında çalışır; input bilgilerini alır ve output olarak native assets veya metadata üretir. SDK bu output’u sonraki build adımlarına aktarır. Hooks; target operating system, architecture, output directory ve benzeri bilgilerle çalışır.

## Hooks

İki temel hook türü bulunur: build hooks ve link hooks. Build hooks native assets oluşturur veya hazırlar. Link hooks, kullanılacak native assets listesini ve bunların hangi kullanım noktalarına bağlı olduğunu filtreleyebilir. Build hooks dependency sırasına göre çalıştırılır; cyclic dependencies desteklenmez. SDK build sırasında hook’ların output’unu paylaşır.

## Assets

Native asset, Dart uygulamasının ihtiyaç duyduğu native binary veya başka bir kaynak olabilir. `code_assets` package, Dart kodunun native dynamic library’lere erişmesine yönelik asset modelini sağlar. C/C++ veya Rust gibi dillerden oluşturulan library’ler `dart:ffi` ile Dart içinden çağrılabilir.

## Use a hook

### Add dependencies

Hooks ile code assets kullanmak için `hooks` ve `code_assets` dependencies ekleyin. C kodu derlemek için `native_toolchain_c` package’ını da ekleyin. Build-time hook script’i çalıştırıldığı için bu package’lar runtime `dependencies` altında bulunmalıdır; yalnızca `dev_dependencies` içine eklenmeleri yeterli değildir.

``` bash
$ dart pub add hooks code_assets
$ dart pub add native_toolchain_c
```

### Create a build hook to generate native assets

Build hook dosyası `hook/build.dart` konumunda bulunur. Script, `build` fonksiyonuna input ve output parametreleri alan callback sağlar. Örnek C library derleme script’i:

**hook/build.dart**

``` dart
import 'package:hooks/hooks.dart';
import 'package:native_toolchain_c/native_toolchain_c.dart';

void main(List<String> args) async {
  await build(args, (input, output) async {
    final packageName = input.packageName;
    final cLibrary = CLibrary(
      name: packageName,
      assetName: '$packageName.dart',
      sources: ['src/$packageName.c'],
    );
    await cLibrary.build(
      input: input,
      output: output,
    );
  });
}
```

`build` fonksiyonunun callback’ine iki argüman aktarılır: `input`, hook’un ihtiyaç duyduğu read-only bilgilerden (target OS, target architecture ve output directory gibi) oluşur; `output`, hook’un ürettiği assets ve metadata’yı SDK’ya bildirmek için kullanılır. Ayrıntılar için `BuildInput` ve `BuildOutputBuilder` API dokümantasyonuna bakın.

### Create a link hook to tree-shake native assets

Link hook, build sonrası link aşamasında çalışır. Uygulamanın kullandığı native assets bilgisine göre gereksiz native assets öğelerini bundle dışında bırakabilir. Link hook dosyası `hook/link.dart` konumundadır. `LinkInput` üzerinden input bilgilerini alır ve `LinkOutputBuilder` üzerinden sonucu üretir. Recorded usage bilgisi, hangi asset’lerin gerçekten kullanıldığını belirleyerek tree-shaking yapılmasına yardımcı olur.

### Automatically bundled assets

Bir package native asset’i build hook output’u olarak bildirirse SDK, uygun asset’i uygulamanın build çıktısına otomatik olarak dahil eder. Kullanıcı uygulamanın her native dosya için manuel path tanımlamasına gerek kalmaz. Assets, target platform ve architecture’a göre hazırlanabilir.

### Use assets

Dart tarafında native function’lara `dart:ffi` ile erişebilirsiniz. `@Native` annotation, native symbol’ü Dart function declaration ile ilişkilendirir. Asset id belirtilmezse library URI varsayılan olarak kullanılabilir.

``` dart
import 'dart:ffi';

@Native<Int32 Function(Int32, Int32)>()
external int add(int a, int b);

void main() {
  print(add(1, 2));
}
```

Native function’ın C tarafındaki imzası ile Dart FFI declaration türleri uyumlu olmalıdır. Native library’nin ve function symbol’ünün doğru şekilde build edilip bildirildiğinden emin olun.

### Test assets

Hooks, `dart run`, `dart build` ve `dart test` gibi SDK işlemlerinde otomatik çalıştırılır. Test sırasında da build hook output’larının doğru üretildiğini doğrulayın. Native build gereksinimleri olmayan platformlar için conditional logic veya uygun fallback davranışı tanımlayın.

## Hook configuration

Package’lar hook configuration üzerinden assets, metadata ve user-defines gibi bilgileri kullanabilir. Hook configuration, root package veya root workspace içinde tanımlanır. Bir uygulamanın kullanıcı tarafından ayarlanabilen seçenekleri user-defines olarak sunulabilir.

### Configure user-defines

Package, `pubspec.yaml` içindeki `hooks` alanı altında user-defines tanımlar. Bu seçenekler, package’ın hook davranışını uygulama geliştiricisinin yapılandırmasına izin verir. Örneğin native library’nin hangi varyantının kullanılacağı veya belirli bir build seçeneğinin açılıp kapatılması gibi ayarlar sağlanabilir.

### Access user-defines in a hook

Hook script’i, `BuildInput` veya `LinkInput` üzerinden kendisine sunulan configuration bilgilerine erişir. User-defines değerlerini alırken tanımlanan anahtarları ve beklenen value türlerini kullanın; geçersiz değerler için hata mesajı üretin.

## Example projects

Dart dokümantasyonu Hooks rehberinde farklı örnek projelere bağlantı verir. Örneklerin kapsamı arasında image decoding için native asset, host bilgisi alma, native addition library oluşturma ve bu library’yi kullanan app yer alır. Bu projeler hook dosyalarının, C source dosyalarının, pubspec ayarlarının ve Dart FFI çağrılarının birlikte nasıl çalıştığını gösterir.

## More information

Hooks API’leri ve güncel kullanım ayrıntıları için Dart Hooks rehberi, `package:hooks`, `package:code_assets`, `package:native_toolchain_c` ve `dart:ffi` dokümantasyonunu inceleyin. Hooks davranışı SDK sürümüne bağlıdır; package’ınızın desteklediği Dart SDK alt sınırını `environment.sdk` ile belirtin.

# 9. Ship skills with packages

*Dart ve Flutter package’larıyla AI coding agents için skills yayımlama.*

Dart veya Flutter package’ı kullanan geliştiricilerin AI coding agents araçları, doğru ve idiomatic code üretebilmek için package bağlamına ihtiyaç duyar. Cursor, Gemini, Claude Code, Cline ve Copilot gibi ajanlar, package API’lerini ve kullanım kurallarını açıklayan skill dosyalarından yararlanabilir. Package maintainer olarak bu bilgiyi package ile birlikte dağıtabilirsiniz.

## Why ship skills with your package?

Bir skill, AI coding agent’a belirli bir package veya görev hakkında ne zaman ve nasıl yardımcı olması gerektiğini anlatır. Skill dosyası; package conventions, önerilen patterns, kaçınılması gereken anti-patterns ve copy-paste edilebilir örnekler içerebilir. Bu sayede kullanıcılar her yeni konuşmada aynı kuralları tekrar açıklamak zorunda kalmaz.

## Plan your skills

Skill kapsamını package’ın gerçek kullanım alanlarına göre belirleyin. Bir skill tek bir iyi tanımlanmış görev veya workflow için hazırlanmalıdır. Çok sayıda ilgisiz konuyu tek dosyaya doldurmak yerine görevleri bağımsız skills olarak ayırın. Her skill’in adı, açıklaması ve ne zaman etkinleştirilmesi gerektiği anlaşılır olmalıdır.

## Structure your skills

Package kökünde `skills/` dizini oluşturun. Her skill kendi alt dizininde bulunur ve `SKILL.md` dosyası içerir. Directory yapısında package adını skill adıyla ilişkilendiren prefix kullanılması beklenir; bu adlandırma, yayımlanmış skill’in hangi package’a ait olduğunu anlamayı kolaylaştırır.

> my_package/  
>   skills/  
>     my_package-code-generation/  
>       SKILL.md  
>     my_package-testing/  
>       SKILL.md

## Author skill files

Bir `SKILL.md` dosyası genellikle üç bölüm içerir:

- YAML frontmatter (`name`, `description`): Skill’i tanımlar ve kullanıcı prompt’una göre AI coding agent’ın ne zaman etkinleştireceğini belirtir.

- Guidelines: Library conventions, önerilen patterns ve kaçınılması gereken anti-patterns hakkında doğrudan ve uygulanabilir kuralları listeler.

- Examples: Library API’lerini kullanarak yaygın görevlerin nasıl yapılacağını gösteren, kopyalanıp çalıştırılabilir Dart code snippets içerir.

**SKILL.md yapısının gösterim amaçlı örneği**

```` text
---
name: my-package-code-generation
description: Use when generating code with my_package APIs.
---

# My package code generation

- Prefer the public APIs exported by the package.
- Follow the package naming and error-handling conventions.

## Example

```dart
// Add a focused, working example here.
```
````

## Naming conventions

Published skill dizin adları package ile ilişkilendirilebilir ve package name prefix’i taşımalıdır. `SKILL.md` içindeki `name` değeri ile directory adı ve açıklama tutarlı olmalıdır. Adlandırma kuralları ve format, Agent Skills specification tarafından doğrulanır.

## Scaffold skills using the CLI

`package:skills` CLI, mevcut package içinde yeni bir skill iskeleti oluşturabilir:

``` bash
$ dart run skills@ create -n <skill_name> -d "<skill_description>"
```

Komut, package name prefix’i içeren directory oluşturur ve başlangıç `SKILL.md` template’ini üretir.

## Development and published skills

Package development sırasında yalnızca maintainer’ların kullandığı internal skills ile package kullanıcılarına yayımlanacak skills birbirinden ayrılmalıdır. Yayınlanacak skills `skills/` dizininde; repository içi agent geliştirme kuralları ise `.agents/skills/` gibi ayrı konumlarda tutulabilir. Bu dizinlerin hedef kitlesini ve package archive içine dahil edilip edilmediğini kontrol edin.

| **Konum**           | **Hedef kitle**         | **Kullanım**                                                            |
|---------------------|-------------------------|-------------------------------------------------------------------------|
| `skills/`         | Package tüketicileri    | Package ile yayımlanan, kullanıcı ajanlarının kullanacağı skills        |
| `.agents/skills/` | Package geliştiricileri | Repository içi geliştirme ve bakım sırasında kullanılan internal skills |

## Validate and lint skills

Yayımlamadan önce `package:skills_lint` ile skills dosyalarını Agent Skills specification’a göre doğrulayın. Linter, `SKILL.md` YAML frontmatter, directory structure, package naming conventions ve relative file paths gibi kuralları kontrol eder.

``` bash
$ dart pub add dev:skills_lint
```

### Run with command-line flags

``` bash
$ dart run skills_lint --skills-directory <skills_directory>
```

Örneğin `skills/` dizinini package naming ve relative path kurallarıyla kontrol etmek için:

``` bash
$ dart run skills_lint --skills-directory skills/ --published-skill-name --check-relative-paths
```

Kullanılabilir flag’ler ve otomatik düzeltmeler için `dart run skills_lint --help` komutunu veya `package:skills_lint` dokümantasyonunu kullanın.

### Configure with a YAML file

Local çalıştırmalar ve CI arasında aynı kuralları uygulamak için package kökünde `skills_lint.yaml` dosyası oluşturun. Önerilen yapılandırma:

**skills_lint.yaml**

``` yaml
skills_lint:
  rules:
    check-relative-paths: error
    check-absolute-paths: error
  directories:
    - path: "skills/"
      rules:
        pub-archive-includes-skill: error
        published-skill-name: error
        check-relative-paths:
          severity: error
          within-skill: true
    - path: ".agents/skills/"
  individual_skills:
    - path: "my_custom_standalone_skill"
      rules:
        check-trailing-whitespace: warning
```

Dosyayı ekledikten sonra linter’ı parametresiz çalıştırabilirsiniz:

``` bash
$ dart run skills_lint
```

## Test locally and publish

Skills’i yayımlamadan önce local package üzerinde test edin. Gerekirse package’a path dependency kullanarak geliştirme ortamınızda skill dosyalarını doğrulayın. Package archive içine skill dizininin girdiğini, `SKILL.md` göreli bağlantılarının çalıştığını ve `skills_lint` kontrollerinin başarılı olduğunu doğrulayın. Daha sonra package’ı normal pub.dev publishing süreciyle yayımlayın; kullanıcılar package ile birlikte skills dosyalarını edinir.

# 10. Commonly used packages

*Dart geliştiricilerinin sık kullandığı ve yararlı bulabileceği package grupları.*

Bu sayfa, Dart geliştiricilerinin yayımladığı popüler ve yararlı package’lardan bazılarını listeler. Daha fazla package bulmak ve core libraries içinde arama yapmak için pub.dev kullanılır. Yaygın kullanılan package’lar üç ana grupta ele alınır: general-purpose packages, Dart core libraries üzerine eklenen packages ve belirli kullanım alanlarına yönelik packages.

## General-purpose packages

| **Package**           | **Açıklama / kullanım alanı**                                                                        | **Sık kullanılan API’ler**                                                                                |
|-----------------------|------------------------------------------------------------------------------------------------------|-----------------------------------------------------------------------------------------------------------|
| `archive`           | Arşiv ve compression formatlarını encode/decode eder.                                                | `Archive`, `ArchiveFile`, `TarEncoder`, `TarDecoder`, `ZipEncoder`, `ZipDecoder`              |
| `characters`        | Unicode grapheme cluster düzeyinde, kullanıcı tarafından algılanan karakterlerle çalışır.            | `String.characters`, `Characters`, `CharacterRange`                                                 |
| `cronet_http`       | Android Cronet HTTP client’ına `package:http` ile aynı interface üzerinden erişir.                 | Kaynak sayfada yaygın API listelenmemiştir.                                                               |
| `cupertino_http`    | Apple Foundation URL Loading System’e `package:http` ile aynı interface üzerinden erişir.          | Kaynak sayfada yaygın API listelenmemiştir.                                                               |
| `genkit`            | Full-stack AI uygulamaları ve agentic workflows oluşturur.                                           | `Genkit`, `googleAI`, `anthropic`                                                                   |
| `http`              | HTTP kaynaklarını tüketmek için high-level functions ve classes sağlar.                              | `delete()`, `get()`, `post()`, `read()`                                                           |
| `intl`              | Internationalization, localization, plural/gender desteği, date/number formatting ve parsing sağlar. | `Bidi`, `DateFormat`, `MicroMoney`, `TextDirection`                                               |
| `json_serializable` | JSON işlemleri için Dart code üretir.                                                                | `@JsonSerializable`                                                                                     |
| `logging`           | Uygulamaya message logging ekler.                                                                    | `LoggerHandler`, `Level`, `LogRecord`                                                               |
| `mockito`           | Testlerde mock objects oluşturur; dependency injection testlerinde kullanılır.                       | `Answering`, `Expectation`, `Verification`                                                          |
| `path`              | Farklı path türlerini platformlar arası biçimde işler.                                               | `absolute()`, `basename()`, `extension()`, `join()`, `normalize()`, `relative()`, `split()` |
| `shelf`             | Dart web server middleware sağlar; web server’ları oluşturup birleştirmeyi kolaylaştırır.            | `Cascade`, `Pipeline`, `Request`, `Response`, `Server`                                          |
| `stack_trace`       | Dart stack trace’lerini parse eder, inceler, işler ve daha okunabilir biçimde gösterir.              | `Trace.current()`, `Trace.format()`, `Trace.from()`                                                 |
| `test`              | Dart testlerini yazma ve çalıştırmayı standartlaştırır.                                              | `expect()`, `group()`, `test()`                                                                     |
| `yaml`              | YAML markup’ını parse eder.                                                                          | `loadYaml()`, `loadYamlStream()`                                                                      |

## Packages that expand on Dart core libraries

Bu packages, Dart SDK içinde bulunan core libraries üzerine işlev ekler ve eksik özellikleri tamamlar.

| **Package**    | **Genişlettiği library / amaç**                                                                   | **Yaygın API örnekleri**                                                                                                                          |
|----------------|---------------------------------------------------------------------------------------------------|---------------------------------------------------------------------------------------------------------------------------------------------------|
| `async`      | `dart:async` üzerinde asynchronous computations için yardımcı sınıflar.                         | `AsyncMemoizer`, `CancelableOperation`, `FutureGroup`, `LazyStream`, `Result`, `StreamCompleter`, `StreamGroup`, `StreamSplitter` |
| `collection` | `dart:collection` için ek collection types ve algoritmalar.                                     | `Equality`, `CanonicalizedMap`, `MapKeySet`, `MapValueSet`, `PriorityQueue`, `QueueList`                                              |
| `convert`    | Farklı veri temsilleri arasında encoding ve decoding yardımcıları; URL/percent encoding dâhildir. | `HexDecoder`, `PercentDecoder`                                                                                                                |
| `io`         | Dosyalar, standard streams ve processes için `ansi` ve `io` adlı iki library sağlar.          | `copyPath()`, `isExecutable()`, `ExitCode`, `ProcessManager`, `sharedStdIn`                                                             |

## Specialized packages

Dart dokümantasyonu, belirli ekosistemler için de package listeleri sunar:

- Flutter packages: Flutter uygulamalarında UI, platform integration, state management, networking ve benzeri alanlar için kullanılan packages.

- Web packages: Browser API, web platform bindings ve web uygulaması geliştirme için kullanılan packages.

- CLI and server packages: Command-line tools, HTTP servers, command-line parsing, logging ve server-side uygulamalar için kullanılan packages.

- AI packages: Generative AI ve yapay zekâ özelliklerini uygulamalara entegre etmek için kullanılan packages.

Flutter packages için Flutter dokümantasyonundaki Using packages rehberi ve pub.dev Flutter packages araması; Web packages için Web libraries and packages rehberi ve pub.dev web packages araması kullanılır. CLI veya server geliştirme için Command-line and server libraries and packages rehberi; generative AI uygulamaları ve agentic workflows için Genkit Dart rehberi ve pub.dev AI packages araması sunulur. Bu listeler başlangıç noktasıdır; package seçerken pub.dev üzerindeki güncel version, platform compatibility, documentation, publisher, license, issue activity ve security advisories bilgilerini ayrıca kontrol edin.

# 11. Dart team packages

*Dart team tarafından pub.dev üzerinde kullanılan üç verified publisher ve destek seviyeleri.*

Dart team, pub.dev üzerinde packages yayımlarken üç verified publisher kullanır: `dart.dev`, `tools.dart.dev` ve `labs.dart.dev`. Bu publisher’lar, package’ın amacını ve beklenebilecek kalite / destek düzeyini anlamaya yardımcı olur. Aşağıdaki tablo kaynak sayfadaki sınıflandırmayı aktarır.

| **Publisher**      | **Package içeriği**                                                                                                        | **Kalite ve tamamlanmışlık** | **Community engagement (issues, PRs)**                                            |
|--------------------|----------------------------------------------------------------------------------------------------------------------------|------------------------------|-----------------------------------------------------------------------------------|
| `dart.dev`       | Core packages. Dart core libraries’i tamamlayan temel packages.                                                            | High                         | High. Düzenli olarak triage edilir.                                               |
| `tools.dart.dev` | Tooling packages. Dart team’in kendi tools’ları için kullandığı; başka tooling oluşturmak için de kullanılabilen packages. | Medium                       | Medium-low. Issues zaman zaman triage edilir; tüm konulara yanıt verilemeyebilir. |
| `labs.dart.dev`  | Experimental packages. Erken geri bildirim almak için yayımlanır; bazıları zamanla sonlandırılabilir.                      | Low / incomplete             | Değişken. En iyi çaba gösterilir; destek garantisi yoktur.                        |

Publisher adı, package’ın mutlaka aynı destek seviyesinde olacağını garanti eden teknik bir özellik değildir; package’ı değerlendirirken ilgili package sayfasını ve bakım durumunu inceleyin.

# 12. Package dependencies

*Package dependency kaynakları, sürüm kısıtları, override işlemleri ve best practices.*

Dependency, package’ınızın çalışabilmesi için ihtiyaç duyduğu başka bir package’tır. Dependencies, `pubspec` içinde belirtilir. Yalnızca package’ınızın doğrudan kullandığı software yani immediate dependencies listelenir. Pub, transitive dependencies öğelerini kendisi yönetir.

## Overview

Her dependency için dependency duyulan package’ın adını ve izin verilen version aralığını belirtirsiniz. İsteğe bağlı olarak package’ın kaynağı (source) da belirlenebilir. Source, pub’a package’ın nerede bulunacağını söyler.

``` yaml
dependencies:
  transmogrify: ^1.0.0
```

Version constraint isteğe bağlıdır ancak önerilir. Constraint belirtilmezse `any` kabul edilir. Dart SDK constraint’i 2.19’dan eski olan package’larda SDK validator caret syntax desteklemediği için alt ve üst sınır biçimi kullanılmalıdır.

``` yaml
environment:
  sdk: ">=2.14.0 <3.0.0"

dependencies:
  transmogrify: ">=1.4.0 <2.0.0"
```

## Dependency sources

Pub, dependency’leri farklı kaynaklardan edinebilir. Temel kaynaklar hosted packages, Git packages, path packages ve SDK packages’tır.

| **Source** | **Açıklama**                                                                   |
|------------|--------------------------------------------------------------------------------|
| Hosted     | pub.dev veya başka bir hosted package repository üzerinde yayımlanmış package. |
| Git        | Bir Git repository içindeki belirli package veya revision.                     |
| Path       | Yerel file system üzerindeki bir package dizini.                               |
| SDK        | Dart veya Flutter SDK tarafından sağlanan package.                             |

## Hosted packages

Hosted dependency, varsayılan olarak pub.dev üzerinden edinilir. Özel bir hosted repository kullanılacaksa hosted URL ve version constraint belirtilebilir. Daha eski Dart SDK sürümlerinde hosted dependency tanımı daha ayrıntılı YAML biçimi gerektirebilir.

**Varsayılan pub.dev kaynağı**

``` yaml
dependencies:
  transmogrify: ^1.4.0
```

**Özel hosted repository**

``` yaml
dependencies:
  transmogrify:
    hosted: https://some-package-server.com
    version: ^1.4.0
```

Dart 2.15 öncesi SDK sürümlerinde hosted dependency için aşağıdaki daha eski biçim kullanılıyordu:

``` yaml
dependencies:
  transmogrify:
    hosted:
      name: transmogrify
      url: https://some-package-server.com
    version: ^1.4.0
```

## Git packages

Git dependency belirtirken repository URL’sini verirsiniz. Pub, Git komutunu subprocess olarak çalıştırır; bu nedenle `git clone \<url\>` komutunun çalışabildiği bir URL sağlamanız gerekir. Belirli branch, tag veya commit’e bağlanmak için `ref` alanı kullanılabilir.

``` yaml
dependencies:
  kittens:
    git:
      url: https://github.com/munificent/kittens.git
      ref: some-branch
```

`ref`, Git’in bir commit’i tanımlamak için kabul ettiği herhangi bir değer olabilir. Package sürümleri Git tag’leriyle işaretlenmişse version constraint ile birlikte `tag_pattern` kullanabilirsiniz. Pub, eşleşen tag’leri Git üzerinden sorgular ve bulunan version’ları version solver’a iletir. Dart 3.9 ve daha yeni sürümlerde `tag_pattern` desteğini ve package’ın version tag düzenini kontrol edin.

**Tag pattern örneği; tag adlandırması repository düzenine bağlıdır**

``` yaml
dependencies:
  kittens:
    git:
      url: https://github.com/munificent/kittens.git
      tag_pattern: "v\$version"
    version: ^1.2.0
```

Git repository içindeki package, repository root dışında bir alt dizindeyse `path` alanıyla bu alt dizini belirtebilirsiniz:

``` yaml
dependencies:
  foo:
    git:
      url: https://github.com/foo/foo.git
      ref: branch
      path: subdir
```

Git dependency’leri public veya private repository’lerden HTTPS veya SSH ile edinebilirsiniz. Private repository erişiminde yerel Git kimlik doğrulama yapılandırmanızın çalışır durumda olması gerekir.

## Path packages

Path dependency, yerel file system içindeki package dizinini gösterir. Özellikle aynı anda iki package geliştirirken kullanışlıdır. Pub, belirtilen path içindeki package’ı doğrudan kullanır; package kaynakları üzerinde yapılan değişiklikler uygulamada görülebilir.

``` yaml
dependencies:
  transmogrify:
    path: ../transmogrify
```

Path, dependency tanımlayan package dizinine göreli olabilir veya mutlak bir path olabilir. Path dependencies yerel development için uygundur; ancak başka geliştiriciler aynı dosya sistemine erişemeyeceğinden dış dünyayla paylaşım için uygun değildir. pub.dev üzerine, pubspec’inde path dependency bulunan bir package yükleyemezsiniz.

Tipik workflow şöyledir:

> 1\. Yerel geliştirme sırasında pubspec’i path dependency kullanacak şekilde düzenleyin.
>
> 2\. Ana package ve onun dependency olduğu package üzerinde birlikte çalışın.
>
> 3\. Her iki package doğru çalıştığında önce dependency package’ı yayımlayın.
>
> 4\. Ana package’ın pubspec dosyasını artık hosted olan dependency sürümüne yönlendirin.
>
> 5\. İhtiyaç varsa ana package’ı da yayımlayın.

## SDK packages

SDK packages, Dart veya Flutter SDK tarafından sağlanan package’lardır. Flutter SDK package’ına dependency tanımlamak için `sdk: flutter` kullanılır. SDK dependencies, ilgili SDK kurulu olmasını ve kullanılan SDK sürümünün package’ın environment constraints değerleriyle uyumlu olmasını gerektirir.

``` yaml
dependencies:
  flutter:
    sdk: flutter
```

## Dependency descriptors

Dependency kaynağı ve sürümü, package adından sonra descriptor biçiminde belirtilebilir. Genel biçim şöyledir:

``` yaml
{<source>: <descriptor>, [version: <constraint>]}
```

### Hosted dependency descriptor

``` yaml
{hosted: my-pub.dev}

{hosted: my-pub.dev, version: ^1.2.3}
```

### Git dependency descriptor

``` yaml
{git: https://github.com/foo/foo}

{git: {url: ../foo.git, ref: branch, path: subdir}}
```

### Path package descriptor

``` yaml
{path: ../foo}
```

### SDK package descriptor

``` yaml
{sdk: flutter}
```

## Version constraints

Diyelim ki Package A, Package B’ye bağlı. Package A’nın belirli bir sürümüyle Package B’nin hangi sürümlerinin uyumlu olduğunu diğer geliştiricilere bildirmek için version constraints kullanılır. Package kullanıcılarına esneklik sağlamak üzere mümkün olan en geniş uyumlu sürüm aralığını seçin; çalışmayan veya test edilmemiş sürümleri bu aralığın dışında bırakın.

Dart community semantic versioning kullanır. Dart 2.19’dan itibaren version constraints geleneksel syntax veya caret syntax ile ifade edilebilir. İki syntax da uyumlu version aralığı tanımlar.

### Traditional syntax

Traditional syntax, alt ve üst sınırı açıkça yazar. Örneğin `\>=1.2.3 \<2.0.0` ifadesi 1.2.3 veya daha yeni, ancak 2.0.0’dan eski sürümlere izin verir.

``` yaml
dependencies:
  transmogrify: ">=1.2.3 <2.0.0"
```

### Caret syntax

Caret syntax, sürüm aralığını daha kısa biçimde yazar. `^version`, verilen sürümle backward compatible olduğu varsayılan tüm sürümleri ifade eder. Semantic versioning kurallarına göre 1.0 veya daha yeni sürümlerde bir sonraki breaking change genellikle sonraki major sürümdür. 1.0 öncesi sürümlerde ise sonraki minor sürüm aralığın üst sınırıdır.

| **Version değeri** | **Aralığın üst sınırı** | **Caret syntax** | **Traditional syntax** |
|--------------------|-------------------------|------------------|------------------------|
| `\>=1.0`         | Next major              | `^1.3.0`       | `\>=1.3.0 \<2.0.0`   |
| `\<1.0`          | Next minor              | `^0.1.2`       | `\>=0.1.2 \<0.2.0`   |

``` yaml
dependencies:
  transmogrify: ^1.3.0
```

Caret syntax’ın izin verdiği aralık, package’ın versioning düzeni ve SDK’nın semantic versioning davranışıyla birlikte değerlendirilmelidir. Pre-release version’lar normal stable sürümler gibi ele alınmaz; prerelease kullanımı açıkça gerekmedikçe stable constraints tercih edin.

## Development dependencies

`dev_dependencies`, yalnızca package geliştirilirken gereken dependencies için kullanılır. Örneğin test framework, mock library veya code generator genellikle dev dependency olur. Production runtime’da gereken library’ler normal `dependencies` içinde bulunmalıdır.

Bir dependency’nin regular mı dev dependency mi olması gerektiğine karar vermenin basit kuralı şudur: Dependency `lib` veya `bin` dizinlerinden import ediliyorsa regular dependency olmalıdır. Yalnızca `test`, `example` gibi dizinlerden import ediliyorsa dev dependency olabilir. Dev dependencies dependency graph’ını küçültür; pub işlemlerinin hızını artırabilir ve constraints çözümlemesini kolaylaştırır.

## Dependency overrides

`dependency_overrides`, dependency graph içindeki bir package’a yönelik tüm referansları geçici olarak farklı bir source veya version ile değiştirmeye izin verir. Örneğin yayımlanmış `transmogrify` package’ının yerel bir kopyasını geliştirirken, graph içindeki her package’ın pubspec dosyasını tek tek değiştirmek istemeyebilirsiniz.

``` yaml
dependency_overrides:
  transmogrify:
    path: ../transmogrify
```

Dependency overrides dikkatli kullanılmalıdır. Başka package’lar override’ı otomatik olarak devralmaz; yalnızca root package’ın çözümlemesini etkiler. Bir package yayımlanırken local path ve development override’larının yanlışlıkla kullanıcıya aktarılmadığından emin olun.

## pubspec_overrides.yaml

Geçici local overrides için package kökünde `pubspec_overrides.yaml` kullanabilirsiniz. Bu dosya, `pubspec.yaml` dosyasını değiştirmeden development sırasında dependency veya workspace ayarlarını geçersiz kılmaya yardımcı olur. Geçici yerel ayar dosyasının source control’a eklenip eklenmeyeceğini projenizin workflow’una göre belirleyin.

## Best practices

- Her dependency’yi yalnızca gerçekten ihtiyaç duyduğunuzda ekleyin; kullanılmayan dependencies’i kaldırın.

- Mümkün olan en geniş ama gerçekten uyumlu ve test edilmiş version constraint aralığını seçin.

- Uygulama package’larında `pubspec.lock` dosyasını source control’a ekleyin; package/library geliştirirken lockfile politikasını package conventions’a göre uygulayın.

- Runtime kodundan import edilen package’ları `dependencies`, yalnızca test ve development için gerekenleri `dev_dependencies` altında tutun.

- Dependency güncellemelerini test edin; sadece version numarasını yükseltmekle yetinmeyin.

- Uyumluluk sorunlarını görmek için `dart pub outdated` kullanın.

- Daha eski minimum version constraints ile test etmek için `dart pub downgrade` çalıştırın; ardından `dart analyze` ve `dart test` ile package’ı doğrulayın.

- Constraint aralıkları geniş tutulduktan ve testler başarılı olduktan sonra `dart pub upgrade --tighten` kullanarak uygun minimum constraints değerlerini sıkılaştırmayı değerlendirin.

``` bash
$ dart pub downgrade
$ dart analyze
$ dart test
$ dart pub upgrade --tighten
```

# 13. Package layout conventions

*Pub package içindeki dizinlerin ve dosyaların düzenlenmesi için önerilen conventions.*

Pub package oluştururken bu sayfada anlatılan conventions’a uymanız önerilir. Bu conventions, package içindeki dosya ve dizinlerin nasıl organize edileceğini ve nasıl adlandırılacağını açıklar.

## Directory structure overview

Dart dokümantasyonundaki örnek package `enchilada` adını kullanır. Aşağıdaki ağaç, yaygın dosya ve dizinlerin yerleşimini gösterir:

**Kaynak dokümantasyondaki enchilada package yapısının yeniden çizimi**

``` text
enchilada/
  .dart_tool/ *
  benchmark/
    make_lunch.dart
  bin/
    enchilada
  doc/
    api/ ****
    getting_started.md
  example/
    main.dart
  hook/
    build.dart
  integration_test/
    app_test.dart
  lib/
    fix_data.yaml
    enchilada.dart
    tortilla.dart
    guacamole.css
    src/
      beans.dart
      queso.dart
  skills/
    enchilada-cooking/
      SKILL.md
  test/
    enchilada_test.dart
    tortilla_test.dart
  test_fixes/
    enchilada_fix.dart
    enchilada_fix.dart.expect
  tool/
    generate_docs.dart
  web/
    index.html
    main.dart
    style.css
  CHANGELOG.md
  LICENSE
  pubspec.yaml
  pubspec_overrides.yaml **
  pubspec.lock ***
  README.md
```

\* işareti, `.dart_tool/` dizininin generated olduğu anlamına gelir. `pubspec_overrides.yaml` geçici development overrides içerebilir. `pubspec.lock` dosyası application ve library package’ları için farklı source control politikalarına tabidir; application package lockfile’ını genellikle commit eder.

## README.md

README, package için ilk tanıtım sayfasıdır ve pub.dev üzerinde package sayfasında gösterilir. README Markdown kullanabilir. Package’ın ne yaptığını kısa şekilde açıklayın, kurulum ve kullanım örnekleri verin, desteklenen platformları ve sınırlamaları belirtin, ihtiyaç duyulan harici setup adımlarını yazın ve ilgili dokümantasyona bağlantılar verin.

## CHANGELOG.md

CHANGELOG, package version’ları arasında nelerin değiştiğini kaydeder. Yeni version yayımlarken ilgili değişiklikleri açık şekilde ekleyin. Version başlıklarını tutarlı bir biçimde yazın ve kullanıcıya etki eden breaking changes, bug fixes, new features ve migration adımlarını belirtin.

``` text
# 1.0.0

* **Breaking change:** Removed deprecated `sayHello()` method.
* Initial stable release.

## Upgrading from 0.1.x

Change all calls to `sayHello()` to instead be to `sayHi()`.

# 0.1.1

* Deprecated the `sayHello()` method; use `sayHi()` instead.

# 0.1.0

* Initial development release.
```

## Public directories

Package içindeki iki dizin diğer packages tarafından public olarak kullanılabilir: `lib` ve `bin`. Public libraries `lib` içine, public tools `bin` içine yerleştirilir.

### Public libraries

Diğer packages tarafından import edilmesi amaçlanan Dart libraries `lib` dizininde bulunur. Package’ın ana library file’ı genellikle package adıyla aynı adı taşır:

``` text
enchilada/
  lib/
    enchilada.dart
    tortilla.dart
```

`lib` içindeki dosyalar `package:enchilada/enchilada.dart` benzeri URI ile import edilir. Public library’leri organize etmek için `lib` altında alt dizinler oluşturabilirsiniz; kullanıcılar import sırasında bu path’i de belirtir.

``` dart
import 'package:enchilada/some/path/olives.dart';
```

`lib` içine yalnızca libraries koyun. `main()` function içeren Dart scripts yani entrypoints `lib` içinde bulunmamalıdır; bu dosyaları `bin`, `example`, `tool` veya uygun entrypoint dizinine yerleştirin. `lib` içine entrypoint koyarsanız içindeki `package:` imports düzgün çözümlenmeyebilir.

### Public assets

Package yalnızca Dart code değil, yeniden kullanılabilir başka dosyalar da sunabilir. Örneğin Bootstrap gibi bir package CSS files içerebilir. Bu tür public assets dosyalarını da `lib` içine koyabilirsiniz ve alt dizinlerle düzenleyebilirsiniz.

``` text
enchilada/
  lib/
    guacamole.css
```

### Implementation files

`lib` içindeki libraries public olduğundan diğer packages tarafından import edilebilir. Package’ın iç implementation ayrıntıları ise `lib/src` altına konur. `src` altında ihtiyaca göre alt dizinler oluşturabilirsiniz.

``` text
enchilada/
  lib/
    src/
      beans.dart
      queso.dart
```

Aynı package içindeki diğer Dart kodları (`lib` içindeki başka libraries, `bin` scripts ve tests gibi) `lib/src` files import edebilir. Başka bir package’ın `lib/src` dizininden import yapmayın. Bu dosyalar package public API’sinin parçası değildir ve değişmeleri dış package’ın kodunu bozabilir.

Kendi package’ınız içinden import yaparken `lib` sınırını aşan import’larda `package:` kullanın; aynı alan içinde kalıyorsa relative imports tercih edin. Bu yaklaşım `avoid_relative_lib_imports` lint kuralı ve Effective Dart import tavsiyeleriyle uyumludur.

## Command-line apps

Bazı packages doğrudan command line üzerinden çalıştırılabilen programlar tanımlar. Bunlar shell scripts veya Dart dahil herhangi bir scripting language ile yazılmış olabilir. Böyle bir executable `bin` dizinine yerleştirilmelidir. `dart pub global` kullanılarak PATH üzerinden çalıştırılabilir hâle getirilebilir.

``` text
enchilada/
  bin/
    enchilada
```

## Public tools

Package’ınızın kullanıcıların çalıştırması için sunduğu executable’lar `bin` içinde bulunur. Kullanıcılar bunları `dart pub global activate` ile global etkinleştirebilir. `pubspec.yaml` içindeki `executables` alanı, komut adlarını Dart entrypoint dosyalarına eşler.

## Tool scripts

Package geliştiricilerinin kullandığı ancak package tüketicilerine sunulmayan helper scripts `tool` dizininde bulunur. Örneğin API documentation üretme veya repository içi code generation script’leri burada tutulabilir.

## Web files

Package bir web app veya browser-based example içeriyorsa HTML, Dart ve CSS dosyaları `web` dizinine yerleştirilebilir. Web entrypoints ve browser assets, package’ın public Dart library API’siyle karıştırılmamalıdır.

## Tests

Unit tests `test` dizininde bulunur. Test dosyaları genellikle test edilen library veya feature ile ilişkili adlandırılır. Integration tests için ayrı `integration_test` dizini kullanılabilir. `test` package, Dart testlerini çalıştırmak için kullanılan yaygın test framework’üdür.

``` text
enchilada/
  test/
    enchilada_test.dart
    tortilla_test.dart
  integration_test/
    app_test.dart
```

## Data-driven fixes tests

Data-driven fixes sağlayan packages, migration rules için `test_fixes` dizini kullanır. Her input test file için migration sonrasında beklenen kodu gösteren `.expect` golden file bulunabilir. Bu dosyalar `dart fix ... --compare-to-golden` ile doğrulanır.

## Benchmarks

Performance benchmark’ları `benchmark` dizinine yerleştirebilirsiniz. Benchmark scripts, package’ın performansının zaman içinde nasıl değiştiğini ölçmeye yarar; normal unit tests ile karıştırılmamalıdır.

## Documentation

Kod ve testlerden sonra iyi documentation sağlamak önemlidir. Documentation dosyaları `doc` dizinine konur. `dart doc` aracı API documentation üretir ve varsayılan olarak `doc/api` altına yerleştirir. Bu API documentation kaynak kodundan üretildiğinden generated `doc/api` çıktısı source control altında tutulmamalıdır. Kendi yazdığınız diğer documentation için sabit bir biçim zorunluluğu yoktur; uygun markup formatını kullanabilirsiniz.

## Examples

Package’ı kullanan standalone example programs `example` dizinine konur. Birden fazla dosya içeren karmaşık examples için her example adına ayrı alt dizin oluşturabilirsiniz. Examples içinde kendi package’ınızın dosyalarını `package:` URI ile import edin; böylece örnek kod package dışından kullanıldığında görünecek import biçimini gösterir.

Package yayımlandığında pub.dev, belirli adlandırılmış example dosyalarından ilk bulduğunu Example tab içinde gösterebilir. Kaynak sayfada önerilen adlar arasında `example/example\[.md\]`, `example\[/lib\]/main.dart`, `example\[/lib\]/\<package_name\>.dart`, `example\[/lib\]/\<package_name\>\_example.dart`, `example\[/lib\]/example.dart` ve `example/README\[.md\]` bulunur.

## Hooks

Build hooks için `hook/build.dart` dosyası kullanılır. Hooks, SDK tarafından build sırasında çalıştırılır ve native assets gibi çıktılar üretebilir. Hook code ve onun gerekli dependencies tanımları package conventions’a uygun biçimde tutulmalıdır.

## Skills

AI coding agent skills, package içinde `skills/` dizininde tutulur. Her skill alt dizini bir `SKILL.md` dosyası içerir. Skill’ler package ile yayımlanacaksa package archive içine girdiklerini doğrulayın; `skills_lint` ile naming, YAML frontmatter ve relative path kurallarını kontrol edin.

# 14. Configuring pub environment variables

*Pub davranışını environment variables ile özelleştirme.*

Environment variables, pub ayarlarını bulunduğunuz ortama göre özelleştirmenize izin verir. Bu sayfada özellikle `PUB_CACHE` ve `PUB_HOSTED_URL` değişkenleri açıklanır.

## PUB_CACHE

Pub dependencies içindeki bazı package dosyalarını pub cache içine indirir. Varsayılan dizin macOS ve Linux üzerinde `\$HOME/.pub-cache`, Windows üzerinde `%LOCALAPPDATA%\Pub\Cache` konumudur. Windows sürümüne göre kesin cache konumu değişebilir. Başka bir konum kullanmak için `PUB_CACHE` environment variable tanımlayın.

``` text
PUB_CACHE=/custom/path/to/pub-cache
```

System package cache hakkında daha fazla bilgi için `dart pub get` komutunun system package cache açıklamasına bakın.

## PUB_HOSTED_URL

Pub, dependencies öğelerini varsayılan olarak pub.dev sitesinden indirir. Belirli bir mirror server kullanmak için `PUB_HOSTED_URL` environment variable tanımlayın:

``` yaml
PUB_HOSTED_URL=https://pub.example.com
```

Private package repository kullanımı için Custom package repositories bölümüne bakın. Şirket ağı veya proxy arkasında çalışırken HTTP proxy environment variables da gerekebilir.

# 15. The pubspec file

*`pubspec.yaml` alanlarının referansı.*

Her pub package, dependencies belirleyebilmek için metadata bilgisine ihtiyaç duyar. Başkalarıyla paylaşılan packages, kullanıcıların package’ı keşfedebilmesi için ek bilgilere de ihtiyaç duyar. Bu metadata, YAML dilinde yazılmış `pubspec.yaml` adlı pubspec dosyasında bulunur.

## Supported fields

Pubspec aşağıdaki top-level alanları destekler. Pub, listede bulunmayan diğer alanları yok sayar. Flutter apps için `pubspec.yaml` içinde environment ve assets yönetimine yönelik ek alanlar bulunabilir. Kendi özel metadata alanınızı ekliyorsanız gelecekteki pub alanlarıyla çakışmayacak benzersiz bir ad seçin; örneğin `bugs` yerine `my_pkg_bugs` kullanın:

| **Alan**                 | **Gereklilik / kullanım**                                                      |
|--------------------------|--------------------------------------------------------------------------------|
| `name`                 | Her package için gereklidir.                                                   |
| `version`              | pub.dev üzerinde hosted edilen packages için gereklidir.                       |
| `description`          | pub.dev üzerinde hosted edilen packages için gereklidir.                       |
| `homepage`             | İsteğe bağlı; package homepage veya source code repository URL’si.             |
| `repository`           | İsteğe bağlı; source code repository URL’si.                                   |
| `issue_tracker`        | İsteğe bağlı; issue tracker URL’si.                                            |
| `documentation`        | İsteğe bağlı; documentation URL’si.                                            |
| `dependencies`         | Dependency yoksa atlanabilir.                                                  |
| `dev_dependencies`     | Dev dependency yoksa atlanabilir.                                              |
| `dependency_overrides` | Dependency override yoksa atlanabilir.                                         |
| `environment`          | Dart 2 itibarıyla gereklidir; SDK constraints burada belirtilir.               |
| `executables`          | İsteğe bağlı; package executables öğelerini PATH üzerinden çalıştırmaya yarar. |
| `platforms`            | İsteğe bağlı; pub.dev üzerinde desteklenen platformları açıkça belirtir.       |
| `publish_to`           | İsteğe bağlı; package’ın nereye yayımlanacağını belirler.                      |
| `funding`              | İsteğe bağlı; geliştirmeyi desteklemek için funding URL listesi.               |
| `false_secrets`        | İsteğe bağlı; secret scanning false positives için allowlist.                  |
| `screenshots`          | İsteğe bağlı; pub.dev sayfasında gösterilecek ekran görüntüleri.               |
| `topics`               | İsteğe bağlı; pub.dev keşif ve arama için konu etiketleri.                     |
| `ignored_advisories`   | İsteğe bağlı; package için geçerli olmayan security advisories kimlikleri.     |
| `hooks`                | İsteğe bağlı; package hooks yapılandırması.                                    |

## Example

Aşağıdaki örnek, yaygın pubspec alanlarının bir arada nasıl kullanılabileceğini gösterir:

``` yaml
name: newtify
description: >-
  Have you been turned into a newt? Would you like to be?
  This package can help. It has all of the
  newt-transmogrification functionality you have been looking
  for.
version: 1.2.3
homepage: https://example-pet-store.com/newtify
documentation: https://example-pet-store.com/newtify/docs

environment:
  sdk: '^3.2.0'

dependencies:
  efts: ^2.0.4
  transmogrify: ^0.4.0

dev_dependencies:
  test: '>=1.15.0 <2.0.0'
```

## Name

`name`, her package için zorunludur ve diğer packages tarafından bu adla referans verilir. Ad tamamen lowercase olmalı; sözcükleri ayırmak için underscore kullanılmalıdır. Yalnızca basic Latin harfleri, Arabic digits ve underscore (`\[a-z0-9\_\]`) kullanın. Ad geçerli bir Dart identifier olmalı; rakamla başlamamalı ve reserved word olmamalıdır. Açık, kısa ve hâlihazırda kullanılmayan bir ad seçin; yayımlamadan önce pub.dev üzerinde arama yapın. Örneğin `my_package` geçerli bir biçimdir.

## Version

Her package bir version taşır. pub.dev üzerinde host edilen package’larda version zorunludur; yalnızca local kullanım için olan package’larda atlanabilir. Atlanırsa package örtük olarak `0.0.0` version kabul edilir. Version, nokta ile ayrılmış üç sayıdan oluşur (örneğin `0.2.43`) ve isteğe bağlı build (`+1`, `+2`, `+hotfix.oopsie`) veya prerelease (`-dev.4`, `-alpha.12`, `-beta.7`, `-rc.5`) suffix taşıyabilir. Her publish işlemi belirli bir version ile yapılır. Yayımlanmış version değiştirilemez; değişiklik yapmak için yeni version yayımlamanız gerekir. Semantic versioning izleyin.

## Description

`description`, kişisel/local packages için isteğe bağlıdır; package’ı pub.dev üzerinde yayımlamayı planlıyorsanız zorunludur ve İngilizce yazılmalıdır. Yaklaşık 60–180 karakter uzunluğunda, package’ın ne yaptığını kısa biçimde anlatan düz metin kullanın. Markdown veya HTML kullanmayın. Kullanıcılar bu açıklamayı package arama sonuçlarında görür; bu nedenle package’ın değerini anlaşılır biçimde özetleyin.

## Homepage

`homepage`, package’ın web sitesine işaret eden isteğe bağlı URL’dir. Hosted packages için bu URL package sayfasında bağlantı olarak gösterilir. Alan isteğe bağlı olsa da `homepage` veya `repository` alanlarından en az birini sağlamanız önerilir; bu, kullanıcıların package’ın nereden geldiğini anlamasına yardımcı olur.

## Repository

`repository`, package’ın source code repository URL’sini belirten isteğe bağlı alandır (örneğin `https://github.com/\<user\>/\<repository\>`). Package pub.dev üzerinde yayımlanmışsa repository URL’si package sayfasında gösterilir. `homepage` gibi, package kaynağının anlaşılmasına yardımcı olur; bu iki alandan en az birini tanımlamanız önerilir.

## Issue tracker

`issue_tracker`, mevcut bug’ların görülebileceği ve yeni bug’ların bildirilebileceği issue tracker URL’sini içerir. `issue_tracker` eksik, ancak `repository` GitHub adresiyse pub.dev varsayılan GitHub issue tracker URL’sini oluşturabilir: `https://github.com/\<user\>/\<repository\>/issues`.

## Documentation

Bazı packages, homepage ve pub tarafından üretilen API reference dışında ayrı documentation sitesine sahiptir. Ek documentation varsa `documentation` alanına URL ekleyin; pub.dev package sayfasında bu bağlantıyı gösterebilir.

## Dependencies and dev_dependencies

`dependencies`, package’ın çalışma zamanı için ihtiyaç duyduğu diğer packages listesidir. `dev_dependencies` yalnızca development, tests, tooling ve code generation sırasında gereken packages içindir. Dependency tanım syntax’ı için Package dependencies bölümüne bakın.

## Executables

Package, doğrudan command line üzerinden çalıştırılabilen scripts sunabilir. Bunları public yapmak için `executables` alanında key/value çiftleri tanımlayın. Key executable adı, value ise `bin` içindeki Dart script adıdır:

``` yaml
executables:
  slidy: main
  fvm:
```

Package `dart pub global activate` ile etkinleştirildikten sonra `slidy` komutu `bin/main.dart` dosyasını, `fvm` komutu `bin/fvm.dart` dosyasını çalıştırır. Value belirtilmezse key’den türetilir.

## Platforms

`platforms`, package’ın hangi platformları desteklediğini açıkça beyan etmek için kullanılır. pub.dev platformları package sayfasında gösterir ve kullanıcılar arama sonuçlarını bu platformlara göre filtreleyebilir. Desteklenen platformları doğru işaretleyin; yalnızca test edilmiş platformları beyan edin.

## Publish_to

`publish_to`, package’ın yayımlanacağı package repository adresini belirtir. Bu alan yoksa varsayılan hedef pub.dev’dir. `publish_to: none` yazmak, package’ın yanlışlıkla yayımlanmasını engeller.

## Funding

`funding`, kullanıcıların package geliştirilmesini destekleyebileceği URL’lerin listesini belirtir. pub.dev üzerinde bu bağlantılar package sayfasında gösterilebilir.

``` yaml
funding:
  - https://www.buymeacoffee.com/example_user
  - https://www.patreon.com/some-account
```

## False_secrets

Package publish edilirken pub, yayımlanacak dosyalarda secret credentials, API keys veya cryptographic keys sızıntısı olup olmadığını kontrol eder. Olası bir sızıntı tespit edilirse uyarır ve publish işlemini reddeder. Leak detection kusursuz değildir. False positives önlemek için belirli dosyaları `false_secrets` altında gitignore patterns biçiminde allowlist’e ekleyebilirsiniz.

``` yaml
false_secrets:
  - /lib/src/hardcoded_api_key.dart
  - /test/localhost_certificates/*.pem
```

> **False secrets uyarısı**
>
> Leak detection’a güvenerek credential yönetimini ihmal etmeyin. Sınırlı patterns kümesiyle yaygın hataları tespit etmeye çalışır. Credentials yönetimi, yanlışlıkla sızan credentials öğelerinin iptal edilmesi ve secret koruması package maintainer sorumluluğundadır.

## Screenshots

Package, widget veya diğer visual elements örneklerini pub.dev package sayfasında screenshots ile sergileyebilir. `screenshots` alanında en fazla 10 screenshot tanımlanabilir. Logo veya branding görsellerini bu alana eklemeyin. Her screenshot bir `description` ve bir `path` içerir; açıklama, görselin ne gösterdiğini en fazla 160 karakter içinde belirtmelidir. PNG, JPG, GIF ve WebP gibi desteklenen formatları ve dosya boyutu sınırlarını dikkate alın; kaynak sayfada screenshot başına boyut sınırı 4 MB olarak belirtilir.

``` yaml
screenshots:
  - description: The main screen of the application.
    path: images/main-screen.png
```

## Topics

`topics`, package’ı pub.dev üzerinde daha kolay keşfedilebilir kılmak için konu etiketleri tanımlar. Package’ın gerçek işlevini açıklayan ilgili topics kullanın; alakasız etiketlerle arama sonuçlarını yanıltmayın.

## Ignored_advisories

Bir package’ın dependency’si security advisory’den etkileniyorsa pub dependency resolution sırasında uyarı verir. Bazı advisory’ler package’ınızla ilgili olmayabilir. Bu durumda `ignored_advisories` alanına ilgili advisory identifier ekleyerek uyarının bastırılmasını sağlayabilirsiniz. Bu alan yalnızca package açısından gerçekten geçersiz olan uyarılar için kullanılmalıdır.

``` yaml
name: myapp
dependencies:
  foo: ^1.0.0
ignored_advisories:
  - GHSA-4rgh-jx4f-qfcq
```

## Hooks

`hooks`, package tarafından kullanılan build ve link hooks yapılandırmasını belirtir. Build hooks, native assets oluşturma veya indirme; link hooks ise native assets kullanımını optimize etme gibi görevlerde kullanılır. Hooks için Dart SDK sürüm gereksinimlerini ve Hooks rehberindeki dosya düzenini izleyin.

## SDK constraints

Package, çalışabileceği Dart SDK sürümlerini top-level `environment` alanındaki `sdk` constraint ile belirtir. Dart 2 sonrasında SDK constraint zorunludur. Version constraint syntax’ı dependencies için kullanılan syntax ile aynıdır.

``` yaml
environment:
  sdk: ^3.0.0
```

Dart 2.0 sonrasında eklenmiş bir language feature kullanıyorsanız alt constraint, o feature’ın tanıtıldığı SDK sürümüne eşit veya daha yüksek olmalıdır. Pub, kurulu Dart SDK ile uyumlu package sürümünü bulmaya çalışır. SDK constraint’i yoksa `dart pub get` hata verir.

# 16. Troubleshooting pub

*Pub kullanırken karşılaşılabilecek yaygın hatalar ve çözüm yolları.*

## Getting a “403” error when publishing a package

`pub publish` çalıştırırken aşağıdaki hata alınabilir:

``` yaml
HTTP error 403: Forbidden
...
You aren't an uploader for package '<foo>'
```

Bu sorun, package’ı yayımlama izni bir account’a verilmişken pub client’ın başka bir account ile kimlik doğrulaması yapması durumunda ortaya çıkabilir. Pub authentication sürecini sıfırlamak için pub credentials dosyasını silebilirsiniz.

### Linux

`XDG_CONFIG_HOME` tanımlıysa:

``` bash
$ rm $XDG_CONFIG_HOME/dart/pub-credentials.json
```

Tanımlı değilse:

``` bash
$ rm $HOME/.config/dart/pub-credentials.json
```

### macOS

``` bash
$ rm "$HOME/Library/Application Support/dart/pub-credentials.json"
```

### Windows

Command Prompt kullanıyorsanız:

``` bash
$ del "%APPDATA%\dart\pub-credentials.json"
```

PowerShell kullanıyorsanız:

``` bash
$ Remove-Item -Path "$env:APPDATA\dart\pub-credentials.json"
```

Dart 2.14 veya daha eski sürümlerde bunun yerine `PUB_CACHE` içindeki `credentials.json` dosyası silinmelidir.

## UnauthorizedAccess / uploader permission

`UnauthorizedAccess` veya uploader olmadığınızı belirten bir hata alırsanız doğru Google Account ile giriş yaptığınızı ve package için uploader olarak listelendiğinizi kontrol edin. Package admin sayfasından izinleri kontrol edin. Verified publisher kullanılıyorsa ilgili publisher üyeliğini doğrulayın.

## HttpException, network errors and proxy configuration

Pub, package repository ile iletişim kuramadığında `HttpException`, socket error veya benzeri network hataları görülebilir. İnternet bağlantınızı, DNS erişimini, kurumsal firewall kurallarını ve proxy ayarlarını kontrol edin. Şirket ağı arkasında çalışıyorsanız HTTP proxy environment variables tanımlamak gerekebilir.

**Linux / macOS örneği**

``` yaml
export https_proxy=http://proxy.example.com:8080
export http_proxy=http://proxy.example.com:8080
```

**Windows Command Prompt örneği**

``` yaml
set HTTP_PROXY=http://proxy.example.com:8080
set HTTPS_PROXY=http://proxy.example.com:8080
```

**Windows PowerShell örneği**

``` bash
$env:HTTP_PROXY = "http://proxy.example.com:8080"
$env:HTTPS_PROXY = "http://proxy.example.com:8080"
```

## Localhost unreachable after sign-in

Container veya SSH ortamında pub.dev sign-in akışından sonra tarayıcının açtığı localhost callback adresine erişilemeyebilir. Bu durumda pub komutunu terminalde çalıştırın, ekrandaki authentication bağlantısını tarayıcıda açın, Google ile giriş yapın ve yönlendirilen localhost URL’sini aynı host üzerinde terminale aktarın. Uzak container ile yerel bilgisayar farklı ağ bağlamındaysa localhost adresinin hangi makineye ait olduğunu kontrol edin.

## Socket errors

Socket error, genellikle ağ bağlantısı bulunmadığını veya ISP / firewall / proxy yapılandırmasının bağlantıyı engellediğini gösterir. Başka bir ağdan test edin, firewall allowlist kurallarını ve DNS çözümlemesini kontrol edin. Kurumsal ağda pub.dev ve ilgili package host’larına erişim izni gerekebilir.

## Antivirus / firewall software

Bazı güvenlik yazılımları pub.dev bağlantılarını engelleyebilir veya TLS bağlantısına müdahale edebilir. Kaynak dokümantasyon, Kaspersky kullanan belirli durumlar için pub.dev ve pub.dartlang.org alan adlarının trusted zone içine eklenmesini önerir. Bu ayarı yalnızca kurumunuzun güvenlik politikasına uygunsa ve yazılım üreticisinin güncel yönergelerini izleyerek yapın.

# 17. Verified publishers

*pub.dev üzerinde publisher identity doğrulaması.*

pub.dev verified publisher badge, package publisher kimliğinin pub.dev tarafından doğrulandığını gösterir. Örneğin `dart.dev`, Google Dart team tarafından desteklenen packages için verified publisher’dır.

## Where the badge appears

Verified publisher badge, verified publisher tarafından yayımlanan packages yanında şu alanlarda gösterilir:

- Package search results.

- Package detail pages.

- Publisher profile pages.

- pub.dev front page.

Her publisher’ın, kendisine ait packages listesini ve publisher contact email gibi ek bilgileri gösteren bir sayfası bulunur. Publisher sayfasını ziyaret etmek için badge yanında görünen publisher identity bağlantısını seçin.

## How publisher identity is verified

Verified publisher oluştururken domain name ile publisher ilişkilendirilir. Domain sahipliği, Google Search Console üzerinden DNS tabanlı doğrulama ile kontrol edilir. Bu nedenle doğrulama işlemini yapan hesabın ilgili domain için Search Console Domain Property üzerinde uygun yetkiye sahip olması gerekir.

## Domain ownership and publisher access

Domain name doğrulaması publisher oluşturma sürecinde yapılır. Domain kontrolünün sonradan kaybedilmesi publisher owner erişimini otomatik olarak ortadan kaldırmaz. Aynı domain’i daha sonra satın alan başka bir kişi, sırf domain’i elde ettiği için mevcut publisher hesabının owner yetkilerini kazanmaz. Publisher transferi, mevcut publisher owner tarafından yönetilmelidir.

## Create a verified publisher

Yeni verified publisher oluşturmak için pub.dev üzerinde Google Account ile oturum açın, user menu içinden \*\*Create Publisher\*\* seçeneğini seçin, domain adını girin, publisher oluşturun ve Google Search Console doğrulamasını tamamlayın. Kuruluş içinde erişimin sürekliliği için birden fazla üyeyi publisher’a davet edin. Ayrıntılı adımlar Publishing packages bölümündeki “Create a verified publisher” alt başlığında bulunur.

# 18. Security advisories

*Dart packages içindeki güvenlik açıklarının bildirilmesi ve kullanıcılara duyurulması.*

Security advisories, software vulnerabilities hakkında bilgi raporlamak için kullanılır. Pub, Dart ve Flutter packages için security advisories yayımlarken GitHub Advisory Database kullanır.

## Create a security advisory

Bir GitHub repository’si için advisory oluşturmak üzere GitHub’ın repository security advisory reporting mekanizmasını kullanın. Önce draft security advisory oluşturulur. GitHub tarafından incelenen advisory daha sonra merkezi advisory database içine alınır.

## Security advisories in the pub client

Pub client, dependency resolution sırasında security advisories bilgilerini gösterir. Örneğin `dart pub get` çalıştırıldığında etkilenmiş dependency ve advisory bağlantısı aşağıdaki gibi raporlanabilir:

``` bash
$ dart pub get
Resolving dependencies...
http 0.13.0 (affected by advisory: [^0], 1.2.0 available)
Got dependencies!

Dependencies are affected by security advisories:
  [^0]: https://github.com/advisories/GHSA-4rgh-jx4f-qfcq
```

Bu uyarıyı gördüğünüzde advisory bağlantısını açın, etkilenen version aralığını ve açıklamayı inceleyin. Güvenlik açığından etkilenmeyen bir sürüme geçmek için package dependency’sini yükseltin ve testlerinizi çalıştırın.

## Ignoring advisories

Bazı advisory’ler package için geçerli olmayabilir. Böyle bir durumda root package `pubspec.yaml` içindeki `ignored_advisories` alanına advisory identifier ekleyebilirsiniz. Örneğin:

``` yaml
name: myapp
dependencies:
  foo: ^1.0.0
ignored_advisories:
  - GHSA-4rgh-jx4f-qfcq
```

Bu allowlist yalnızca package açısından gerçekten uygulanmayan advisory’ler için kullanılmalıdır. Güvenlik açığı gerçekse uyarıyı bastırmak yerine etkilenen dependency’yi düzeltin.

# 19. Package versioning

*Pub’un package version’larını ve dependency compatibility ilişkilerini ele alış biçimi.*

Pub package manager, versioning sürecinde yardımcı olur. Bu bölüm, versioning yaklaşımının arka planını ve pub’un tasarımını açıklar. İleri düzey bilgi niteliğindedir; pub komutlarını günlük kullanım için öğrenmek isteyenler diğer Pub documentation sayfalarına bakabilir.

Modern software development, özellikle web development, çok sayıda mevcut kodu tekrar kullanır. Bu kodlar geliştiricinin kendi önceki projelerinden veya üçüncü taraf framework ve utility libraries gibi kaynaklardan gelebilir. Bir uygulama onlarca package’a bağımlı olabilir. Kod tekrar kullanımı güçlüdür; ancak kontrolünüzde olmayan bir package değiştiğinde uygulamanızın bozulma riski doğar. Versioning, bu değişiklikleri yönetmek ve uyumluluk ilişkisini açıklamak için kullanılır.

## Immutable versions

Package version’ları immutable kabul edilir. Bir package belirli bir version numarasıyla yayımlandıktan sonra aynı version’ın içeriği değiştirilmemelidir. Aynı name ve version ikilisi, herkes için aynı package içeriğini tanımlamalıdır. Değişiklik yapmak için yeni bir version yayımlanır. Bu kural, reproducible builds ve dependency çözümlemesinin güvenilir olması için önemlidir.

## The dependency graph

Bir application birçok package’a doğrudan dependency tanımlayabilir; bu package’ların her biri başka packages öğelerine bağlı olabilir. Böylece transitive dependencies içeren bir dependency graph oluşur. Pub, graph içindeki tüm version constraints değerlerini karşılayan bir version combination arar. Bir package için yalnızca bir sürüm seçilmesi gerekir; aynı graph içinde aynı package’ın iki farklı version’ını kullanmak genel çözüm olarak desteklenmez.

## Semantic versioning

Semantic versioning, version numarasını `MAJOR.MINOR.PATCH` biçiminde yorumlar. Genel beklenti şöyledir:

| **Bileşen** | **Beklenen değişiklik**                          |
|-------------|--------------------------------------------------|
| MAJOR       | Backward compatibility bozan API değişiklikleri. |
| MINOR       | Backward-compatible yeni functionality.          |
| PATCH       | Backward-compatible bug fixes.                   |

Dart packages semantic versioning kullanır. `1.0.0` veya daha yüksek sürümlerde major artışı breaking change işareti olarak değerlendirilir. `0.x.y` gibi 1.0 öncesi sürümlerde API henüz kararlı kabul edilmediğinden minor artışı da uyumluluk sınırını değiştirebilir. Caret constraints bu nedenle 1.0 öncesi sürümlerde bir sonraki minor sınırına kadar izin verir.

## Version constraints and compatibility

Package maintainer, pubspec içinde bir dependency için uyumlu olduğunu düşündüğü version range’i belirtir. Bu aralık, package’ın kullandığı API’lerle ve desteklediği SDK sürümleriyle uyumlu olmalıdır. Geniş bir aralık kullanmak consumer flexibility sağlar; ancak yalnızca gerçekten uyumlu ve test edilmiş sürümler aralığa alınmalıdır.

Bir uygulama ve başka bir application aynı package’ı kullanıyor olabilir; fakat kendi dependency graph’ları farklı olduğundan pub bu uygulamalar için farklı uyumlu sürümler seçebilir. Version constraint, tek başına tüm dünyada tek sürüm kullanılması gerektiğini söylemez; her graph için çözümleyicinin kabul ettiği sürümü sınırlar.

## Exported dependencies and constraints

Bir package başka bir package’ın type’larını public API üzerinden export ediyorsa veya public API imzalarında kullanıyorsa, o dependency’nin version constraint’i package’ın kendi compatibility sözleşmesinin bir parçası hâline gelir. Package maintainer, export ettiği API’lerin uyumlu olduğu dependency sürümlerini doğru tanımlamalıdır. Dependency’nin public API’ye etkisi yoksa normal implementation dependency’si olarak ele alınabilir; ancak consumer’ın compile-time ihtiyaçları gözden kaçırılmamalıdır.

## Lockfiles

`pubspec.lock`, belirli bir application dependency graph’ı için çözümlenen kesin version’ları kaydeder. Application package’larda lockfile source control’a eklenerek ekip üyelerinin aynı dependency setini kullanması sağlanır. Reusable library packages için lockfile, consumer’ın çözümlemesini belirlemez; consumer kendi graph’ına göre uygun sürümü çözer.

## Versioning and content hashes

Pub, hosted package versions için content hash bilgisi kullanarak lockfile ile indirilen package içeriğinin tutarlılığını kontrol edebilir. Aynı name ve version’ın içeriğinin beklenmedik biçimde değişmesi integrity sorunu gösterebilir. Pub bu durumda uyarı verir ve lockfile içindeki content hash bilgisinin güncellenmesi gerektiğini belirtebilir. Package version’larının immutable kalması, bu tür doğrulamaların anlamlı olması için gereklidir.

## Choosing and publishing versions

Yeni bir release hazırlarken semantic versioning kurallarına göre MAJOR, MINOR veya PATCH artışına karar verin. Prerelease suffix kullanıyorsanız kullanıcıların bu version’ları almak için uygun constraint tanımlaması gerektiğini unutmayın. Yayımlanmış version’ı değiştirmeyin; hata düzeltmesi gerekiyorsa yeni bir version yayımlayın. Pub.dev policy ve package publishing kurallarını izleyin.

# 20. Custom package repositories

*Pub ile üçüncü taraf package repositories kullanma.*

`dart pub` tool, üçüncü taraf package repositories kullanımını destekler. Package repository, `dart pub` tarafından tüketilmek üzere Dart packages barındıran bir server’dır. Varsayılan repository olan pub.dev, public Dart packages yayımlanmasını sağlamak için Dart team tarafından işletilir. Bir repository, `https://dart-packages.example.com/` gibi hosted URL ile tanımlanır.

Custom package repository şu senaryolarda yararlı olabilir:

> 1\. Bir kuruluş içinde internal proprietary packages paylaşmak.
>
> 2\. Enterprise ortamlarında dependencies üzerinde sıkı kontrol sağlamak.
>
> 3\. Public internet erişimi olmayan secure environments içinde packages barındırmak.

Private packages barındırmak için Git dependencies de kullanılabilir. Ancak `dart pub`, Git repository üzerinde version resolution yapmaz; Git repository’nin belirli bir revision’ını fetch eder. Çok sayıda geliştiricinin birlikte çalıştığı durumlarda private package repository tercih edilebilir.

## Authenticating with a custom package repository

Custom package repositories çoğunlukla authentication gerektiren private repositories’dir. `dart pub`, repository isteklerine secret token ekleyerek kimlik doğrulaması yapar. Token repository yöneticisinden alınır ve elle veya environment variable aracılığıyla tanımlanabilir.

### Manually add a token

Token’ı elle tanımlamak için `dart pub token add` komutunu kullanın. Komut token girmenizi ister:

``` bash
$ dart pub token add https://dart-packages.example.com
Enter secret token: [enter secret token]
Requests to "https://dart-packages.example.com" will now be authenticated using the secret token.
```

### Using an environment variable

Secret token’ı environment variable içinde saklamak, özellikle CI/CD ortamlarında token değerini source code içine yazmaktan kaçınmaya yardımcı olur. Token ekleme komutunun `--env-var` seçeneği, token’ın belirtilen environment variable’dan okunmasını sağlar:

``` bash
$ dart pub token add https://dart-packages.example.com --env-var PRIVATE_PUB_TOKEN
```

Environment variable değerini shell veya CI secrets yönetimi üzerinden güvenli biçimde tanımlayın; token’ı repository’ye commit etmeyin.

## Retrieving dependencies

Custom repository’den dependency almak için hosted descriptor kullanabilir veya `dart pub add --hosted` komutunu çalıştırabilirsiniz:

``` bash
$ dart pub add example_package --hosted https://dart-packages.example.com
```

``` yaml
dependencies:
  example_package:
    hosted: https://dart-packages.example.com
    version: ^1.4.0
```

## Using multiple package repositories

Her dependency için hosted URL belirtilerek farklı repositories üzerinden package edinilebilir. Örneğin `retry` pub.dev’den, `example_package` ise private repository’den alınabilir:

``` yaml
dependencies:
  # package retry is fetched from pub.dev (the default package repository)
  retry: ^3.0.0
  # package example_package is fetched from the private package repository
  example_package:
    hosted: https://dart-packages.example.com
    version: ^1.4.0
```

Bu yaklaşım, private packages öğelerini private repository’de tutarken public dependencies öğelerini pub.dev’den kullanmanıza olanak verir. Ancak aynı package adının farklı repositories içinde bulunması transitive dependency conflicts oluşturabilir. Örneğin `retry`, `meta` package’ını pub.dev’den isterken `example_package` aynı adlı package’ı private repository’den isteyebilir. Private repository’ye package mirror ediyorsanız çoğu durumda ilgili transitive dependencies öğelerini de mirror etmek gerekir; ayrıca package dependency definitions ayarlanmalıdır. pub.dev, public package’ların herkes tarafından kullanılabilmesi için custom hosted dependencies veya Git dependencies içeren package’ların pub.dev’ye yayımlanmasına izin vermez; bu tür package’lar kendi custom repository’nize yayımlanabilir.

Yayımlanan packages için pub.dev, başka hosted repositories veya Git dependencies kullanımı konusunda kısıtlamalar uygular. Private repository kendi policy’si içinde bu tür dependency’lere izin verebilir; repository ve package publishing kurallarını ayrı ayrı inceleyin.

## Publishing to a custom package repository

Private package’ı yanlışlıkla pub.dev üzerine yayımlamamak için geliştirme sürecinin başında `publish_to` alanını belirlemek iyi bir uygulamadır. Özel repository için pubspec en azından şöyle görünür:

``` yaml
name: example_package
version: 1.0.0
# Ensures the package is published to https://dart-packages.example.com
publish_to: https://dart-packages.example.com
```

Yeni version yayımlamak için `dart pub publish` kullanılır:

``` bash
$ dart pub publish
Publishing example_package 1.0.0 to https://dart-packages.example.com
|-- CHANGELOG.md
|-- LICENSE
|-- README.md
|-- lib
| '-- example_package.dart
'-- pubspec.yaml
```

Private repository kullanmıyor olsanız bile `publish_to: none` belirtebilirsiniz. Bu ayar, package’ın kazara yayımlanmasını engeller.

``` yaml
publish_to: none
```

## Overriding the default package repository

Varsayılan olarak `dart pub`, hosted dependency syntax ile başka bir repository belirtilmediği sürece dependencies öğelerini pub.dev’den indirir ve packages öğelerini pub.dev’ye yayımlar. Varsayılan package repository, `PUB_HOSTED_URL` environment variable ile değiştirilebilir. Bu yaklaşım, tüm packages veya pub.dev’nin bir alt kümesini private repository’ye mirror eden ve restricted network ortamında çalışan kuruluşlar için yararlı olabilir.

``` yaml
PUB_HOSTED_URL=https://dart-packages.example.com
```

## Setting up a custom package repository

Kendi custom package repository’nizi yazmak için Hosted Pub Repository Specification Version 2 içinde açıklanan REST API’yi uygulamanız gerekir. Repository, pub client’ın beklediği package metadata, versions, archive indirme ve publish endpoint’lerini sağlamalıdır. Specification ayrıntıları için Dart repository specification bağlantısını inceleyin.

## Custom package repository services

Dart dokümantasyonu, kendi repository’nizi host edip maintain etme yükünü azaltan, token authentication destekli hazır hizmetler listeler. Hizmet sağlayıcıları şunlardır:

- Cloudsmith — https://cloudsmith.io/

- Inedo ProGet — https://inedo.com/proget

- JFrog Artifactory — https://jfrog.com/artifactory/

- OnePub Dart Repository — https://onepub.dev/

- Publy — https://publy.dev/

- GLPub.dev — https://glpub.dev/

Kuruluşunuzun gereksinimlerine göre authentication, version immutability, audit logging, retention, CI integration ve erişim kontrolünü karşılaştırın.

# Uygulamalı kontrol listesi

Bir Dart package geliştirirken veya yayımlarken aşağıdaki kontrol listesi, bu dokümanda açıklanan resmi süreçleri gözden geçirmenize yardımcı olur:

- [ ] `pubspec.yaml` içindeki name, version, description ve environment alanları doğru mu?

- [ ] Runtime dependencies ile dev_dependencies doğru ayrılmış mı?

- [ ] Public libraries `lib` içinde, implementation code `lib/src` içinde mi?

- [ ] Public executables `bin` içinde mi ve `executables` alanında tanımlı mı?

- [ ] Tests, integration tests, examples ve documentation uygun dizinlerde mi?

- [ ] `README.md`, `CHANGELOG.md` ve `LICENSE` dosyaları hazır mı?

- [ ] API değişiklikleri için data-driven fixes ve golden tests gerekiyor mu?

- [ ] Native assets kullanılıyorsa build hooks, link hooks ve FFI declarations test edildi mi?

- [ ] Package ile skills dağıtılıyorsa `skills_lint` kontrolleri geçti mi?

- [ ] Version constraints gerçek compatibility aralığını ifade ediyor mu?

- [ ] `dart pub outdated`, `dart pub downgrade`, `dart analyze` ve `dart test` kontrolleri yapıldı mı?

- [ ] Security advisories ve transitive dependencies kontrol edildi mi?

- [ ] Private package ise `publish_to` ve repository authentication doğru mu?

- [ ] `dart pub publish --dry-run` çıktısı gözden geçirildi mi?

# Resmî kaynakça

Aşağıdaki bağlantılar, bu çeviride izlenen resmî Dart dokümantasyon sayfalarıdır. Sayfa içindeki güncellemeler, code snippets, version notes ve lisans bildirimleri için her zaman orijinal sayfayı esas alın.

**1. How to use packages —** [<u>https://dart.dev/tools/pub/packages</u>](https://dart.dev/tools/pub/packages)

**2. Creating packages —** [<u>https://dart.dev/tools/pub/create-packages</u>](https://dart.dev/tools/pub/create-packages)

**3. Packaging and distributing Dart CLI tools —** [<u>https://dart.dev/tools/cli-distribution</u>](https://dart.dev/tools/cli-distribution)

**4. Publishing packages —** [<u>https://dart.dev/tools/pub/publishing</u>](https://dart.dev/tools/pub/publishing)

**5. Data-driven fixes —** [<u>https://dart.dev/tools/pub/data-driven-fixes</u>](https://dart.dev/tools/pub/data-driven-fixes)

**6. Writing package pages —** [<u>https://dart.dev/tools/pub/writing-package-pages</u>](https://dart.dev/tools/pub/writing-package-pages)

**7. Pub workspaces (monorepo support) —** [<u>https://dart.dev/tools/pub/workspaces</u>](https://dart.dev/tools/pub/workspaces)

**8. Hooks —** [<u>https://dart.dev/tools/hooks</u>](https://dart.dev/tools/hooks)

**9. Ship skills with packages —** [<u>https://dart.dev/tools/pub/package-skills</u>](https://dart.dev/tools/pub/package-skills)

**10. Commonly used packages —** [<u>https://dart.dev/resources/useful-packages</u>](https://dart.dev/resources/useful-packages)

**11. Dart team packages —** [<u>https://dart.dev/resources/dart-team-packages</u>](https://dart.dev/resources/dart-team-packages)

**12. Package dependencies —** [<u>https://dart.dev/tools/pub/dependencies</u>](https://dart.dev/tools/pub/dependencies)

**13. Package layout conventions —** [<u>https://dart.dev/tools/pub/package-layout</u>](https://dart.dev/tools/pub/package-layout)

**14. Configuring pub environment variables —** [<u>https://dart.dev/tools/pub/environment-variables</u>](https://dart.dev/tools/pub/environment-variables)

**15. The pubspec file —** [<u>https://dart.dev/tools/pub/pubspec</u>](https://dart.dev/tools/pub/pubspec)

**16. Troubleshooting pub —** [<u>https://dart.dev/tools/pub/troubleshoot</u>](https://dart.dev/tools/pub/troubleshoot)

**17. Verified publishers —** [<u>https://dart.dev/tools/pub/verified-publishers</u>](https://dart.dev/tools/pub/verified-publishers)

**18. Security advisories —** [<u>https://dart.dev/tools/pub/security-advisories</u>](https://dart.dev/tools/pub/security-advisories)

**19. Package versioning —** [<u>https://dart.dev/tools/pub/versioning</u>](https://dart.dev/tools/pub/versioning)

**20. Custom package repositories —** [<u>https://dart.dev/tools/pub/custom-package-repositories</u>](https://dart.dev/tools/pub/custom-package-repositories)

# Lisans bilgisi

Dart documentation sayfalarının alt kısmında, aksi belirtilmedikçe site içeriğinin Creative Commons Attribution 4.0 International (CC BY 4.0) lisansı kapsamında olduğu; code samples için 3-Clause BSD License uygulandığı belirtilir. Bu dokümanın metin çevirisi ve özgün şemaları, ilgili kaynak sayfaların atfıyla hazırlanmıştır. Üçüncü taraf logosu, ekran görüntüsü veya başka bir görsel için ayrı lisans bildirimi bulunabilir; bu nedenle görsel kullanımlarında ilgili varlığın kendi lisansını kontrol edin.

*Atıf: Dart documentation, “Packages” ve ilişkili Pub reference sayfaları, https://dart.dev/ — erişim tarihi 21 Kasım 2026.*
