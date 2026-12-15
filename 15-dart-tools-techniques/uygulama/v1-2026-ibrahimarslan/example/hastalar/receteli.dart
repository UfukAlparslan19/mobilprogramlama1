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
