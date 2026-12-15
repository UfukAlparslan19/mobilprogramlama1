import 'dart:convert';

import 'package:flutter/services.dart';

bool _loaded = false;

/// FontManifest.json'daki tüm aileleri (Inter, JetBrainsMono, MaterialIcons)
/// gerçek dosyalarıyla yükler; böylece testler gerçek metin ölçüleriyle,
/// ekran görüntüleri de okunaklı glif'lerle çalışır.
Future<void> loadAppFonts() async {
  if (_loaded) return;
  final manifest = jsonDecode(
    await rootBundle.loadString('FontManifest.json'),
  ) as List<dynamic>;
  for (final entry in manifest.cast<Map<String, dynamic>>()) {
    final family = entry['family'] as String;
    final loader = FontLoader(family);
    for (final font in (entry['fonts'] as List).cast<Map<String, dynamic>>()) {
      loader.addFont(rootBundle.load(font['asset'] as String));
    }
    await loader.load();
  }
  _loaded = true;
}
