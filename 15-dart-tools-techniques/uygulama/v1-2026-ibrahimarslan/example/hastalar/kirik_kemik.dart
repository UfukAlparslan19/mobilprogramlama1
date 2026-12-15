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
