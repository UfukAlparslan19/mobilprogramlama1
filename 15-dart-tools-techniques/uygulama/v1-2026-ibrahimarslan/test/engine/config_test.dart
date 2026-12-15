import 'package:flutter_test/flutter_test.dart';

import 'test_helpers.dart';

void main() {
  group('ignore yorumları', () {
    test('// ignore: aynı satırın sonunda susturur ve sayılır', () {
      final src = inFunction("  print('a'); // ignore: avoid_print");
      final r = engine.analyze(src, defaults);
      expect(r.findings.where((f) => f.ruleId == 'avoid_print'), isEmpty);
      expect(r.ignoredByComment, 1);
    });

    test('// ignore: bir üst satırda ve birden çok kuralla susturur', () {
      final src = inFunction(
        '  // ignore: prefer_final_locals, unused_local_variable\n'
        '  var x = 1;\n'
        '  var y = 2;',
      );
      final r = engine.analyze(src, defaults);
      expect(r.ignoredByComment, 2);
      // y'nin bulguları susturulmadı (yorum yalnızca bir sonraki satır için).
      expect(r.findings.map((f) => f.line).toSet(), {4});
      expect(r.findings, hasLength(2));
    });

    test('// ignore: başka kural adı susturmaz', () {
      final src = inFunction("  print('a'); // ignore: empty_catches");
      final r = engine.analyze(src, defaults);
      expect(r.findings.where((f) => f.ruleId == 'avoid_print'), hasLength(1));
      expect(r.ignoredByComment, 0);
    });

    test('// ignore_for_file: tüm dosyada susturur', () {
      final src =
          '// ignore_for_file: avoid_print, prefer_single_quotes\n'
          '${inFunction('  print("a");\n  print("b");')}';
      final r = engine.analyze(src, defaults);
      expect(r.findings, isEmpty);
      expect(r.ignoredByComment, 4);
    });

    test('// ignore_for_file: type=lint yalnızca lint türünü susturur', () {
      final src =
          '// ignore_for_file: type=lint\n'
          '${inFunction('  print("a");\n  var x = new List<int>.empty();')}';
      final r = engine.analyze(src, defaults);
      // unused_local_variable bir analyzer tanısıdır: susturulmaz.
      expect(r.findings.map((f) => f.ruleId), ['unused_local_variable']);
      expect(r.ignoredByComment, 4);
    });

    test('dize içindeki "// ignore:" metni yorum sayılmaz', () {
      final src = inFunction("  print('// ignore: avoid_print');");
      final r = engine.analyze(src, defaults);
      expect(r.findings.where((f) => f.ruleId == 'avoid_print'), hasLength(1));
    });

    test('susturulan bulgular fix ile düzeltilmez', () {
      const src = 'final a = "x"; // ignore: prefer_single_quotes\n';
      expect(engine.fix(src, defaults).fixedSource, src);
    });
  });

  group('yapılandırma (severity override / kural aç-kapa)', () {
    final src = inFunction("  print('a');\n  final toplam = 0;");

    test('kapalı lint kuralı raporlanmaz', () {
      final c = defaults.copyWith(enabledRules: {'unnecessary_new'});
      final r = engine.analyze(src, c);
      expect(r.findings.map((f) => f.ruleId), ['unused_local_variable']);
    });

    test('override: info → warning ve warning → error', () {
      final c = defaults.copyWith(
        severityOverrides: {
          'avoid_print': Severity.warning,
          'unused_local_variable': Severity.error,
        },
      );
      final r = engine.analyze(src, c);
      expect(r.warningCount, 1);
      expect(r.errorCount, 1);
      expect(r.infoCount, 0);
    });

    test('override: warning → info', () {
      final c = defaults.copyWith(
        severityOverrides: {'unused_local_variable': Severity.info},
      );
      final r = engine.analyze(src, c);
      expect(r.infoCount, 2);
      expect(r.exitCode, 0);
    });

    test('override null (ignore): hiç raporlanmaz ve sayılmaz', () {
      final c = defaults.copyWith(
        severityOverrides: {'unused_local_variable': null, 'avoid_print': null},
      );
      final r = engine.analyze(src, c);
      expect(r.findings, isEmpty);
      expect(r.ignoredByComment, 0);
    });

    test('ignore edilen kural fix ile de düzeltilmez', () {
      const s = 'final b = new StringBuffer();\n';
      final c = defaults.copyWith(severityOverrides: {'unnecessary_new': null});
      expect(engine.fix(s, c).fixedSource, s);
    });
  });

  group('çıkış kodu anlambilimi', () {
    // 1 info (avoid_print) + 1 warning (unused_local_variable)
    final infoAndWarning = inFunction("  print('a');\n  final toplam = 0;");
    final onlyInfo = inFunction("  print('a');");

    test('yalnızca info: varsayılan 0, --fatal-infos ile 1', () {
      expect(engine.analyze(onlyInfo, defaults).exitCode, 0);
      final fatal = defaults.copyWith(fatalInfos: true);
      expect(engine.analyze(onlyInfo, fatal).exitCode, 1);
    });

    test('warning: varsayılan 1, --no-fatal-warnings ile 0', () {
      expect(engine.analyze(infoAndWarning, defaults).exitCode, 1);
      final relaxed = defaults.copyWith(fatalWarnings: false);
      final r = engine.analyze(infoAndWarning, relaxed);
      expect(r.failed, isFalse);
      expect(r.exitCode, 0);
    });

    test('--no-fatal-warnings + --fatal-infos: info yüzünden 1', () {
      final c = defaults.copyWith(fatalWarnings: false, fatalInfos: true);
      expect(engine.analyze(infoAndWarning, c).exitCode, 1);
    });

    test('error her zaman başarısız', () {
      final c = defaults.copyWith(fatalWarnings: false, fatalInfos: false);
      expect(engine.analyze('void f( {', c).exitCode, 1);
    });

    test('temiz kod: her kombinasyonda 0', () {
      for (final infos in [false, true]) {
        for (final warnings in [false, true]) {
          final c = defaults.copyWith(
            fatalInfos: infos,
            fatalWarnings: warnings,
          );
          expect(engine.analyze('void main() {}\n', c).exitCode, 0);
        }
      }
    });

    test('rapor bayrakları yapılandırmadan gelir', () {
      final c = defaults.copyWith(fatalInfos: true, fatalWarnings: false);
      final r = engine.analyze(onlyInfo, c);
      expect(r.fatalInfos, isTrue);
      expect(r.fatalWarnings, isFalse);
    });
  });

  group('sağlık puanı', () {
    test('100 - (15*error + 6*warning + 2*info)', () {
      final src = inFunction("  print('a');\n  final toplam = 0;");
      expect(engine.analyze(src, defaults).healthScore, 100 - 6 - 2);
      expect(engine.analyze('void main() {}\n', defaults).healthScore, 100);
    });

    test('alt sınır 0', () {
      final body = List.generate(60, (i) => "  print('$i');").join('\n');
      expect(engine.analyze(inFunction(body), defaults).healthScore, 0);
    });
  });

  test('analyzeCommand: terminal şeridi komutu', () {
    expect(engine.analyzeCommand('a.dart', defaults), 'dart analyze a.dart');
    expect(
      engine.analyzeCommand(
        'sepet.dart',
        defaults.copyWith(fatalInfos: true, fatalWarnings: false),
      ),
      'dart analyze --fatal-infos --no-fatal-warnings sepet.dart',
    );
  });
}
