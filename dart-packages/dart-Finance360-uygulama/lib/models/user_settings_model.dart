import '../core/constants/app_constants.dart';

/// SharedPreferences üzerinde saklanan kullanıcı tercihleri modeli.
class UserSettingsModel {
  const UserSettingsModel({
    this.userName = AppConstants.defaultUserName,
    this.userSubtitle = AppConstants.defaultUserSubtitle,
    this.currency = SupportedCurrency.tryLira,
    this.isDarkMode = true,
    this.hasCompletedFirstLaunch = false,
  });

  final String userName;
  final String userSubtitle;
  final SupportedCurrency currency;
  final bool isDarkMode;
  final bool hasCompletedFirstLaunch;

  UserSettingsModel copyWith({
    String? userName,
    String? userSubtitle,
    SupportedCurrency? currency,
    bool? isDarkMode,
    bool? hasCompletedFirstLaunch,
  }) {
    return UserSettingsModel(
      userName: userName ?? this.userName,
      userSubtitle: userSubtitle ?? this.userSubtitle,
      currency: currency ?? this.currency,
      isDarkMode: isDarkMode ?? this.isDarkMode,
      hasCompletedFirstLaunch:
          hasCompletedFirstLaunch ?? this.hasCompletedFirstLaunch,
    );
  }
}
