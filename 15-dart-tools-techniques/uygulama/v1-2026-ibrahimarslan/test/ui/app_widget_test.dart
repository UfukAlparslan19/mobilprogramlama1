import 'package:flutter_test/flutter_test.dart';
import 'package:kod_klinigi/src/engine/engine.dart';
import 'package:kod_klinigi/src/ui/app.dart';
import 'package:kod_klinigi/src/ui/clinic_controller.dart';
import 'package:material_ui/material_ui.dart';

import 'app_fonts.dart';

void main() {
  const engine = ClinicEngine();
  late ClinicController controller;

  setUpAll(loadAppFonts);

  setUp(() => controller = ClinicController());
  tearDown(() => controller.dispose());

  Future<void> pumpApp(
    WidgetTester tester, {
    Size size = const Size(390, 844),
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(KodKlinigiApp(controller: controller));
    await tester.pumpAndSettle();
  }

  Future<void> goToTab(WidgetTester tester, String label) async {
    await tester.tap(
      find.descendant(
        of: find.byType(NavigationBar),
        matching: find.text(label),
      ),
    );
    await tester.pumpAndSettle();
  }

  Finder richText(String text) => find.textContaining(text, findRichText: true);

  String editorText(WidgetTester tester) => tester
      .widget<TextField>(find.byKey(const ValueKey('code-editor')))
      .controller!
      .text;

  SamplePatient sample(String id) =>
      controller.patients.firstWhere((p) => p.id == id);

  testWidgets('uygulama açılır: başlık, hastalar, editör, terminal şeridi', (
    tester,
  ) async {
    await pumpApp(tester);

    expect(find.text('Kod Kliniği'), findsOneWidget);
    expect(find.text('Muayene Et'), findsOneWidget);
    expect(find.text('Alışveriş Sepeti'), findsOneWidget);
    for (final label in ['Muayene', 'Teşhis', 'Tedavi', 'Reçete']) {
      expect(
        find.descendant(
          of: find.byType(NavigationBar),
          matching: find.text(label),
        ),
        findsOneWidget,
      );
    }
    expect(editorText(tester), sample('sepet').source);
    expect(richText('dart analyze sepet.dart'), findsOneWidget);
  });

  testWidgets('hasta seçimi editörü ve terminal komutunu günceller', (
    tester,
  ) async {
    await pumpApp(tester);
    final patient = sample('kirik_kemik');

    await tester.tap(find.byKey(ValueKey('patient-${patient.id}')));
    await tester.pumpAndSettle();

    expect(controller.selectedPatient, same(patient));
    expect(editorText(tester), patient.source);
    expect(richText('dart analyze ${patient.fileName}'), findsOneWidget);
  });

  testWidgets('editörde yazmak denetleyiciyi günceller', (tester) async {
    await pumpApp(tester);
    await tester.enterText(
      find.byKey(const ValueKey('code-editor')),
      'void main() {}\n',
    );
    await tester.pump();
    expect(controller.source, 'void main() {}\n');
  });

  testWidgets('"Muayene Et" Teşhis\'e geçer ve bulgu sayısını gösterir', (
    tester,
  ) async {
    await pumpApp(tester);
    final expected = engine.analyze(controller.source, controller.config);

    await tester.tap(find.byKey(const ValueKey('examine-button')));
    await tester.pumpAndSettle();

    expect(controller.tabIndex, ClinicController.tabTeshis);
    expect(find.text('${expected.findings.length} bulgu'), findsOneWidget);
    expect(find.text('${expected.healthScore}'), findsOneWidget);
    expect(find.text('BAŞARISIZ · çıkış kodu 1'), findsOneWidget);
    expect(
      find.text('${expected.fixableCount} bulgu otomatik düzeltilebilir'),
      findsOneWidget,
    );
    expect(find.byKey(const ValueKey('finding-0')), findsOneWidget);
  });

  testWidgets('--fatal-infos anahtarı çıkış kodu bandını değiştirir', (
    tester,
  ) async {
    await pumpApp(tester);
    controller.selectPatient(sample('sessiz_hata'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('examine-button')));
    await tester.pumpAndSettle();

    expect(find.text('BAŞARILI · çıkış kodu 0'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('fatal-infos-switch')));
    await tester.pumpAndSettle();

    expect(controller.config.fatalInfos, isTrue);
    expect(find.text('BAŞARISIZ · çıkış kodu 1'), findsOneWidget);
    expect(
      richText('dart analyze --fatal-infos sessiz_hata.dart'),
      findsOneWidget,
    );
  });

  testWidgets('bulguya dokunmak detay alt sayfasını açar', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.byKey(const ValueKey('examine-button')));
    await tester.pumpAndSettle();
    final finding = controller.report!.findings.first;

    await tester.tap(find.byKey(const ValueKey('finding-0')));
    await tester.pumpAndSettle();

    final sheet = find.byKey(const ValueKey('finding-detail'));
    expect(sheet, findsOneWidget);
    expect(
      find.descendant(of: sheet, matching: find.text(finding.ruleId)),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: sheet,
        matching: find.text(engine.ruleById(finding.ruleId)!.docsUrl),
      ),
      findsOneWidget,
    );
  });

  testWidgets('Reçete\'de kural kapatılınca YAML\'dan düşer', (tester) async {
    await pumpApp(tester);
    await goToTab(tester, 'Reçete');

    final yaml = find.byKey(const ValueKey('yaml-preview'));
    Finder yamlLine(String text) => find.descendant(
      of: yaml,
      matching: find.textContaining(text, findRichText: true),
    );
    expect(yamlLine('- avoid_print'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('rule-switch-avoid_print')));
    await tester.pumpAndSettle();

    expect(controller.isRuleEnabled('avoid_print'), isFalse);
    expect(yamlLine('avoid_print'), findsNothing);
    expect(yamlLine('- unnecessary_new'), findsOneWidget);
  });

  testWidgets('Reçete\'de önem seçici analysis_options.yaml\'a yazılır', (
    tester,
  ) async {
    await pumpApp(tester);
    await goToTab(tester, 'Reçete');

    await tester.tap(find.byKey(const ValueKey('severity-avoid_print')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('error').last);
    await tester.pumpAndSettle();

    expect(controller.severityChoiceFor('avoid_print'), SeverityChoice.error);
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('yaml-preview')),
        matching: find.textContaining('avoid_print: error', findRichText: true),
      ),
      findsOneWidget,
    );
  });

  testWidgets('Tedavi Et düzeltme sayılarını gösterir, sonuç aktarılır', (
    tester,
  ) async {
    await pumpApp(tester);
    final expected = engine.fix(controller.source, controller.config);
    await goToTab(tester, 'Tedavi');

    await tester.tap(find.byKey(const ValueKey('fix-button')));
    await tester.pumpAndSettle();

    expect(find.text('${expected.total} düzeltme uygulandı'), findsOneWidget);
    for (final entry in expected.appliedFixes.entries) {
      final chip = find.byKey(ValueKey('fix-chip-${entry.key}'));
      expect(chip, findsOneWidget);
      expect(
        find.descendant(of: chip, matching: find.text('×${entry.value}')),
        findsOneWidget,
      );
    }

    final accept = find.byKey(const ValueKey('accept-fix-button'));
    await tester.ensureVisible(accept);
    await tester.pumpAndSettle();
    await tester.tap(accept);
    await tester.pumpAndSettle();

    expect(controller.source, expected.fixedSource);
    await goToTab(tester, 'Muayene');
    expect(editorText(tester), expected.fixedSource);
  });

  testWidgets('Tedavi: sayfa genişliği değişir, sözdizimi hatası kartı', (
    tester,
  ) async {
    await pumpApp(tester);
    await goToTab(tester, 'Tedavi');

    final segment120 = find.descendant(
      of: find.byKey(const ValueKey('page-width')),
      matching: find.text('120'),
    );
    await tester.ensureVisible(segment120);
    await tester.pumpAndSettle();
    await tester.tap(segment120);
    await tester.pumpAndSettle();
    expect(controller.pageWidth, 120);
    expect(richText('dart format --page-width=120 sepet.dart'), findsOneWidget);

    controller.selectPatient(sample('kirik_kemik'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('format-error')), findsOneWidget);
    expect(find.byKey(const ValueKey('format-preview')), findsNothing);
  });

  testWidgets('360 dp genişlikte hiçbir ekran taşmaz', (tester) async {
    await pumpApp(tester, size: const Size(360, 740));
    controller.examine();
    await tester.pumpAndSettle();
    controller.applyFix();
    await tester.pumpAndSettle();
    for (final tab in ['Muayene', 'Teşhis', 'Tedavi', 'Reçete']) {
      await goToTab(tester, tab);
      expect(tester.takeException(), isNull, reason: '$tab taşmamalı');
    }
    await goToTab(tester, 'Teşhis');
    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('finding-0')),
      300,
      scrollable: find.descendant(
        of: find.byKey(const ValueKey('teshis-list')),
        matching: find.byType(Scrollable),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('finding-0')));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull, reason: 'detay taşmamalı');
  });
}
