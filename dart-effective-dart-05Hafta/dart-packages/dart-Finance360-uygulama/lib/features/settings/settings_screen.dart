import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/app_snackbar.dart';
import '../../core/widgets/finance_card.dart';
import '../../core/widgets/finans_logo.dart';
import '../../providers/finance_provider.dart';
import '../../providers/settings_provider.dart';

/// Kullanıcı tercihleri, tema, para birimi, demo veri ve sıfırlama ekranı.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Future<void> _showEditProfileSheet(
    BuildContext context,
    SettingsProvider settings,
  ) async {
    final nameController = TextEditingController(text: settings.userName);
    final subtitleController =
        TextEditingController(text: settings.userSubtitle);

    final saved = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) {
        final bottomInset = MediaQuery.of(sheetContext).viewInsets.bottom;
        return SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(22, 18, 22, 24 + bottomInset),
            child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 42,
                  height: 4,
                  decoration: BoxDecoration(
                    color: sheetContext.textSecondary.withValues(alpha: 0.35),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Text(
                'Kullanıcı Bilgileri',
                style: Theme.of(sheetContext).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: nameController,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Ad Soyad',
                  prefixIcon: Icon(Icons.person_outline_rounded),
                ),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: subtitleController,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  labelText: 'Hesap Açıklaması / Unvan',
                  prefixIcon: Icon(Icons.badge_outlined),
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.of(sheetContext).pop(true),
                  child: const Text('Kaydet'),
                ),
              ),
            ],
          ),
          ),
        );
      },
    );

    if (saved == true && context.mounted) {
      await settings.updateUserProfile(
        name: nameController.text,
        subtitle: subtitleController.text,
      );
      if (context.mounted) {
        AppSnackBar.showSuccess(context, 'Profil bilgileri güncellendi.');
      }
    }

    nameController.dispose();
    subtitleController.dispose();
  }

  Future<void> _showCurrencySheet(
    BuildContext context,
    SettingsProvider settings,
  ) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) {
        return SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(22, 16, 22, 28),
            child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 42,
                  height: 4,
                  decoration: BoxDecoration(
                    color: sheetContext.textSecondary.withValues(alpha: 0.35),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Text(
                'Para Birimi Seçin',
                style: Theme.of(sheetContext).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
              ),
              const SizedBox(height: 14),
              ...SupportedCurrency.values.map((currency) {
                final isSelected = settings.currency == currency;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: FinanceCard(
                    onTap: () async {
                      await settings.updateCurrency(currency);
                      if (sheetContext.mounted) {
                        Navigator.of(sheetContext).pop();
                      }
                    },
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                    borderRadius: 16,
                    borderColor: isSelected ? AppColors.primary : null,
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: AppColors.primary.withValues(alpha: 0.16),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Center(
                            child: Text(
                              currency.symbol,
                              style: const TextStyle(
                                color: AppColors.primary,
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                currency.name,
                                style: Theme.of(sheetContext)
                                    .textTheme
                                    .bodyLarge
                                    ?.copyWith(fontWeight: FontWeight.w700),
                              ),
                              Text(
                                currency.code,
                                style: Theme.of(sheetContext)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                      color: sheetContext.textSecondary,
                                      fontSize: 12,
                                    ),
                              ),
                            ],
                          ),
                        ),
                        if (isSelected)
                          const Icon(
                            Icons.check_circle_rounded,
                            color: AppColors.primary,
                          ),
                      ],
                    ),
                  ),
                );
              }),
            ],
          ),
          ),
        );
      },
    );
  }

  Future<void> _confirmClearDemoData(
    BuildContext context,
    FinanceProvider finance,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Demo Verilerini Sil'),
        content: const Text(
          'Yalnızca örnek demo işlemleri ve demo bütçeleri silinecek; kendi eklediğiniz gerçek kayıtlar korunacaktır. Devam etmek istiyor musunuz?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Vazgeç'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.danger),
            child: const Text('Demo Verilerini Sil'),
          ),
        ],
      ),
    );

    if (confirmed == true && context.mounted) {
      await finance.clearDemoData();
      if (context.mounted) {
        AppSnackBar.showInfo(context, 'Demo verileri başarıyla silindi.');
      }
    }
  }

  Future<void> _confirmResetAllData(
    BuildContext context,
    FinanceProvider finance,
    SettingsProvider settings,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Tüm Verileri Sıfırla'),
        content: const Text(
          'Kayıtlı tüm gelir, gider ve bütçe verileriniz kalıcı olarak silinecek ve uygulama tercihleri varsayılana döndürülecektir. Bu işlem geri alınamaz.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('İptal'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.danger),
            child: const Text('Tümünü Sıfırla'),
          ),
        ],
      ),
    );

    if (confirmed == true && context.mounted) {
      await finance.clearAllData();
      await settings.resetPreferences();
      if (context.mounted) {
        AppSnackBar.showInfo(context, 'Tüm uygulama verileri sıfırlandı.');
      }
    }
  }

  void _showAboutSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 18, 24, 32),
          child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 42,
              height: 4,
              decoration: BoxDecoration(
                color: sheetContext.textSecondary.withValues(alpha: 0.35),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            const SizedBox(height: 22),
            const FinansLogo(size: 74),
            const SizedBox(height: 14),
            Text(
              AppConstants.appName,
              style: Theme.of(sheetContext).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              'Sürüm ${AppConstants.appVersion}',
              style: Theme.of(sheetContext).textTheme.bodyMedium?.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: 14),
            Text(
              'Finans360, gelir-gider takibi, bütçe planlama ve finansal raporlama için geliştirilmiş yerel kişisel finans uygulamasıdır.\n\nTüm finansal verileriniz yalnızca cihazınızda SQLite veritabanında saklanır; banka bağlantısı kurulmaz ve üçüncü taraf sunuculara veri aktarılmaz.',
              textAlign: TextAlign.center,
              style: Theme.of(sheetContext).textTheme.bodyMedium?.copyWith(
                    color: sheetContext.textSecondary,
                    height: 1.5,
                  ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.of(sheetContext).pop(),
                child: const Text('Tamam'),
              ),
            ),
          ],
        ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    final finance = context.watch<FinanceProvider>();

    return SafeArea(
      bottom: false,
      child: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(
          AppConstants.pageHorizontalPadding,
          14,
          AppConstants.pageHorizontalPadding,
          120,
        ),
        children: [
          Text(
            'Ayarlar',
            style: Theme.of(context)
                .textTheme
                .headlineMedium
                ?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 18),

          // Kullanıcı Profili Kartı
          FinanceCard(
            onTap: () => _showEditProfileSheet(context, settings),
            gradient: AppColors.primaryGradient,
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.20),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.35),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      settings.userName.isNotEmpty
                          ? settings.userName[0].toUpperCase()
                          : 'F',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        settings.userName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        settings.userSubtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.85),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(9),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.edit_rounded,
                    color: Colors.white,
                    size: 18,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),

          _SectionLabel(label: 'GENEL TERCİHLER'),
          const SizedBox(height: 10),
          FinanceCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                _SettingsTile(
                  icon: Icons.currency_lira_rounded,
                  iconColor: AppColors.turquoise,
                  title: 'Para Birimi',
                  subtitle:
                      '${settings.currency.name} (${settings.currency.symbol})',
                  onTap: () => _showCurrencySheet(context, settings),
                ),
                Divider(color: context.subtleBorder, height: 1),
                _SettingsTile(
                  icon: settings.isDarkMode
                      ? Icons.dark_mode_rounded
                      : Icons.light_mode_rounded,
                  iconColor: AppColors.primary,
                  title: 'Koyu Tema',
                  subtitle: settings.isDarkMode
                      ? 'Lacivert koyu finans teması aktif'
                      : 'Açık tema aktif',
                  trailing: Switch.adaptive(
                    value: settings.isDarkMode,
                    activeTrackColor: AppColors.primary,
                    onChanged: settings.setDarkMode,
                  ),
                  onTap: () => settings.setDarkMode(!settings.isDarkMode),
                ),
                Divider(color: context.subtleBorder, height: 1),
                _SettingsTile(
                  icon: Icons.person_outline_rounded,
                  iconColor: AppColors.secondary,
                  title: 'Kullanıcı Bilgileri',
                  subtitle: 'Ad ve hesap açıklamasını düzenle',
                  onTap: () => _showEditProfileSheet(context, settings),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),

          _SectionLabel(label: 'VERİ YÖNETİMİ & GİZLİLİK'),
          const SizedBox(height: 10),
          FinanceCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                if (finance.hasDemoData)
                  _SettingsTile(
                    icon: Icons.cleaning_services_rounded,
                    iconColor: AppColors.warning,
                    title: 'Demo Verilerini Sil',
                    subtitle:
                        'Örnek demo kayıtlarını siler, kendi kayıtlarınız kalır',
                    onTap: () => _confirmClearDemoData(context, finance),
                  )
                else
                  _SettingsTile(
                    icon: Icons.auto_awesome_rounded,
                    iconColor: AppColors.success,
                    title: 'Örnek Demo Verisi Yükle',
                    subtitle:
                        'Grafikleri ve bütçeleri keşfetmek için örnek veri ekle',
                    onTap: () async {
                      await finance.loadDemoData();
                      if (context.mounted) {
                        AppSnackBar.showSuccess(
                          context,
                          'Örnek demo verileri yüklendi.',
                        );
                      }
                    },
                  ),
                Divider(color: context.subtleBorder, height: 1),
                _SettingsTile(
                  icon: Icons.delete_forever_rounded,
                  iconColor: AppColors.danger,
                  title: 'Tüm Verileri Sıfırla',
                  titleColor: AppColors.danger,
                  subtitle:
                      'Tüm işlemler (${finance.transactions.length}) ve bütçeler silinir',
                  onTap: () => _confirmResetAllData(context, finance, settings),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),

          _SectionLabel(label: 'UYGULAMA'),
          const SizedBox(height: 10),
          FinanceCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                _SettingsTile(
                  icon: Icons.shield_outlined,
                  iconColor: AppColors.success,
                  title: 'Yerel Veri Güvenliği',
                  subtitle: 'Veriler yalnızca cihazınızda SQLite üzerinde saklanır',
                  trailing: const Icon(
                    Icons.verified_user_rounded,
                    size: 19,
                    color: AppColors.success,
                  ),
                  onTap: () => AppSnackBar.showInfo(
                    context,
                    'Tüm finansal verileriniz yalnızca bu cihazda SQLite üzerinde saklanır.',
                  ),
                ),
                Divider(color: context.subtleBorder, height: 1),
                _SettingsTile(
                  icon: Icons.info_outline_rounded,
                  iconColor: AppColors.secondary,
                  title: 'Uygulama Hakkında',
                  subtitle:
                      '${AppConstants.appName} v${AppConstants.appVersion}',
                  onTap: () => _showAboutSheet(context),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: context.textSecondary,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.0,
            ),
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  const _SettingsTile({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    this.titleColor,
    this.trailing,
    this.onTap,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final Color? titleColor;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: iconColor.withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: iconColor, size: 20),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: titleColor,
                        ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontSize: 12,
                          color: context.textSecondary,
                        ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            trailing ??
                Icon(
                  Icons.chevron_right_rounded,
                  color: context.textSecondary,
                  size: 20,
                ),
          ],
        ),
      ),
    );
  }
}
