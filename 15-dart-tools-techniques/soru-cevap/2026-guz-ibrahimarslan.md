# Dart Tools & Techniques (Araçlar ve Teknikler) — Pekiştirme Soruları (IbrahimARSLAN)

**Mobil Programlama I · IbrahimARSLAN** · Konu: Dart Tools & Techniques (`dart` komut satırı aracı, `dart compile`, `analysis_options.yaml` ile statik analiz, Dart DevTools, `webdev`, `build_runner`)

Bu dokümanda **Dart Tools & Techniques** konusuyla ilgili 2 çoktan seçmeli (test) ve 2 açık uçlu pekiştirme sorusu ve cevapları yer almaktadır.

---

## 📝 Bölüm 1: Çoktan Seçmeli Sorular (Test)

### 1. Soru (Komut Satırı Araçları / `dart compile` Alt Komutları)

Dart'ta `dart compile` komutunun alt komutlarıyla ilgili aşağıdaki ifadelerden hangisi doğrudur?

A) `exe` alt komutu bağımsız bir çalıştırılabilir dosya üretir; ancak çıktı Dart çalışma zamanını içermediği için yalnızca `dartaotruntime` ile çalıştırılabilir.  
B) `aot-snapshot` alt komutu, makine koduna derlenmiş ve Dart çalışma zamanı içermeyen, mimariye özgü bir modül üretir; bu modül `dartaotruntime` komutuyla çalıştırılır.  
C) `aot-snapshot` alt komutu, kaynak kodun taşınabilir (mimariden bağımsız) bir ara temsilini üretir.  
D) `jit-snapshot` alt komutu, programı hiç çalıştırmadan yalnızca AOT derleyicisiyle makine koduna çevirir.  
E) Bir Dart programı `dart run` ile çalıştırılabilmesi için önce mutlaka `dart compile` ile derlenmiş olmalıdır.  

**Doğru Cevap:** **B**  
*Açıklama:* `aot-snapshot` çıktısı mimariye özgü, makine koduna derlenmiş ve çalışma zamanı içermeyen bir AOT modülüdür (`myapp.aot`); `dartaotruntime bin/myapp.aot` ile çalıştırılır. Çalışma zamanını (küçük bir Dart runtime) içeren alt komut `exe`'dir (A yanlış). Taşınabilir ara temsili `kernel` üretir (C yanlış). `jit-snapshot`, bir eğitim (training) çalıştırmasında yürütülen kodun optimize temsilini de içerir (D yanlış). Dart programlarını çalıştırmadan önce derlemek gerekmez; geliştirme sırasında JIT derleyicisini kullanan `dart run` yeterlidir (E yanlış).

---

### 2. Soru (Statik Analiz / `analysis_options.yaml` ve `include`)

Bir projenin `analysis_options.yaml` dosyasında aşağıdaki gibi bir `include:` listesi vardır ve `three.yaml` dosyası kendi içinde `include: two.yaml` satırını barındırmaktadır:

```yaml
include:
  - one.yaml
  - three.yaml
```

Analizör seçenekleri nasıl birleştirir?

A) Yerel dosyadaki `linter: rules:` bölümü, dahil edilen dosyalardaki tüm kuralları siler; yalnızca yerel kurallar geçerli olur.  
B) Dahil edilen dosyalar listenin tersi sırayla uygulanır; böylece listedeki ilk dosya en son uygulanır ve son söz sahibi olur.  
C) `include:` alanı yalnızca tek bir dosya kabul eder; birden çok dosya için her dizinde ayrı bir `analysis_options.yaml` gerekir.  
D) Seçenekler sırayla `one.yaml`, `two.yaml`, `three.yaml` ve en son yerel dosya uygulanır; yerel dosya dahil edilenleri geçersiz kılar, uyumlu ayarlar birleştirilir.  
E) `package:` URI'si ile göreli yol aynı `include:` listesinde birlikte kullanılamaz.  

**Doğru Cevap:** **D**  
*Açıklama:* Analizör, listedeki ilk dosyayı (ve onun dolaylı olarak dahil ettiklerini) değerlendirir, sonraki dosyaları sırayla uygulayarak yeni seçenekler ekler ya da çakışanları geçersiz kılar; en sonda doğrudan geçerli dosyada tanımlanan seçenekler önceliklidir. Uyumlu ayarlar birleştirilir, tüm bölümler değiştirilmez (A yanlış). Birden çok dosya liste olarak verilebilir ve `package:` URI'si ile göreli yol (ör. `../team_options.yaml`) birlikte kullanılabilir (C ve E yanlış).

---

## ✍️ Bölüm 2: Açık Uçlu (Klasik) Sorular

### 3. Soru (Hata Ayıklama / Dart DevTools ile Komut Satırı Uygulaması)

Bir Dart komut satırı uygulamasını Dart DevTools ile incelemek için hangi komut kullanılır, DevTools'a nasıl bağlanılır ve uygulama yeniden çalıştırıldığında neden yeni bir bağlantıya ihtiyaç duyulur? Ayrıca DevTools'un tüm uygulama türlerinde kullanılabilen iki aracını belirtiniz.

**Cevap:**  
`dart run --observe main.dart` komutuyla uygulama başlatılır (isteğe bağlı olarak `--pause-isolates-on-start` bayrağı, çalıştırmanın başında otomatik duraklama sağlar). Çıktıdaki **Dart DevTools debugger and profiler** URL'si kopyalanıp Chrome'un adres çubuğuna yapıştırılır. Bu URL bir güvenlik belirteci (token) içerir ve her çalıştırmada farklıdır; bu yüzden uygulama durdurulup yeniden çalıştırılırsa yeni URL ile bağlanmak gerekir. Tüm uygulama türlerinde kullanılabilen araçlar yalnızca **Debugger** ve **Logging view**'dur.

---

### 4. Soru (Web Geliştirme / `webdev` ve `build_runner`)

`webdev serve` ile `webdev build` komutları arasındaki temel fark nedir? `webdev` kullanabilmek için projenin `dev_dependencies` bölümünde hangi paketler bulunmalıdır?

**Cevap:**  
`webdev serve`, uygulamayı varsayılan olarak `localhost:8080` adresinde sunan ve kaynak değişikliklerini izleyen bir geliştirme sunucusudur; hata ayıklamayı kolaylaştıran, artımlı (incremental) güncellemeleri destekleyen geliştirme derleyicisini kullanır (yalnızca Chrome desteklenir). `webdev build` ise varsayılan olarak üretim derleyicisiyle uygulamanın dağıtılabilir, küçültülmüş (minified) tek bir JavaScript dosyalı sürümünü üretir (ör. `webdev build --output web:build`). Gerekli paketler `build_runner` ile `build_web_compilers`'dır; uygulama test edilecekse ayrıca `build_test` de gerekir.
