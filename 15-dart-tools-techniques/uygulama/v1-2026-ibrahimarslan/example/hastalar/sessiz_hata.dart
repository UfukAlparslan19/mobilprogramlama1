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
