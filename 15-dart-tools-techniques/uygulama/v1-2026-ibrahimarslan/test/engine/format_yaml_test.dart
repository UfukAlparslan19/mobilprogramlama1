import 'package:flutter_test/flutter_test.dart';

import 'test_helpers.dart';

void main() {
  group('format (package:dart_style)', () {
    test('dağınık kodu biçimlendirir', () {
      expect(
        engine.format('void main(){print( 1 );}'),
        'void main() {\n  print(1);\n}\n',
      );
    });

    test('sayfa genişliği 80 ile 120 farklı sonuç verir', () {
      const src =
          'double hesapla(double birimFiyat, int adet, double indirimOrani, '
          'double kdvOrani) => birimFiyat * adet * (1 - indirimOrani) * '
          '(1 + kdvOrani);\n';
      final at80 = engine.format(src);
      final at120 = engine.format(src, pageWidth: 120);
      expect(at80, isNot(at120));
      expect(at80.split('\n').every((l) => l.length <= 80), isTrue);
      expect(
        '\n'.allMatches(at120).length,
        lessThan('\n'.allMatches(at80).length),
      );
    });

    test('sözdizimi hatasında ClinicFormatException fırlatır', () {
      expect(
        () => engine.format('void main() {\n  final a = 1\n}\n'),
        throwsA(
          isA<ClinicFormatException>().having(
            (e) => e.messageTr,
            'messageTr',
            contains('sözdizimi hatası'),
          ),
        ),
      );
    });
  });

  group('toAnalysisOptionsYaml', () {
    test('override yoksa analyzer bölümü yazılmaz', () {
      final yaml = engine.toAnalysisOptionsYaml(
        defaults.copyWith(
          enabledRules: {'prefer_single_quotes', 'avoid_print'},
        ),
      );
      expect(
        yaml,
        'linter:\n'
        '  rules:\n'
        '    - avoid_print\n'
        '    - prefer_single_quotes\n'
        'formatter:\n'
        '  page_width: 80\n',
      );
    });

    test('override (ignore dahil) ve sayfa genişliği yazılır', () {
      final yaml = engine.toAnalysisOptionsYaml(
        defaults.copyWith(
          enabledRules: {'avoid_print'},
          severityOverrides: {
            'dead_code': null,
            'unused_local_variable': Severity.error,
            'avoid_print': Severity.warning,
          },
          pageWidth: 120,
        ),
      );
      expect(
        yaml,
        'analyzer:\n'
        '  errors:\n'
        '    avoid_print: warning\n'
        '    unused_local_variable: error\n'
        '    dead_code: ignore\n'
        'linter:\n'
        '  rules:\n'
        '    - avoid_print\n'
        'formatter:\n'
        '  page_width: 120\n',
      );
    });

    test('varsayılan yapılandırma tüm lint kurallarını listeler', () {
      final yaml = engine.toAnalysisOptionsYaml(defaults);
      expect(yaml, isNot(contains('analyzer:')));
      expect('    - '.allMatches(yaml), hasLength(9));
    });

    test('hiç kural açık değilse boş liste', () {
      final yaml = engine.toAnalysisOptionsYaml(
        defaults.copyWith(enabledRules: {}),
      );
      expect(yaml, contains('  rules: []\n'));
    });
  });
}
