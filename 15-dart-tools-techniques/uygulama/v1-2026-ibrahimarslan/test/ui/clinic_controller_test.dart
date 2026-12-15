import 'package:flutter_test/flutter_test.dart';
import 'package:kod_klinigi/src/engine/engine.dart';
import 'package:kod_klinigi/src/ui/clinic_controller.dart';

void main() {
  const engine = ClinicEngine();
  late ClinicController c;

  SamplePatient sample(String id) => c.patients.firstWhere((p) => p.id == id);

  setUp(() => c = ClinicController());
  tearDown(() => c.dispose());

  test('ilk durum: ilk hasta seçili, rapor yok, varsayılan yapılandırma', () {
    expect(c.patients, hasLength(engine.samples.length));
    expect(c.selectedPatient, same(c.patients.first));
    expect(c.source, c.patients.first.source);
    expect(c.report, isNull);
    expect(c.fixReport, isNull);
    expect(c.tabIndex, ClinicController.tabMuayene);
    expect(c.config.fatalInfos, isFalse);
    expect(c.config.fatalWarnings, isTrue);
    expect(c.pageWidth, 80);
    expect(c.analyzeCommand, 'dart analyze ${c.fileName}');
  });

  test('selectPatient kaynağı değiştirir, raporları temizler, bildirir', () {
    var notified = 0;
    c.addListener(() => notified++);
    c.analyze();
    final revision = c.sourceRevision;

    final patient = sample('sessiz_hata');
    c.selectPatient(patient);

    expect(c.selectedPatient, same(patient));
    expect(c.source, patient.source);
    expect(c.fileName, patient.fileName);
    expect(c.report, isNull);
    expect(c.sourceRevision, revision + 1);
    expect(notified, 2);
  });

  test('analyze gerçek motor raporunu üretir; examine Teşhis\'e geçer', () {
    final expected = engine.analyze(c.source, c.config);
    final report = c.analyze();
    expect(report.findings.length, expected.findings.length);
    expect(report.healthScore, expected.healthScore);
    expect(c.tabIndex, ClinicController.tabMuayene);

    c.examine();
    expect(c.tabIndex, ClinicController.tabTeshis);
    expect(c.report, isNotNull);
  });

  test('--fatal-infos yalnızca info bulgusu olan kodu başarısız yapar', () {
    c.selectPatient(sample('sessiz_hata'));
    final report = c.analyze();
    expect(report.warningCount + report.errorCount, 0);
    expect(report.infoCount, greaterThan(0));
    expect(report.exitCode, 0);

    c.toggleFatalInfos();
    expect(c.config.fatalInfos, isTrue);
    expect(c.report!.exitCode, 1, reason: 'yapılandırma değişince yeniden');
    expect(c.analyzeCommand, contains('--fatal-infos'));

    c.toggleFatalInfos();
    expect(c.report!.exitCode, 0);
  });

  test('--no-fatal-warnings uyarıları başarısızlık saymaz', () {
    const source = 'void main() {\n  final x = 1;\n}\n';
    c.updateSource(source);
    expect(c.analyze().warningCount, greaterThan(0));
    expect(c.report!.exitCode, 1);

    c.toggleFatalWarnings();
    expect(c.config.fatalWarnings, isFalse);
    expect(c.report!.exitCode, 0);
    expect(c.analyzeCommand, contains('--no-fatal-warnings'));
  });

  test('toggleRule kuralı YAML\'dan ve rapordan düşürür', () {
    c.analyze();
    expect(c.report!.findings.any((f) => f.ruleId == 'avoid_print'), isTrue);
    expect(c.analysisOptionsYaml, contains('- avoid_print'));

    c.toggleRule('avoid_print');
    expect(c.isRuleEnabled('avoid_print'), isFalse);
    expect(c.analysisOptionsYaml, isNot(contains('avoid_print')));
    expect(c.report!.findings.any((f) => f.ruleId == 'avoid_print'), isFalse);

    c.toggleRule('avoid_print', true);
    expect(c.analysisOptionsYaml, contains('- avoid_print'));
  });

  test('setSeverity override yazar, seçim geri okunur, varsayılana döner', () {
    c.analyze();
    c.setSeverity('avoid_print', SeverityChoice.error);
    expect(c.severityChoiceFor('avoid_print'), SeverityChoice.error);
    expect(c.analysisOptionsYaml, contains('avoid_print: error'));
    final printFinding = c.report!.findings.firstWhere(
      (f) => f.ruleId == 'avoid_print',
    );
    expect(printFinding.severity, Severity.error);

    c.setSeverity('unused_local_variable', SeverityChoice.ignore);
    expect(c.severityChoiceFor('unused_local_variable'), SeverityChoice.ignore);
    expect(c.analysisOptionsYaml, contains('unused_local_variable: ignore'));
    expect(
      c.report!.findings.any((f) => f.ruleId == 'unused_local_variable'),
      isFalse,
    );

    c.setSeverity('avoid_print', SeverityChoice.defaultLevel);
    expect(c.severityChoiceFor('avoid_print'), SeverityChoice.defaultLevel);
    expect(c.analysisOptionsYaml, isNot(contains('avoid_print: error')));
  });

  test('applyFix ve acceptFixedSource tedaviyi editöre aktarır', () {
    final fix = c.applyFix();
    final expected = engine.fix(c.source, c.config);
    expect(fix.total, expected.total);
    expect(fix.total, greaterThan(0));
    expect(fix.appliedFixes, expected.appliedFixes);

    final revision = c.sourceRevision;
    c.acceptFixedSource();
    expect(c.source, expected.fixedSource);
    expect(c.fixReport, isNull);
    expect(c.sourceRevision, revision + 1);
    expect(c.report, isNotNull, reason: 'aktarımdan sonra yeniden muayene');
    expect(c.report!.fixableCount, 0);
  });

  test('updateSource tedavi sonucunu siler ve raporu eskimiş işaretler', () {
    c.analyze();
    c.applyFix();
    c.updateSource('${c.source}\n// not');
    expect(c.fixReport, isNull);
    expect(c.reportIsStale, isTrue);
    c.analyze();
    expect(c.reportIsStale, isFalse);
  });

  test('setPageWidth biçimlendirme önizlemesini değiştirir', () {
    final at80 = c.formattedSource;
    expect(at80, engine.format(c.source, pageWidth: 80));
    c.setPageWidth(40);
    expect(c.pageWidth, 40);
    expect(c.formattedSource, engine.format(c.source, pageWidth: 40));
    expect(c.formattedSource, isNot(at80));
    expect(c.formatCommand, 'dart format --page-width=40 ${c.fileName}');
    expect(c.analysisOptionsYaml, contains('page_width: 40'));
  });

  test('sözdizimi hatasında formatError dolar, formattedSource null olur', () {
    c.selectPatient(sample('kirik_kemik'));
    expect(c.formattedSource, isNull);
    expect(c.formatError, isNotEmpty);
    final fix = c.applyFix();
    expect(fix.total, 0);
    expect(c.analyze().errorCount, greaterThan(0));
  });
}
