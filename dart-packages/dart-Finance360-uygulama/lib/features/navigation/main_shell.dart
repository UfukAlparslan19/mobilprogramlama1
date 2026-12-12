import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/app_page_routes.dart';
import '../../core/utils/app_snackbar.dart';
import '../../core/widgets/finans_logo.dart';
import '../../models/transaction_model.dart';
import '../../providers/finance_provider.dart';
import '../../providers/settings_provider.dart';
import '../budget/budget_screen.dart';
import '../dashboard/dashboard_screen.dart';
import '../reports/reports_screen.dart';
import '../settings/settings_screen.dart';
import '../transactions/add_edit_transaction_screen.dart';
import '../transactions/transactions_screen.dart';

/// Özel cam efektli alt navigasyon çubuğu, yumuşak sekme geçişleri,
/// hızlı işlem ekleme butonu ve ilk açılış demo seçimini yöneten ana kabuk.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell>
    with SingleTickerProviderStateMixin {
  int _currentIndex = 0;
  bool _welcomePromptChecked = false;
  late final AnimationController _tabTransitionController;
  late final Animation<double> _tabFadeAnimation;
  late final Animation<Offset> _tabSlideAnimation;

  @override
  void initState() {
    super.initState();
    _tabTransitionController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 240),
      value: 1.0,
    );
    _tabFadeAnimation = CurvedAnimation(
      parent: _tabTransitionController,
      curve: Curves.easeOutCubic,
    );
    _tabSlideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.025),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _tabTransitionController,
        curve: Curves.easeOutCubic,
      ),
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _maybeShowFirstLaunchDemoSheet();
    });
  }

  @override
  void dispose() {
    _tabTransitionController.dispose();
    super.dispose();
  }

  Future<void> _maybeShowFirstLaunchDemoSheet() async {
    if (_welcomePromptChecked || !mounted) return;
    _welcomePromptChecked = true;

    final settings = context.read<SettingsProvider>();
    final finance = context.read<FinanceProvider>();

    if (!settings.isLoaded) {
      await settings.loadSettings();
    }
    if (!finance.isInitialized) {
      await finance.initialize();
    }
    if (!mounted) return;

    if (settings.hasCompletedFirstLaunch || finance.transactions.isNotEmpty) {
      if (!settings.hasCompletedFirstLaunch) {
        await settings.markFirstLaunchCompleted();
      }
      return;
    }

    final loadDemo = await showModalBottomSheet<bool>(
      context: context,
      isDismissible: false,
      enableDrag: false,
      isScrollControlled: true,
      builder: (sheetContext) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const FinansLogo(size: 72),
              const SizedBox(height: 16),
              Text(
                'Finans360\'a Hoş Geldiniz',
                textAlign: TextAlign.center,
                style:
                    Theme.of(sheetContext).textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
              ),
              const SizedBox(height: 10),
              Text(
                'Uygulamayı grafikler ve bütçelerle hemen keşfetmek için isteğe bağlı örnek demo verileriyle başlayabilir veya boş bir hesap açabilirsiniz.\n\nDemo verilerini istediğiniz zaman tek dokunuşla silebilirsiniz.',
                textAlign: TextAlign.center,
                style: Theme.of(sheetContext).textTheme.bodyMedium?.copyWith(
                      color: sheetContext.textSecondary,
                      height: 1.48,
                    ),
              ),
              const SizedBox(height: 24),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: AppColors.heroGradient,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: ElevatedButton.icon(
                  onPressed: () => Navigator.of(sheetContext).pop(true),
                  icon: const Icon(
                    Icons.auto_awesome_rounded,
                    color: Colors.white,
                  ),
                  label: const Text('Demo Verileriyle Başla'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    foregroundColor: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => Navigator.of(sheetContext).pop(false),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    side: BorderSide(color: sheetContext.subtleBorder),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: const Text('Boş Hesapla Başla'),
                ),
              ),
            ],
          ),
        ),
      ),
    );

    await settings.markFirstLaunchCompleted();
    if (loadDemo == true && mounted) {
      await finance.loadDemoData();
      if (mounted) {
        AppSnackBar.showSuccess(
          context,
          'Örnek demo verileri yüklendi. İstediğinizde Ayarlar\'dan silebilirsiniz.',
        );
      }
    }
  }

  void _navigateToTab(int index) {
    if (index == _currentIndex) return;
    HapticFeedback.selectionClick();
    setState(() => _currentIndex = index);
    _tabTransitionController.forward(from: 0.0);
  }

  void _openQuickAdd() {
    HapticFeedback.mediumImpact();
    Navigator.of(context).push(
      AppPageRoutes.slideUpModal<void>(
        const AddEditTransactionScreen(initialType: TransactionType.expense),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      DashboardScreen(onNavigateToTab: _navigateToTab),
      const TransactionsScreen(),
      const BudgetScreen(),
      const ReportsScreen(),
      const SettingsScreen(),
    ];

    return Scaffold(
      extendBody: true,
      body: SafeArea(
        bottom: false,
        child: FadeTransition(
          opacity: _tabFadeAnimation,
          child: SlideTransition(
            position: _tabSlideAnimation,
            child: IndexedStack(
              index: _currentIndex,
              children: pages,
            ),
          ),
        ),
      ),
      bottomNavigationBar: _FloatingBottomDock(
        currentIndex: _currentIndex,
        onSelect: _navigateToTab,
        onQuickAdd: _openQuickAdd,
      ),
    );
  }
}

