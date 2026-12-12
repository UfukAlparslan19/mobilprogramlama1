import 'package:flutter/material.dart';

/// Finans360 renk paleti ve gradient tanımları.
abstract final class AppColors {
  // Ana koyu tema renkleri
  static const Color backgroundDark = Color(0xFF10172D);
  static const Color surfaceDark = Color(0xFF141D37);
  static const Color cardDark = Color(0xFF192440);
  static const Color cardElevatedDark = Color(0xFF223054);
  static const Color borderDark = Color(0x18FFFFFF);

  // Açık tema renkleri
  static const Color backgroundLight = Color(0xFFF3F6FC);
  static const Color surfaceLight = Color(0xFFEAEEF8);
  static const Color cardLight = Color(0xFFFFFFFF);
  static const Color cardElevatedLight = Color(0xFFF0F4FC);
  static const Color borderLight = Color(0x1410172D);

  // Marka ve vurgu renkleri
  static const Color primary = Color(0xFF7568F5);
  static const Color secondary = Color(0xFF438CF5);
  static const Color turquoise = Color(0xFF25C9D0);
  static const Color success = Color(0xFF35C98A);
  static const Color danger = Color(0xFFFF647C);
  static const Color warning = Color(0xFFFFA447);

  // Metin renkleri
  static const Color textPrimaryDark = Color(0xFFFFFFFF);
  static const Color textSecondaryDark = Color(0xFFA7B1C7);
  static const Color textPrimaryLight = Color(0xFF10172D);
  static const Color textSecondaryLight = Color(0xFF5D6B88);

  // Gradientler
  static const LinearGradient heroGradient = LinearGradient(
    colors: [primary, secondary, turquoise],
    stops: [0.0, 0.58, 1.0],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, secondary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient budgetGradient = LinearGradient(
    colors: [Color(0xFF6B5CE7), Color(0xFF4E7AF5), Color(0xFF2BB7C9)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient splashGradient = LinearGradient(
    colors: [Color(0xFF0B1022), Color(0xFF10172D), Color(0xFF1B234A)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient incomeGradient = LinearGradient(
    colors: [Color(0xFF21A770), success],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient expenseGradient = LinearGradient(
    colors: [Color(0xFFE04863), danger],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Grafik serisi renkleri
  static const List<Color> chartPalette = [
    primary,
    secondary,
    turquoise,
    success,
    warning,
    danger,
    Color(0xFFC06CF5),
    Color(0xFF4AD991),
    Color(0xFFFF8A65),
    Color(0xFF64B5F6),
  ];
}
