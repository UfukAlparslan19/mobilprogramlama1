import 'package:material_ui/material_ui.dart';

import 'clinic_controller.dart';
import 'screens/muayene_screen.dart';
import 'screens/recete_screen.dart';
import 'screens/tedavi_screen.dart';
import 'screens/teshis_screen.dart';
import 'theme.dart';

/// Kod Kliniği uygulaması.
class KodKlinigiApp extends StatefulWidget {
  const KodKlinigiApp({
    super.key,
    this.controller,
    this.tedaviScrollController,
  });

  /// Testler kendi denetleyicisini verebilir; yoksa uygulama oluşturur.
  final ClinicController? controller;

  /// Ekran görüntüsü testleri için Tedavi listesinin kaydırma denetleyicisi.
  final ScrollController? tedaviScrollController;

  @override
  State<KodKlinigiApp> createState() => _KodKlinigiAppState();
}

class _KodKlinigiAppState extends State<KodKlinigiApp> {
  ClinicController? _owned;

  ClinicController get _controller =>
      widget.controller ?? (_owned ??= ClinicController());

  @override
  void dispose() {
    _owned?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kod Kliniği',
      debugShowCheckedModeBanner: false,
      theme: buildClinicTheme(),
      darkTheme: buildClinicTheme(),
      themeMode: ThemeMode.dark,
      home: ClinicHome(
        controller: _controller,
        tedaviScrollController: widget.tedaviScrollController,
      ),
    );
  }
}

/// Ana iskelet: başlık + dört sekme + alt gezinme çubuğu.
class ClinicHome extends StatelessWidget {
  const ClinicHome({
    super.key,
    required this.controller,
    this.tedaviScrollController,
  });

  final ClinicController controller;
  final ScrollController? tedaviScrollController;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final report = controller.report;
        return Scaffold(
          appBar: AppBar(
            toolbarHeight: 56,
            titleSpacing: 16,
            title: const _AppTitle(),
          ),
          body: SafeArea(
            bottom: false,
            child: IndexedStack(
              index: controller.tabIndex,
              children: [
                MuayeneScreen(controller: controller),
                TeshisScreen(controller: controller),
                TedaviScreen(
                  controller: controller,
                  scrollController: tedaviScrollController,
                ),
                ReceteScreen(controller: controller),
              ],
            ),
          ),
          bottomNavigationBar: NavigationBar(
            selectedIndex: controller.tabIndex,
            onDestinationSelected: controller.setTab,
            destinations: [
              const NavigationDestination(
                icon: Icon(Icons.medical_services_outlined),
                selectedIcon: Icon(Icons.medical_services),
                label: 'Muayene',
              ),
              NavigationDestination(
                icon: Badge(
                  isLabelVisible: report != null && report.findings.isNotEmpty,
                  label: Text('${report?.findings.length ?? 0}'),
                  backgroundColor: report != null && report.failed
                      ? ClinicColors.error
                      : ClinicColors.success,
                  child: const Icon(Icons.monitor_heart_outlined),
                ),
                selectedIcon: const Icon(Icons.monitor_heart),
                label: 'Teşhis',
              ),
              const NavigationDestination(
                icon: Icon(Icons.healing_outlined),
                selectedIcon: Icon(Icons.healing),
                label: 'Tedavi',
              ),
              const NavigationDestination(
                icon: Icon(Icons.receipt_long_outlined),
                selectedIcon: Icon(Icons.receipt_long),
                label: 'Reçete',
              ),
            ],
          ),
        );
      },
    );
  }
}

class _AppTitle extends StatelessWidget {
  const _AppTitle();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [ClinicColors.dartCyan, ClinicColors.dartBlue],
            ),
            boxShadow: [
              BoxShadow(
                color: ClinicColors.dartCyan.withValues(alpha: 0.35),
                blurRadius: 14,
              ),
            ],
          ),
          child: const Icon(
            Icons.medical_services,
            color: Colors.white,
            size: 20,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            'Kod Kliniği',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.titleLarge?.copyWith(fontSize: 22),
          ),
        ),
      ],
    );
  }
}