class _FloatingBottomDock extends StatefulWidget {
  const _FloatingBottomDock({
    required this.currentIndex,
    required this.onSelect,
    required this.onQuickAdd,
  });

  final int currentIndex;
  final ValueChanged<int> onSelect;
  final VoidCallback onQuickAdd;

  @override
  State<_FloatingBottomDock> createState() => _FloatingBottomDockState();
}

class _FloatingBottomDockState extends State<_FloatingBottomDock> {
  bool _fabPressed = false;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        16,
        0,
        16,
        bottomPadding > 0 ? bottomPadding : 14,
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 68,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: isDark ? 0.44 : 0.14),
                    blurRadius: 28,
                    spreadRadius: -4,
                    offset: const Offset(0, 12),
                  ),
                  if (isDark)
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha: 0.14),
                      blurRadius: 20,
                      offset: const Offset(0, 4),
                    ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    decoration: BoxDecoration(
                      color: (isDark
                              ? const Color(0xFF17223E)
                              : AppColors.cardLight)
                          .withValues(alpha: isDark ? 0.88 : 0.94),
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(
                        color: isDark
                            ? Colors.white.withValues(alpha: 0.12)
                            : AppColors.borderLight,
                        width: 1.1,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _NavItem(
                          icon: Icons.home_rounded,
                          activeIcon: Icons.home_rounded,
                          label: 'Ana Sayfa',
                          selected: widget.currentIndex == 0,
                          onTap: () => widget.onSelect(0),
                        ),
                        _NavItem(
                          icon: Icons.swap_horiz_rounded,
                          activeIcon: Icons.swap_horiz_rounded,
                          label: 'İşlemler',
                          selected: widget.currentIndex == 1,
                          onTap: () => widget.onSelect(1),
                        ),
                        _NavItem(
                          icon: Icons.account_balance_wallet_outlined,
                          activeIcon: Icons.account_balance_wallet_rounded,
                          label: 'Bütçe',
                          selected: widget.currentIndex == 2,
                          onTap: () => widget.onSelect(2),
                        ),
                        _NavItem(
                          icon: Icons.bar_chart_rounded,
                          activeIcon: Icons.bar_chart_rounded,
                          label: 'Raporlar',
                          selected: widget.currentIndex == 3,
                          onTap: () => widget.onSelect(3),
                        ),
                        _NavItem(
                          icon: Icons.settings_outlined,
                          activeIcon: Icons.settings_rounded,
                          label: 'Ayarlar',
                          selected: widget.currentIndex == 4,
                          onTap: () => widget.onSelect(4),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 11),
          // Parlayan gradient '+' Hızlı İşlem Ekle butonu
          Tooltip(
            message: 'Yeni İşlem Ekle',
            child: GestureDetector(
              onTapDown: (_) => setState(() => _fabPressed = true),
              onTapUp: (_) => setState(() => _fabPressed = false),
              onTapCancel: () => setState(() => _fabPressed = false),
              onTap: widget.onQuickAdd,
              child: AnimatedScale(
                scale: _fabPressed ? 0.92 : 1.0,
                duration: const Duration(milliseconds: 120),
                child: Container(
                  width: 62,
                  height: 62,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: AppColors.heroGradient,
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.28),
                      width: 1.2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.50),
                        blurRadius: 22,
                        offset: const Offset(0, 8),
                      ),
                      BoxShadow(
                        color: AppColors.turquoise.withValues(alpha: 0.28),
                        blurRadius: 14,
                        offset: const Offset(4, 4),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.add_rounded,
                    color: Colors.white,
                    size: 31,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final IconData activeIcon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutCubic,
              padding: EdgeInsets.symmetric(
                horizontal: selected ? 9 : 5,
                vertical: 5,
              ),
              decoration: BoxDecoration(
                gradient: selected
                    ? LinearGradient(
                        colors: [
                          AppColors.primary.withValues(alpha: 0.28),
                          AppColors.secondary.withValues(alpha: 0.18),
                        ],
                      )
                    : null,
                borderRadius: BorderRadius.circular(16),
                border: selected
                    ? Border.all(
                        color: AppColors.primary.withValues(alpha: 0.36),
                      )
                    : null,
              ),
              child: Icon(
                selected ? activeIcon : icon,
                size: 21,
                color: selected ? Colors.white : context.textSecondary,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 9.5,
                fontWeight: selected ? FontWeight.w800 : FontWeight.w500,
                color: selected ? AppColors.turquoise : context.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
