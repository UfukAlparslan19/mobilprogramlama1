/// [AnalysisConfig] → `analysis_options.yaml` metni.
library;

import 'models.dart';
import 'rules/rule_catalog.dart';

/// Yapılandırmanın okunaklı, yorumsuz `analysis_options.yaml` karşılığı.
/// `analyzer:` bölümü yalnızca önem düzeyi override'ı varsa yazılır.
String buildAnalysisOptionsYaml(AnalysisConfig config) {
  final buffer = StringBuffer();

  if (config.severityOverrides.isNotEmpty) {
    final ids = config.severityOverrides.keys.toList()..sort(_byCatalog);
    buffer.writeln('analyzer:');
    buffer.writeln('  errors:');
    for (final id in ids) {
      final severity = config.severityOverrides[id];
      buffer.writeln('    $id: ${severity?.yamlName ?? 'ignore'}');
    }
  }

  buffer.writeln('linter:');
  if (config.enabledRules.isEmpty) {
    buffer.writeln('  rules: []');
  } else {
    buffer.writeln('  rules:');
    final rules = config.enabledRules.toList()..sort(_byCatalog);
    for (final id in rules) {
      buffer.writeln('    - $id');
    }
  }

  buffer.writeln('formatter:');
  buffer.writeln('  page_width: ${config.pageWidth}');
  return buffer.toString();
}

/// Katalog sırası; katalogda olmayanlar sonda, alfabetik.
int _byCatalog(String a, String b) {
  final byIndex = catalogIndex(a).compareTo(catalogIndex(b));
  return byIndex != 0 ? byIndex : a.compareTo(b);
}
