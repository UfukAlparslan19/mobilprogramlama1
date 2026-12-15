import 'package:material_ui/material_ui.dart';

import '../engine/engine.dart';

/// Kod Kliniği'nin renk paleti (koyu tema, Dart mavisi vurgu).
abstract final class ClinicColors {
  static const background = Color(0xFF0B1220);
  static const surface = Color(0xFF111A2E);
  static const surfaceHigh = Color(0xFF16213A);
  static const surfaceHighest = Color(0xFF1E2A47);
  static const outline = Color(0xFF26324F);
  static const outlineStrong = Color(0xFF34436A);

  static const dartBlue = Color(0xFF0175C2);
  static const dartCyan = Color(0xFF13B9FD);

  static const error = Color(0xFFEF4444);
  static const warning = Color(0xFFF59E0B);
  static const info = Color(0xFF3B82F6);
  static const success = Color(0xFF10B981);

  static const textPrimary = Color(0xFFE6EDF7);
  static const textSecondary = Color(0xFF9FB0CC);
  static const textMuted = Color(0xFF6B7A99);

  /// Terminal şeridi ve kod kutuları.
  static const terminal = Color(0xFF05080F);
  static const codeBackground = Color(0xFF0A1020);
  static const prompt = Color(0xFF34D399);
}

abstract final class ClinicFonts {
  static const ui = 'Inter';
  static const code = 'JetBrainsMono';
}

/// Kod metni için ortak stil (JetBrainsMono, sabit satır yüksekliği).
TextStyle codeStyle({
  double fontSize = 14,
  Color color = ClinicColors.textPrimary,
  FontWeight fontWeight = FontWeight.w400,
}) => TextStyle(
  fontFamily: ClinicFonts.code,
  fontSize: fontSize,
  height: 1.5,
  // Tema metin stillerinden (ör. bodyLarge) harf aralığı devralınmasın;
  // aksi halde satır genişliği ölçümü şaşar ve editör satırları kayar.
  letterSpacing: 0,
  color: color,
  fontWeight: fontWeight,
  // JetBrainsMono bağlamsal ligatürlerini kapat: `==`, `=>` öğrencilerin
  // yazdığı gibi iki ayrı karakter görünsün.
  fontFeatures: const [
    FontFeature.disable('calt'),
    FontFeature.disable('liga'),
  ],
);

Color severityColor(Severity severity) => switch (severity) {
  Severity.error => ClinicColors.error,
  Severity.warning => ClinicColors.warning,
  Severity.info => ClinicColors.info,
};

IconData severityIcon(Severity severity) => switch (severity) {
  Severity.error => Icons.error,
  Severity.warning => Icons.warning_amber,
  Severity.info => Icons.info_outline,
};

String severityLabel(Severity severity) => switch (severity) {
  Severity.error => 'Hata',
  Severity.warning => 'Uyarı',
  Severity.info => 'Bilgi',
};

String kindLabel(RuleKind kind) => switch (kind) {
  RuleKind.lint => 'lint',
  RuleKind.analyzer => 'analyzer',
  RuleKind.syntax => 'sözdizimi',
};

Color kindColor(RuleKind kind) => switch (kind) {
  RuleKind.lint => ClinicColors.dartCyan,
  RuleKind.analyzer => const Color(0xFFA78BFA),
  RuleKind.syntax => ClinicColors.error,
};

/// Sağlık puanına göre renk (yeşil → amber → kırmızı).
Color scoreColor(int score) {
  if (score >= 85) return ClinicColors.success;
  if (score >= 60) return ClinicColors.warning;
  return ClinicColors.error;
}

