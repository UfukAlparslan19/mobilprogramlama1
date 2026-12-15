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
