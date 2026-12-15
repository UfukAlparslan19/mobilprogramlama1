import 'package:analyzer/dart/analysis/utilities.dart';
import 'package:kod_klinigi/src/engine/engine.dart';

export 'package:kod_klinigi/src/engine/engine.dart';

const engine = ClinicEngine();

AnalysisConfig get defaults => engine.defaultConfig();

/// [source] kodunu yalnızca [rule] açıkken analiz eder (lint ise), ya da
/// varsayılan yapılandırmayla (analyzer tanısı ise) ve o kuralın
/// bulgularını döndürür.
List<Finding> findingsOf(String rule, String source, {AnalysisConfig? config}) {
  return engine
      .analyze(source, config ?? defaults)
      .findings
      .where((f) => f.ruleId == rule)
      .toList();
}

/// Yalnızca [rule] açıkken `fix` uygular.
FixReport fixOnly(String rule, String source) {
  final config = defaults.copyWith(
    enabledRules: {rule},
    severityOverrides: {
      // Analyzer tanılarını da kapat ki yalnızca istenen kural çalışsın.
      for (final r in engine.rules)
        if (r.kind == RuleKind.analyzer && r.id != rule) r.id: null,
    },
  );
  return engine.fix(source, config);
}

/// Kaynak sözdizimsel olarak geçerli mi?
bool parsesCleanly(String source) =>
    parseString(content: source, throwIfDiagnostics: false).errors.isEmpty;

/// Kodu bir fonksiyon gövdesine sarar.
String inFunction(String body) => 'void f(List<int> list) {\n$body\n}\n';
