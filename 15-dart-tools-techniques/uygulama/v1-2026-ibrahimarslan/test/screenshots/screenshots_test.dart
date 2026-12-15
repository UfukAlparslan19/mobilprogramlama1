@Tags(['screenshots'])
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:kod_klinigi/src/engine/engine.dart';
import 'package:kod_klinigi/src/ui/app.dart';
import 'package:kod_klinigi/src/ui/clinic_controller.dart';
import 'package:material_ui/material_ui.dart';

import '../ui/app_fonts.dart';

/// Sunum için ekran görüntüleri (390x844 mantıksal, devicePixelRatio 3).
///
/// Üretmek için:
///   flutter test --run-skipped --tags screenshots --update-goldens
void main() {
  setUpAll(loadAppFonts);

  late ClinicController controller;
  late ScrollController tedaviScroll;

  Future<void> pumpApp(WidgetTester tester) async {
    tester.view.physicalSize = const Size(390 * 3, 844 * 3);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    controller = ClinicController(showElapsed: false);
    tedaviScroll = ScrollController();
    addTearDown(controller.dispose);
    addTearDown(tedaviScroll.dispose);
    await tester.pumpWidget(
      KodKlinigiApp(
        controller: controller,
        tedaviScrollController: tedaviScroll,
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> expectScreen(WidgetTester tester, String name) async {
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(KodKlinigiApp),
      matchesGoldenFile('goldens/$name.png'),
    );
  }

  /// Tedavi listesini, [key] öğesi uygulama çubuğunun hemen altında
  /// ([gap] boşlukla) duracak şekilde kaydırır.
  Future<void> scrollTedaviTo(WidgetTester tester, Key key, double gap) async {
    final target = tester.getTopLeft(find.byKey(key)).dy;
    final listTop = tester
        .getTopLeft(find.byKey(const ValueKey('tedavi-list')))
        .dy;
    tedaviScroll.jumpTo(
      (tedaviScroll.offset + target - listTop - gap).clamp(
        0,
        tedaviScroll.position.maxScrollExtent,
      ),
    );
    await tester.pumpAndSettle();
  }

  SamplePatient sample(String id) =>
      controller.patients.firstWhere((p) => p.id == id);

  testWidgets('muayene', (tester) async {
    await pumpApp(tester);
    controller.selectPatient(sample('sepet'));
    await expectScreen(tester, 'muayene');
  });

  testWidgets('teshis', (tester) async {
    await pumpApp(tester);
    controller.examine();
    await expectScreen(tester, 'teshis');
  });

  testWidgets('teshis_fatal', (tester) async {
    await pumpApp(tester);
    controller.selectPatient(sample('sessiz_hata'));
    controller.examine();
    controller.toggleFatalInfos(true);
    await expectScreen(tester, 'teshis_fatal');
  });

  testWidgets('detay', (tester) async {
    await pumpApp(tester);
    controller.examine();
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('finding-0')));
    await expectScreen(tester, 'detay');
  });

  testWidgets('tedavi', (tester) async {
    await pumpApp(tester);
    controller.setTab(ClinicController.tabTedavi);
    controller.applyFix();
    await tester.pumpAndSettle();
    // Düzeltme sayıları ve "sonrası" kodu birlikte görünsün.
    await scrollTedaviTo(tester, const ValueKey('fix-total'), 24);
    await expectScreen(tester, 'tedavi');
  });

  testWidgets('format', (tester) async {
    await pumpApp(tester);
    controller.setTab(ClinicController.tabTedavi);
    // 40 sütunda biçimlendiricinin satır bölmesi ve kılavuz çizgisi görünür.
    controller.setPageWidth(40);
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const ValueKey('format-section')));
    await tester.pumpAndSettle();
    // Bölüm başlığı ekranın üstüne gelsin.
    await scrollTedaviTo(tester, const ValueKey('format-section'), 16);
    await expectScreen(tester, 'format');
  });

  testWidgets('format_hata', (tester) async {
    await pumpApp(tester);
    controller.selectPatient(sample('kirik_kemik'));
    controller.setTab(ClinicController.tabTedavi);
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const ValueKey('format-error')));
    await expectScreen(tester, 'format_hata');
  });

  testWidgets('recete', (tester) async {
    await pumpApp(tester);
    controller.examine();
    controller.toggleRule('avoid_print', false);
    controller.setSeverity('unused_local_variable', SeverityChoice.error);
    controller.setTab(ClinicController.tabRecete);
    await expectScreen(tester, 'recete');
  });
}
