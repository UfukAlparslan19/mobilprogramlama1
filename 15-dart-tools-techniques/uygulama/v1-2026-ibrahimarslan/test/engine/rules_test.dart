import 'package:flutter_test/flutter_test.dart';

import 'test_helpers.dart';

void main() {
  group('avoid_print', () {
    test('üst düzey print çağrısını bulur', () {
      final f = findingsOf('avoid_print', inFunction("  print('x');"));
      expect(f, hasLength(1));
      expect(f.single.line, 2);
      expect(f.single.column, 3);
      expect(f.single.fixable, isFalse);
      expect(f.single.severity, Severity.info);
    });

    test('nesne üzerindeki print metodunu raporlamaz', () {
      final src = inFunction(
        "  final logger = Logger();\n  logger.print('x');",
      );
      expect(findingsOf('avoid_print', src), isEmpty);
    });
  });

  group('unnecessary_new', () {
    const src = 'final b = new StringBuffer();\n';

    test('new anahtar sözcüğünü bulur', () {
      final f = findingsOf('unnecessary_new', src);
      expect(f, hasLength(1));
      expect(f.single.fixable, isTrue);
    });

    test('new olmadan ve const ile raporlamaz', () {
      const ok = 'final b = StringBuffer();\nconst d = Duration();\n';
      expect(findingsOf('unnecessary_new', ok), isEmpty);
    });

    test('düzeltme: new siler', () {
      final r = fixOnly('unnecessary_new', src);
      expect(r.fixedSource, 'final b = StringBuffer();\n');
      expect(r.appliedFixes, {'unnecessary_new': 1});
    });
  });

  group('prefer_single_quotes', () {
    test('çift tırnaklı düz ve interpolasyonlu dizeleri bulur', () {
      const src = 'final a = "merhaba";\nfinal b = "ad: \$a";\n';
      expect(findingsOf('prefer_single_quotes', src), hasLength(2));
    });

    test(
      'tek tırnak, içinde tek tırnak olan, raw ve çok satırlıları atlar',
      () {
        const src =
            "final a = 'merhaba';\n"
            'final b = "KDV\'yi hesapla";\n'
            'final c = r"C:\\yol";\n'
            'final d = """\nçok satırlı\n""";\n';
        expect(findingsOf('prefer_single_quotes', src), isEmpty);
      },
    );

    test('düzeltme: dış tırnakları çevirir', () {
      const src = 'final a = "merhaba";\nfinal b = "ad: \${a.length}";\n';
      final r = fixOnly('prefer_single_quotes', src);
      expect(
        r.fixedSource,
        "final a = 'merhaba';\nfinal b = 'ad: \${a.length}';\n",
      );
      expect(r.appliedFixes['prefer_single_quotes'], 2);
    });
  });

  group('avoid_init_to_null', () {
    test('nullable ve var değişkende = null bulur', () {
      final src = inFunction('  String? a = null;\n  var b = null;\n  a; b;');
      expect(findingsOf('avoid_init_to_null', src), hasLength(2));
    });

    test('final / const ve null olmayan ilk değeri atlar', () {
      final src = inFunction(
        '  final String? a = null;\n  String? b = "x";\n  a; b;',
      );
      expect(findingsOf('avoid_init_to_null', src), isEmpty);
    });

    test('düzeltme: " = null" siler', () {
      final r = fixOnly('avoid_init_to_null', 'String? ad = null;\n');
      expect(r.fixedSource, 'String? ad;\n');
    });
  });

  group('prefer_is_empty', () {
    test('length karşılaştırmalarını bulur', () {
      final src = inFunction(
        '  if (list.length == 0) {}\n'
        '  if (list.length > 0) {}\n'
        '  if (list.length != 0) {}\n'
        '  if (0 == list.length) {}',
      );
      expect(findingsOf('prefer_is_empty', src), hasLength(4));
    });

    test('başka sayılarla ve null-aware erişimle raporlamaz', () {
      final src = inFunction(
        '  if (list.length == 3) {}\n'
        '  List<int>? l;\n'
        '  if (l?.length == 0) {}',
      );
      expect(findingsOf('prefer_is_empty', src), isEmpty);
    });

    test('düzeltme: isEmpty / isNotEmpty', () {
      final src = inFunction(
        '  if (list.length == 0) {}\n  if (list.length > 0) {}',
      );
      final r = fixOnly('prefer_is_empty', src);
      expect(r.fixedSource, contains('if (list.isEmpty) {}'));
      expect(r.fixedSource, contains('if (list.isNotEmpty) {}'));
      expect(r.appliedFixes['prefer_is_empty'], 2);
    });
  });

  group('prefer_final_locals', () {
    test('yeniden atanmayan var değişkeni bulur', () {
      final src = inFunction('  var x = 1;\n  list.add(x);');
      final f = findingsOf('prefer_final_locals', src);
      expect(f, hasLength(1));
      expect(f.single.messageTr, contains("'x'"));
    });

    test('yeniden atanan (=, +=, ++), final ve for değişkenlerini atlar', () {
      final src = inFunction(
        '  var a = 1;\n  a = 2;\n'
        '  var b = 1;\n  b += 2;\n'
        '  var c = 1;\n  c++;\n'
        '  final d = 1;\n'
        '  for (var i = 0; i < 3; i++) {}\n'
        '  list.addAll([a, b, c, d]);',
      );
      expect(findingsOf('prefer_final_locals', src), isEmpty);
    });

    test('düzeltme: var → final', () {
      final src = inFunction('  var x = 1;\n  list.add(x);');
      final r = fixOnly('prefer_final_locals', src);
      expect(r.fixedSource, contains('  final x = 1;'));
    });
  });

  group('curly_braces_in_flow_control_structures', () {
    test('çok satırlı if, else, for ve while gövdesini bulur', () {
      final src = inFunction(
        '  if (list.isEmpty)\n    return;\n'
        '  if (list.length == 1) {\n    list.clear();\n  } else\n    list.add(1);\n'
        '  for (final x in list)\n    list.remove(x);\n'
        '  while (list.isNotEmpty) list.removeLast();',
      );
      expect(
        findingsOf('curly_braces_in_flow_control_structures', src),
        hasLength(4),
      );
    });

    test('blok gövdeleri ve tek satırlık else\'siz if\'i atlar', () {
      final src = inFunction(
        '  if (list.isEmpty) return;\n'
        '  if (list.isEmpty) {\n    return;\n  } else if (list.length > 2) {\n'
        '    list.clear();\n  }',
      );
      expect(
        findingsOf('curly_braces_in_flow_control_structures', src),
        isEmpty,
      );
    });

    test('düzeltme: gövdeyi { } içine alır (else ile birlikte)', () {
      final src = inFunction(
        '  if (list.isEmpty)\n    list.add(1);\n  else\n    list.clear();',
      );
      final r = fixOnly('curly_braces_in_flow_control_structures', src);
      expect(
        r.fixedSource,
        inFunction(
          '  if (list.isEmpty) {\n    list.add(1);\n  } else {\n'
          '    list.clear();\n  }',
        ),
      );
      expect(r.appliedFixes['curly_braces_in_flow_control_structures'], 2);
      expect(parsesCleanly(r.fixedSource), isTrue);
    });

    test('düzeltme: for, while, do-while ve iç içe if', () {
      final src = inFunction(
        '  for (final x in list)\n    list.remove(x);\n'
        '  while (list.isNotEmpty) list.removeLast();\n'
        '  do\n    list.add(1);\n  while (list.length < 3);\n'
        '  if (list.isEmpty)\n    if (list.length < 2)\n      list.clear();',
      );
      const rule = 'curly_braces_in_flow_control_structures';
      final r = fixOnly(rule, src);
      expect(parsesCleanly(r.fixedSource), isTrue);
      expect(r.appliedFixes[rule], 5);
      expect(findingsOf(rule, r.fixedSource), isEmpty);
      expect(r.fixedSource, contains('  do {\n    list.add(1);\n  } while'));
    });

    test('gövde öncesinde yorum varsa bulgu düzeltilemez olarak kalır', () {
      final src = inFunction('  if (list.isEmpty) // boşsa\n    return;');
      const rule = 'curly_braces_in_flow_control_structures';
      final f = findingsOf(rule, src);
      expect(f, hasLength(1));
      expect(f.single.fixable, isFalse);
      expect(fixOnly(rule, src).fixedSource, src);
    });
  });

  group('camel_case_types', () {
    test('alt çizgili ve küçük harfli tür adlarını bulur', () {
      const src =
          'class sepet_ogesi {}\nenum renk { kirmizi }\nmixin yuzer {}\n'
          'typedef islem = void Function();\n';
      final f = findingsOf('camel_case_types', src);
      expect(f, hasLength(4));
      expect(f.first.correctionTr, contains('SepetOgesi'));
      expect(f.every((x) => !x.fixable), isTrue);
    });

    test('UpperCamelCase ve özel (_) adları kabul eder', () {
      const src = 'class SepetOgesi {}\nclass _Gizli {}\nenum Renk { a }\n';
      expect(findingsOf('camel_case_types', src), isEmpty);
    });
  });

  group('empty_catches', () {
    test('boş catch bloğunu bulur', () {
      final src = inFunction('  try {\n    list.clear();\n  } catch (e) {}');
      expect(findingsOf('empty_catches', src), hasLength(1));
    });

    test('içinde ifade ya da açıklayıcı yorum olan catch\'i atlar', () {
      final src = inFunction(
        '  try {\n    list.clear();\n  } catch (e) {\n    // Bilerek yok sayıldı.\n  }\n'
        '  try {\n    list.clear();\n  } on StateError {\n    rethrow;\n  }',
      );
      expect(findingsOf('empty_catches', src), isEmpty);
    });
  });

  group('unused_local_variable', () {
    test('hiç başvurulmayan yerel değişkeni warning olarak bulur', () {
      final src = inFunction('  final toplam = 0;');
      final f = findingsOf('unused_local_variable', src);
      expect(f, hasLength(1));
      expect(f.single.severity, Severity.warning);
      expect(f.single.messageTr, contains("'toplam'"));
    });

    test('kullanılan, interpolasyonda geçen ve _ ile başlayanları atlar', () {
      final src = inFunction(
        '  final a = 1;\n  final b = 2;\n  final _c = 3;\n'
        "  list.add(a);\n  print('\$b');",
      );
      expect(findingsOf('unused_local_variable', src), isEmpty);
    });
  });

  group('dead_code', () {
    test('return sonrası ifadeleri TEK bulgu olarak raporlar', () {
      final src = inFunction('  return;\n  list.add(1);\n  list.add(2);');
      final f = findingsOf('dead_code', src);
      expect(f, hasLength(1));
      expect(f.single.line, 3);
      // Bulgu, ilk ölü ifadeden bloğun sonuna kadar uzanır.
      expect(
        src.substring(f.single.offset, f.single.offset + f.single.length),
        'list.add(1);\n  list.add(2);',
      );
    });

    test('throw / break / continue sonrası da ölü kodu bulur', () {
      final src = inFunction(
        '  for (final x in list) {\n    if (x > 1) {\n      break;\n'
        '      list.add(x);\n    }\n    continue;\n    list.add(0);\n  }\n'
        "  throw StateError('x');\n  list.clear();",
      );
      expect(findingsOf('dead_code', src), hasLength(3));
    });

    test('son ifade return ise raporlamaz', () {
      final src = inFunction(
        '  list.add(1);\n  if (list.isEmpty) return;\n  list.clear();\n  return;',
      );
      expect(findingsOf('dead_code', src), isEmpty);
    });
  });

  group('sözdizimi hataları', () {
    test('parseString hatalarını error olarak döndürür, fırlatmaz', () {
      final report = engine.analyze('void f() {\n  final a = 1\n}\n', defaults);
      expect(report.errorCount, greaterThan(0));
      final f = report.findings.first;
      expect(f.kind, RuleKind.syntax);
      expect(f.ruleId, 'expected_token');
      expect(f.messageTr, startsWith('Sözdizimi hatası: '));
      expect(report.exitCode, 1);
    });

    test('sözdizimi hatasında fix kaynağı aynen döndürür', () {
      const src = 'void f() {\n  var a = new List<int>.empty()\n}\n';
      final r = engine.fix(src, defaults);
      expect(r.fixedSource, src);
      expect(r.appliedFixes, isEmpty);
    });
  });

  group('kural kataloğu', () {
    test('11 kural; sözdizimi hataları listede yok; ruleById çalışır', () {
      expect(engine.rules, hasLength(11));
      expect(engine.rules.any((r) => r.kind == RuleKind.syntax), isFalse);
      expect(engine.ruleById('avoid_print')?.hasFix, isFalse);
      expect(engine.ruleById('unnecessary_new')?.hasFix, isTrue);
      expect(engine.ruleById('yok_boyle_kural'), isNull);
      expect(
        engine.ruleById('unused_local_variable')?.defaultSeverity,
        Severity.warning,
      );
      expect(
        engine.ruleById('avoid_print')?.docsUrl,
        'https://dart.dev/tools/linter-rules/avoid_print',
      );
    });

    test('varsayılan yapılandırma: tüm lint kuralları açık', () {
      final c = engine.defaultConfig();
      expect(c.enabledRules, hasLength(9));
      expect(c.enabledRules, isNot(contains('dead_code')));
      expect(c.severityOverrides, isEmpty);
      expect(c.fatalInfos, isFalse);
      expect(c.fatalWarnings, isTrue);
      expect(c.pageWidth, 80);
    });
  });
}
