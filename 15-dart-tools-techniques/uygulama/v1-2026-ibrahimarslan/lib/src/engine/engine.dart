/// Dart Kod Kliniği motoru: `dart analyze`, `dart fix` ve `dart format`'ın
/// küçük, eğitim amaçlı karşılığı. Saf Dart'tır (Flutter içe aktarmaz),
/// bu yüzden hem uygulamada hem CLI'da (bin/kod_klinigi.dart) kullanılır.
///
/// Genel API (aşağıdaki imzalar) SÖZLEŞMEDİR; gövdeler motor ajanınca doldurulur.
library;

import 'package:analyzer/dart/analysis/results.dart';
import 'package:analyzer/dart/analysis/utilities.dart';
import 'package:dart_style/dart_style.dart';

import 'ignore_comments.dart';
import 'models.dart';
import 'rules/raw_finding.dart';
import 'rules/rule_catalog.dart';
import 'rules/rule_visitor.dart';
import 'samples.dart';
import 'source_edit.dart';
import 'yaml.dart';

export 'models.dart';

class ClinicEngine {
  const ClinicEngine();

  /// `fix` en fazla bu kadar tur döner (iç içe düzeltmeler için).
  static const _maxFixPasses = 10;

  /// Desteklenen tüm kurallar (lint + analyzer tanıları). Sözdizimi
  /// hataları bu listede YOKTUR (her zaman açıktır).
  List<RuleInfo> get rules => ruleCatalog;

  /// Kimliğe göre kural (yoksa `null`).
  RuleInfo? ruleById(String id) => findRule(id);

  /// Önerilen varsayılan yapılandırma: tüm lint kuralları açık,
  /// override yok, `fatalInfos: false`, `fatalWarnings: true`, `pageWidth: 80`.
  AnalysisConfig defaultConfig() => AnalysisConfig(
    enabledRules: {
      for (final rule in ruleCatalog)
        if (rule.kind == RuleKind.lint) rule.id,
    },
  );

  /// Örnek hastalar (en az 5; APP_SPEC'teki sırayla).
  List<SamplePatient> get samples => samplePatients;

  /// `dart analyze` karşılığı. Asla fırlatmaz: sözdizimi hataları
  /// `RuleKind.syntax` bulguları olarak döner.
  AnalysisReport analyze(String source, AnalysisConfig config) {
    final stopwatch = Stopwatch()..start();
    final findings = <Finding>[];
    var ignored = 0;
    try {
      final parsed = parseString(content: source, throwIfDiagnostics: false);
      if (parsed.errors.isNotEmpty) {
        findings.addAll(_syntaxFindings(parsed));
      } else {
        final result = _diagnose(parsed, source, config);
        ignored = result.ignored;
        for (final raw in result.kept) {
          final location = parsed.lineInfo.getLocation(raw.offset);
          final rule = findRule(raw.ruleId)!;
          findings.add(
            Finding(
              ruleId: raw.ruleId,
              kind: rule.kind,
              severity: _severityOf(rule, config)!,
              messageTr: raw.messageTr,
              correctionTr: raw.correctionTr,
              offset: raw.offset,
              length: raw.length,
              line: location.lineNumber,
              column: location.columnNumber,
              fixable: raw.fixable && rule.hasFix,
            ),
          );
        }
      }
    } catch (e) {
      // "Asla fırlatmaz" sözleşmesi: beklenmeyen iç hata da bir bulgudur.
      findings.add(
        Finding(
          ruleId: 'internal_error',
          kind: RuleKind.syntax,
          severity: Severity.error,
          messageTr: 'Analiz sırasında beklenmeyen hata: $e',
          offset: 0,
          length: 0,
          line: 1,
          column: 1,
          fixable: false,
        ),
      );
    }
    findings.sort(
      (a, b) => a.offset != b.offset
          ? a.offset.compareTo(b.offset)
          : catalogIndex(a.ruleId).compareTo(catalogIndex(b.ruleId)),
    );
    stopwatch.stop();
    return AnalysisReport(
      findings: List.unmodifiable(findings),
      ignoredByComment: ignored,
      elapsed: stopwatch.elapsed,
      fatalInfos: config.fatalInfos,
      fatalWarnings: config.fatalWarnings,
    );
  }

