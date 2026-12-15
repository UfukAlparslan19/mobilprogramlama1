import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/constants/app_constants.dart';
import 'core/database/finance_repository.dart';
import 'core/theme/app_theme.dart';
import 'features/splash/splash_screen.dart';
import 'providers/finance_provider.dart';
import 'providers/settings_provider.dart';

/// Finans360 kök uygulama bileşeni.
class Finans360App extends StatelessWidget {
  const Finans360App({
    super.key,
    this.repository,
    this.homeOverride,
  });

  /// Testlerde bellek içi depo enjekte etmek için isteğe bağlı parametre.
  final FinanceRepository? repository;

  /// Testlerde açılış ekranını özelleştirmek için isteğe bağlı parametre.
  final Widget? homeOverride;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<SettingsProvider>(
          create: (_) => SettingsProvider()..loadSettings(),
        ),
        ChangeNotifierProvider<FinanceProvider>(
          create: (_) => FinanceProvider(repository: repository),
        ),
      ],
      child: Consumer<SettingsProvider>(
        builder: (context, settings, _) {
          return MaterialApp(
            title: AppConstants.appName,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: settings.themeMode,
            home: homeOverride ?? const SplashScreen(),
          );
        },
      ),
    );
  }
}
