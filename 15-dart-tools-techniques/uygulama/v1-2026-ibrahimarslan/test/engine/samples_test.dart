import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'test_helpers.dart';

void main() {
  SamplePatient sample(String id) =>
      engine.samples.firstWhere((s) => s.id == id);

  AnalysisReport analyzeSample(String id) =>
      engine.analyze(sample(id).source, defaults);

  test('5 örnek hasta, APP_SPEC sırasıyla', () {
    expect(engine.samples.map((s) => s.id), [
      'sepet',
      'kirik_kemik',
      'sessiz_hata',
      'receteli',
      'saglikli',
    ]);
    for (final s in engine.samples) {
      final lines = s.source.trimRight().split('\n').length;
      expect(lines, inInclusiveRange(15, 35), reason: s.id);
    }
  });

  test('example/hastalar/*.dart dosyaları örneklerin birebir kopyası', () {
    for (final s in engine.samples) {
      final file = File('example/hastalar/${s.fileName}');
      expect(file.readAsStringSync(), s.source, reason: s.fileName);
    }
  });

  group('Alışveriş Sepeti', () {
    test('her düzeltilebilir kural + avoid_print + unused; 8–14 bulgu', () {
      final r = analyzeSample('sepet');
      final ids = r.findings.map((f) => f.ruleId).toSet();
      final fixable = engine.rules.where((x) => x.hasFix).map((x) => x.id);
      expect(ids, containsAll(fixable));
      expect(ids, containsAll(['avoid_print', 'unused_local_variable']));
      expect(r.findings.length, inInclusiveRange(8, 14));
      expect(r.findings, hasLength(10));
      expect(r.warningCount, 1);
      expect(r.healthScore, 76);
      expect(r.exitCode, 1);
    });
  });

  test('Kırık Kemik: iki sözdizimi hatası', () {
    final r = analyzeSample('kirik_kemik');
    expect(r.findings, hasLength(2));
    expect(r.findings.every((f) => f.kind == RuleKind.syntax), isTrue);
    expect(r.findings.map((f) => f.line), [7, 15]);
    expect(r.exitCode, 1);
  });

  test('Sessiz Hata: empty_catches, dead_code, camel_case_types', () {
    final r = analyzeSample('sessiz_hata');
    expect(r.findings.map((f) => f.ruleId), [
      'camel_case_types',
      'empty_catches',
      'dead_code',
    ]);
    expect(r.exitCode, 0);
    expect(
      engine
          .analyze(
            sample('sessiz_hata').source,
            defaults.copyWith(fatalInfos: true),
          )
          .exitCode,
      1,
    );
  });

  test('Reçeteli Hasta: yorumlarla susturulmuş bulgular', () {
    final r = analyzeSample('receteli');
    expect(r.ignoredByComment, greaterThanOrEqualTo(2));
    expect(r.ignoredByComment, 5);
    expect(r.findings.map((f) => f.ruleId), ['prefer_single_quotes']);
  });

  test('Sağlıklı: 0 bulgu, puan 100', () {
    final r = analyzeSample('saglikli');
    expect(r.findings, isEmpty);
    expect(r.ignoredByComment, 0);
    expect(r.healthScore, 100);
    expect(r.exitCode, 0);
  });

  group('fix sonrası yeniden analiz', () {
    for (final s in engine.samples.map((p) => p.id)) {
      test('$s: düzeltilebilir bulgu kalmaz, sözdizimi hatası olmaz', () {
        final source = sample(s).source;
        final fixed = engine.fix(source, defaults);
        final after = engine.analyze(fixed.fixedSource, defaults);
        if (s == 'kirik_kemik') {
          expect(fixed.fixedSource, source);
          expect(fixed.appliedFixes, isEmpty);
          return;
        }
        expect(parsesCleanly(fixed.fixedSource), isTrue);
        expect(after.fixableCount, 0);
        expect(after.errorCount, 0);
      });
    }

    test('Alışveriş Sepeti: kural başına düzeltme sayıları', () {
      final fixed = engine.fix(sample('sepet').source, defaults);
      expect(fixed.appliedFixes, {
        'unnecessary_new': 1,
        'prefer_single_quotes': 2,
        'avoid_init_to_null': 1,
        'prefer_is_empty': 1,
        'prefer_final_locals': 2,
        'curly_braces_in_flow_control_structures': 1,
      });
      expect(fixed.total, 8);
      final after = engine.analyze(fixed.fixedSource, defaults);
      expect(after.findings.map((f) => f.ruleId), [
        'unused_local_variable',
        'avoid_print',
      ]);
      expect(after.healthScore, 92);
    });

    test('iç içe düzeltmeler birden çok turda uygulanır', () {
      final src = inFunction(
        '  if (new List<int>.empty().length == 0)\n'
        '    print("bos");',
      );
      final fixed = engine.fix(src, defaults);
      expect(parsesCleanly(fixed.fixedSource), isTrue);
      expect(engine.analyze(fixed.fixedSource, defaults).fixableCount, 0);
      expect(fixed.fixedSource, contains('if (List<int>.empty().isEmpty) {'));
      expect(fixed.fixedSource, contains("print('bos');"));
    });
  });
}
