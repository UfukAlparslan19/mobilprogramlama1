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