ThemeData buildClinicTheme() {
  const scheme = ColorScheme(
    brightness: Brightness.dark,
    primary: ClinicColors.dartCyan,
    onPrimary: Color(0xFF00243A),
    primaryContainer: ClinicColors.dartBlue,
    onPrimaryContainer: Colors.white,
    secondary: ClinicColors.dartBlue,
    onSecondary: Colors.white,
    tertiary: ClinicColors.success,
    onTertiary: Color(0xFF002A1C),
    error: ClinicColors.error,
    onError: Colors.white,
    surface: ClinicColors.surface,
    onSurface: ClinicColors.textPrimary,
    onSurfaceVariant: ClinicColors.textSecondary,
    surfaceContainerLowest: ClinicColors.background,
    surfaceContainerLow: ClinicColors.surface,
    surfaceContainer: ClinicColors.surface,
    surfaceContainerHigh: ClinicColors.surfaceHigh,
    surfaceContainerHighest: ClinicColors.surfaceHighest,
    outline: ClinicColors.outlineStrong,
    outlineVariant: ClinicColors.outline,
  );

  final base = ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    fontFamily: ClinicFonts.ui,
    scaffoldBackgroundColor: ClinicColors.background,
    canvasColor: ClinicColors.background,
    dividerColor: ClinicColors.outline,
  );

  final text = base.textTheme
      .copyWith(
        headlineMedium: const TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.5,
        ),
        headlineSmall: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
        ),
        titleLarge: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
        titleMedium: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
        titleSmall: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
        bodyLarge: const TextStyle(fontSize: 16, height: 1.45),
        bodyMedium: const TextStyle(fontSize: 15, height: 1.45),
        bodySmall: const TextStyle(fontSize: 14, height: 1.4),
        labelLarge: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
        labelMedium: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
      )
      .apply(
        fontFamily: ClinicFonts.ui,
        bodyColor: ClinicColors.textPrimary,
        displayColor: ClinicColors.textPrimary,
      );

  return base.copyWith(
    textTheme: text,
    appBarTheme: const AppBarTheme(
      backgroundColor: ClinicColors.background,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
    ),
    cardTheme: CardThemeData(
      color: ClinicColors.surface,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: ClinicColors.outline),
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: ClinicColors.surface,
      surfaceTintColor: Colors.transparent,
      indicatorColor: ClinicColors.dartBlue.withValues(alpha: 0.55),
      height: 72,
      labelTextStyle: WidgetStateProperty.resolveWith(
        (states) => TextStyle(
          fontFamily: ClinicFonts.ui,
          fontSize: 13,
          fontWeight: states.contains(WidgetState.selected)
              ? FontWeight.w700
              : FontWeight.w500,
          color: states.contains(WidgetState.selected)
              ? ClinicColors.textPrimary
              : ClinicColors.textSecondary,
        ),
      ),
      iconTheme: WidgetStateProperty.resolveWith(
        (states) => IconThemeData(
          size: 26,
          color: states.contains(WidgetState.selected)
              ? Colors.white
              : ClinicColors.textSecondary,
        ),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: ClinicColors.dartBlue,
        foregroundColor: Colors.white,
        minimumSize: const Size(64, 52),
        textStyle: const TextStyle(
          fontFamily: ClinicFonts.ui,
          fontSize: 17,
          fontWeight: FontWeight.w700,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: ClinicColors.dartCyan,
        minimumSize: const Size(64, 48),
        side: const BorderSide(color: ClinicColors.outlineStrong),
        textStyle: const TextStyle(
          fontFamily: ClinicFonts.ui,
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),
    segmentedButtonTheme: SegmentedButtonThemeData(
      style: SegmentedButton.styleFrom(
        backgroundColor: ClinicColors.surfaceHigh,
        foregroundColor: ClinicColors.textSecondary,
        selectedBackgroundColor: ClinicColors.dartBlue,
        selectedForegroundColor: Colors.white,
        side: const BorderSide(color: ClinicColors.outlineStrong),
        textStyle: const TextStyle(
          fontFamily: ClinicFonts.ui,
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    switchTheme: SwitchThemeData(
      trackColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? ClinicColors.dartBlue
            : ClinicColors.surfaceHighest,
      ),
      thumbColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? Colors.white
            : ClinicColors.textSecondary,
      ),
      trackOutlineColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? ClinicColors.dartBlue
            : ClinicColors.outlineStrong,
      ),
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: ClinicColors.surface,
      surfaceTintColor: Colors.transparent,
      showDragHandle: true,
      dragHandleColor: ClinicColors.outlineStrong,
    ),
    chipTheme: ChipThemeData(
      backgroundColor: ClinicColors.surfaceHigh,
      side: const BorderSide(color: ClinicColors.outline),
      labelStyle: codeStyle(fontSize: 13),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ),
    dividerTheme: const DividerThemeData(
      color: ClinicColors.outline,
      thickness: 1,
      space: 1,
    ),
    textSelectionTheme: TextSelectionThemeData(
      cursorColor: ClinicColors.dartCyan,
      selectionColor: ClinicColors.dartBlue.withValues(alpha: 0.45),
      selectionHandleColor: ClinicColors.dartCyan,
    ),
  );
}
