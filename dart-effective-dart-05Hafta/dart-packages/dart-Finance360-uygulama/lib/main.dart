import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Türkçe tarih biçimlendirme verilerini yükle.
  await initializeDateFormatting('tr_TR');

  // Koyu finans teması ile uyumlu sistem durum çubuğu ayarları.
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: Color(0xFF10172D),
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );

  runApp(const Finans360App());
}
