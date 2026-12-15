/// Örnek "hasta" dosyaları (APP_SPEC sırasıyla).
///
/// Her kaynak, `example/hastalar/` altındaki aynı adlı dosyanın BİREBİR
/// kopyasıdır (CLI demosu için); `test/engine/samples_test.dart` bunu denetler.
library;

import 'models.dart';

const List<SamplePatient> samplePatients = [
  SamplePatient(
    id: 'sepet',
    nameTr: 'Alışveriş Sepeti',
    complaintTr: 'Stil sorunları, gereksiz new ve kullanılmayan değişken',
    fileName: 'sepet.dart',
    source: sepetSource,
  ),
  SamplePatient(
    id: 'kirik_kemik',
    nameTr: 'Kırık Kemik',
    complaintTr: 'Sözdizimi hatası: eksik ; ve kapanmamış parantez',
    fileName: 'kirik_kemik.dart',
    source: kirikKemikSource,
  ),
  SamplePatient(
    id: 'sessiz_hata',
    nameTr: 'Sessiz Hata',
    complaintTr: 'Boş catch, ölü kod ve kurala uymayan tür adı',
    fileName: 'sessiz_hata.dart',
    source: sessizHataSource,
  ),
  SamplePatient(
    id: 'receteli',
    nameTr: 'Reçeteli Hasta',
    complaintTr: '// ignore yorumlarıyla susturulmuş bulgular',
    fileName: 'receteli.dart',
    source: receteliSource,
  ),
  SamplePatient(
    id: 'saglikli',
    nameTr: 'Sağlıklı',
    complaintTr: 'Şikâyet yok: temiz kod',
    fileName: 'saglikli.dart',
    source: saglikliSource,
  ),
];

/// Alışveriş Sepeti — `sepet.dart`
const sepetSource = r'''
// Alışveriş sepeti: ara toplamı, kupon indirimini ve KDV'yi hesaplar.
class SepetOgesi {
  SepetOgesi(this.ad, this.birimFiyat, this.adet);

  final String ad;
  final double birimFiyat;
  final int adet;

  double get tutar => birimFiyat * adet;
}

double sepetToplami(List<SepetOgesi> ogeler, String kuponKodu) {
  // Boş sepet: hesaplamaya gerek yok.
  if (ogeler.length == 0)
    return 0;

  String? uyari = null; // Kullanıcıya gösterilecek mesaj (henüz yok).
  var kdvOrani = 0.20;
  var araToplam = 0.0;
  for (final oge in ogeler) {
    araToplam += oge.tutar;
  }

  // Kupon geçerliyse %10 indirim uygula.
  if (kuponKodu == "INDIRIM10") araToplam *= 0.90;

  var fatura = new StringBuffer("Sepet toplamı: ");
  fatura.write(araToplam * (1 + kdvOrani));
  print(fatura);
  return araToplam * (1 + kdvOrani);
}
''';

/// Kırık Kemik — `kirik_kemik.dart`
const kirikKemikSource = r'''
// Doz hesaplayıcı: hastanın kilosuna göre günlük ilaç dozunu bulur.
// Bu "hasta" derlenmiyor: iki sözdizimi hatası var.
const mgPerKg = 0.5;

double gunlukDoz(double kilo) {
  // Hata 1: satır sonunda noktalı virgül unutulmuş.
  final doz = kilo * mgPerKg
  return doz;
}

double toplamDoz(List<double> kilolar) {
  var toplam = 0.0;
  for (final kilo in kilolar) {
    // Hata 2: parantez açılmış ama kapatılmamış.
    toplam += gunlukDoz(kilo;
  }
  return toplam;
}

void main() {
  final kilolar = [70.0, 82.5, 64.0];
  final sonuc = toplamDoz(kilolar);
  assert(sonuc > 0, 'Toplam doz pozitif olmalı');
}
''';

/// Sessiz Hata — `sessiz_hata.dart`
const sessizHataSource = r'''
// Stok servisi: sepetteki ürünlerin depodaki stok durumunu kontrol eder.
// Belirtiler sessiz: program çalışıyor ama hatalar gözden kaçıyor.
class sepet_ogesi {
  sepet_ogesi(this.urunKodu, this.adet);

  final String urunKodu;
  final int adet;
}

int stokOku(Map<String, int> depo, sepet_ogesi oge) {
  try {
    final stok = depo[oge.urunKodu];
    if (stok == null) {
      throw StateError('Ürün bulunamadı: ${oge.urunKodu}');
    }
    return stok;
  } catch (e) {}
  return 0;
}

bool stokYeterliMi(Map<String, int> depo, sepet_ogesi oge) {
  final stok = stokOku(depo, oge);
  return stok >= oge.adet;
  // Aşağıdaki satır asla çalışmaz: return'den sonra geliyor.
  depo[oge.urunKodu] = stok - oge.adet;
}
''';

/// Reçeteli Hasta — `receteli.dart`
const receteliSource = r'''
// Kargo ücreti hesaplayıcı. Bu "reçeteli" hastada bazı kurallar bilinçli
// olarak yorumlarla susturuldu (dart.dev: "Ignoring rules").
// ignore_for_file: avoid_print

double kargoUcreti(double sepetTutari, String sehir) {
  print('Kargo hesaplanıyor: $sehir'); // Dosya genelinde susturuldu.

  // ignore: prefer_final_locals
  var tabanUcret = 29.90;
  final uzakSehirler = ['Van', 'Hakkari', 'Kars'];

  // Ücretsiz kargo sınırı aşıldıysa ücret alınmaz.
  if (sepetTutari >= 500) return 0;

  if (uzakSehirler.contains(sehir)) {
    print('Uzak bölge ek ücreti uygulandı.');
    return tabanUcret + 15;
  }

  var indirim = sepetTutari > 250 ? 5.0 : 0.0; // ignore: prefer_final_locals
  final ucret = tabanUcret - indirim;
  // Bu satır susturulmadı: reçete yalnızca adı geçen kuralları kapsar.
  print("Kargo ücreti: $ucret");
  return ucret;
}
''';

/// Sağlıklı — `saglikli.dart`
const saglikliSource = r'''
// Sağlıklı hasta: kurallara uyan, temiz ve okunaklı bir indirim hesaplayıcı.
class Indirim {
  const Indirim({required this.kod, required this.oran});

  final String kod;
  final double oran;
}

const gecerliIndirimler = [
  Indirim(kod: 'YAZ15', oran: 0.15),
  Indirim(kod: 'OGRENCI', oran: 0.10),
];

/// [tutar] üzerine [kod] indirimini uygular; kod geçersizse tutar aynen döner.
double indirimUygula(double tutar, String kod) {
  if (kod.isEmpty) {
    return tutar;
  }

  for (final indirim in gecerliIndirimler) {
    if (indirim.kod == kod.toUpperCase()) {
      final indirimTutari = tutar * indirim.oran;
      return tutar - indirimTutari;
    }
  }
  return tutar;
}
''';