  /// `dart fix --apply` karşılığı: açık ve düzeltilebilir kuralların
  /// düzeltmelerini uygular. Sözdizimi hatası varsa kaynağı aynen döndürür
  /// (`appliedFixes` boş).
  FixReport fix(String source, AnalysisConfig config) {
    final applied = <String, int>{};
    var current = source;
    for (var pass = 0; pass < _maxFixPasses; pass++) {
      final parsed = parseString(content: current, throwIfDiagnostics: false);
      if (parsed.errors.isNotEmpty) break;

      // Çakışan düzenlemeleri atla; bir sonraki turda yeniden denenir.
      final accepted = <SourceEdit>[];
      final passCounts = <String, int>{};
      for (final raw in _diagnose(parsed, current, config).kept) {
        if (!raw.fixable || !(findRule(raw.ruleId)?.hasFix ?? false)) continue;
        final conflicts = raw.edits.any((e) => accepted.any(e.overlaps));
        if (conflicts) continue;
        accepted.addAll(raw.edits);
        passCounts.update(raw.ruleId, (n) => n + 1, ifAbsent: () => 1);
      }
      if (accepted.isEmpty) break;

      final next = applyEdits(current, accepted);
      // Güvenlik ağı: düzeltme sözdizimini bozduysa bu turu geri al.
      final check = parseString(content: next, throwIfDiagnostics: false);
      if (check.errors.isNotEmpty) break;

      current = next;
      passCounts.forEach((rule, n) {
        applied.update(rule, (m) => m + n, ifAbsent: () => n);
      });
    }
    final ordered = applied.keys.toList()
      ..sort((a, b) => catalogIndex(a).compareTo(catalogIndex(b)));
    return FixReport(
      fixedSource: current,
      appliedFixes: {for (final id in ordered) id: applied[id]!},
    );
  }

  /// `dart format` karşılığı (gerçek `package:dart_style`).
  /// Sözdizimi hatasında [ClinicFormatException] fırlatır.
  String format(String source, {int pageWidth = 80}) {
    final parsed = parseString(content: source, throwIfDiagnostics: false);
    if (parsed.errors.isNotEmpty) {
      final first = parsed.errors.first;
      final location = parsed.lineInfo.getLocation(first.offset);
      throw ClinicFormatException(
        'Biçimlendirilemedi: kodda sözdizimi hatası var '
        '(satır ${location.lineNumber}, sütun ${location.columnNumber}: '
        '${first.message}). Önce hatayı düzeltin.',
      );
    }
    try {
      return DartFormatter(
        languageVersion: DartFormatter.latestLanguageVersion,
        pageWidth: pageWidth,
      ).format(source);
    } on FormatterException catch (e) {
      throw ClinicFormatException('Biçimlendirilemedi: ${e.message()}');
    }
  }

  /// Yapılandırmanın `analysis_options.yaml` karşılığı (okunaklı, yorumsuz):
  ///
  /// ```yaml
  /// analyzer:
  ///   errors:
  ///     unused_local_variable: error
  ///     dead_code: ignore
  /// linter:
  ///   rules:
  ///     - avoid_print
  /// formatter:
  ///   page_width: 80
  /// ```
  /// `analyzer:` bölümü yalnızca override varsa yazılır.
  String toAnalysisOptionsYaml(AnalysisConfig config) =>
      buildAnalysisOptionsYaml(config);

  /// Arayüzün "terminal şeridi" için eşdeğer komut,
  /// ör. `dart analyze --fatal-infos sepet.dart`.
  String analyzeCommand(String fileName, AnalysisConfig config) => [
    'dart analyze',
    if (config.fatalInfos) '--fatal-infos',
    if (!config.fatalWarnings) '--no-fatal-warnings',
    fileName,
  ].join(' ');

  // -----------------------------------------------------------------------
  // İç yardımcılar
  // -----------------------------------------------------------------------

  /// Ham bulguları yapılandırma ve ignore yorumlarına göre süzer.
  _Diagnosis _diagnose(
    ParseStringResult parsed,
    String source,
    AnalysisConfig config,
  ) {
    final ignores = IgnoreComments.parse(parsed.unit, source, parsed.lineInfo);
    final kept = <RawFinding>[];
    var ignored = 0;
    for (final raw in collectRawFindings(parsed.unit, source)) {
      final rule = findRule(raw.ruleId);
      if (rule == null || _severityOf(rule, config) == null) continue;
      final line = parsed.lineInfo.getLocation(raw.offset).lineNumber;
      if (ignores.isIgnored(rule.id, rule.kind, line)) {
        ignored++;
      } else {
        kept.add(raw);
      }
    }
    kept.sort((a, b) => a.offset.compareTo(b.offset));
    return _Diagnosis(kept, ignored);
  }

  /// Kuralın yapılandırmadaki etkin önem düzeyi; kapalı ya da `ignore`
  /// edilmişse `null`.
  Severity? _severityOf(RuleInfo rule, AnalysisConfig config) {
    if (rule.kind == RuleKind.lint && !config.enabledRules.contains(rule.id)) {
      return null;
    }
    if (config.severityOverrides.containsKey(rule.id)) {
      return config.severityOverrides[rule.id];
    }
    return rule.defaultSeverity;
  }

  List<Finding> _syntaxFindings(ParseStringResult parsed) => [
    for (final error in parsed.errors)
      Finding(
        ruleId: error.diagnosticCode.lowerCaseName,
        kind: RuleKind.syntax,
        severity: Severity.error,
        messageTr: 'Sözdizimi hatası: ${error.message}',
        offset: error.offset,
        length: error.length,
        line: parsed.lineInfo.getLocation(error.offset).lineNumber,
        column: parsed.lineInfo.getLocation(error.offset).columnNumber,
        fixable: false,
      ),
  ];
}

class _Diagnosis {
  const _Diagnosis(this.kept, this.ignored);
  final List<RawFinding> kept;
  final int ignored;
}
