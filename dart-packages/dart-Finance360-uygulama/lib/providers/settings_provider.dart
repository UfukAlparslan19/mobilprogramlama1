import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/constants/app_constants.dart';
import '../models/user_settings_model.dart';

/// Kullanıcı tercihlerini (para birimi, tema, profil, ilk açılış durumu)
/// SharedPreferences ile kalıcı olarak yöneten provider.
class SettingsProvider extends ChangeNotifier {
  static const String _keyUserName = 'finans360_user_name';
  static const String _keyUserSubtitle = 'finans360_user_subtitle';
  static const String _keyCurrency = 'finans360_currency';
  static const String _keyIsDarkMode = 'finans360_is_dark_mode';
  static const String _keyFirstLaunchDone = 'finans360_first_launch_done';

  UserSettingsModel _settings = const UserSettingsModel();
  bool _isLoaded = false;

  UserSettingsModel get settings => _settings;
  bool get isLoaded => _isLoaded;

  String get userName => _settings.userName;
  String get userSubtitle => _settings.userSubtitle;
  SupportedCurrency get currency => _settings.currency;
  bool get isDarkMode => _settings.isDarkMode;
  ThemeMode get themeMode =>
      _settings.isDarkMode ? ThemeMode.dark : ThemeMode.light;
  bool get hasCompletedFirstLaunch => _settings.hasCompletedFirstLaunch;

  Future<void> loadSettings() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userName =
          prefs.getString(_keyUserName) ?? AppConstants.defaultUserName;
      final userSubtitle =
          prefs.getString(_keyUserSubtitle) ?? AppConstants.defaultUserSubtitle;
      final currencyCode =
          prefs.getString(_keyCurrency) ?? AppConstants.defaultCurrencyCode;
      final isDarkMode = prefs.getBool(_keyIsDarkMode) ?? true;
      final firstLaunchDone = prefs.getBool(_keyFirstLaunchDone) ?? false;

      _settings = UserSettingsModel(
        userName: userName,
        userSubtitle: userSubtitle,
        currency: SupportedCurrency.fromCode(currencyCode),
        isDarkMode: isDarkMode,
        hasCompletedFirstLaunch: firstLaunchDone,
      );
    } finally {
      _isLoaded = true;
      notifyListeners();
    }
  }

  Future<void> updateUserProfile({
    required String name,
    required String subtitle,
  }) async {
    final trimmedName = name.trim().isEmpty
        ? AppConstants.defaultUserName
        : name.trim();
    final trimmedSubtitle = subtitle.trim().isEmpty
        ? AppConstants.defaultUserSubtitle
        : subtitle.trim();

    _settings = _settings.copyWith(
      userName: trimmedName,
      userSubtitle: trimmedSubtitle,
    );
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUserName, trimmedName);
    await prefs.setString(_keyUserSubtitle, trimmedSubtitle);
  }

  Future<void> updateCurrency(SupportedCurrency currency) async {
    _settings = _settings.copyWith(currency: currency);
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyCurrency, currency.code);
  }

  Future<void> setDarkMode(bool isDark) async {
    _settings = _settings.copyWith(isDarkMode: isDark);
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyIsDarkMode, isDark);
  }

  Future<void> markFirstLaunchCompleted() async {
    if (_settings.hasCompletedFirstLaunch) return;
    _settings = _settings.copyWith(hasCompletedFirstLaunch: true);
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyFirstLaunchDone, true);
  }

  Future<void> resetPreferences() async {
    _settings = const UserSettingsModel(hasCompletedFirstLaunch: true);
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyUserName);
    await prefs.remove(_keyUserSubtitle);
    await prefs.remove(_keyCurrency);
    await prefs.setBool(_keyIsDarkMode, true);
    await prefs.setBool(_keyFirstLaunchDone, true);
  }
}
