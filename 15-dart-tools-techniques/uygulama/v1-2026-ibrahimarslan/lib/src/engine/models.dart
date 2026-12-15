/// Dart Kod Kliniği motorunun veri modelleri.
///
/// Bu dosyadaki genel API bir SÖZLEŞMEDİR: arayüz (lib/src/ui) ve CLI
/// (bin/kod_klinigi.dart) yalnızca buradaki tiplere dayanır.
library;

/// Tanıların önem düzeyleri; dart.dev/tools/analysis'teki üç düzey.
///
/// Sıralama önemlidir: `index` büyüdükçe önem artar.
enum Severity {
  info('info'),
  warning('warning'),
  error('error');

  const Severity(this.yamlName);

  /// `analysis_options.yaml` içindeki yazımı (`info`, `warning`, `error`).
  final String yamlName;
}

/// Kuralın türü: bir linter kuralı mı, yoksa analyzer'ın kendi tanısı mı?
enum RuleKind {
  /// `linter: rules:` altında açılan lint kuralı.
  lint,

  /// Analyzer'ın yerleşik tanısı (ör. `unused_local_variable`, `dead_code`).
  analyzer,

  /// Ayrıştırıcının (parser) bulduğu sözdizimi hatası.
  syntax,
}

/// Bir kuralın kimlik kartı (arayüzde "Reçete" ekranında listelenir).
class RuleInfo {
  const RuleInfo({
    required this.id,
    required this.titleTr,
    required this.descriptionTr,
    required this.kind,
    required this.defaultSeverity,
    required this.hasFix,
  });

  /// dart.dev'deki gerçek ad, ör. `avoid_print`.
  final String id;

  /// Kısa Türkçe başlık, ör. "print kullanmayın".
  final String titleTr;

  /// Bir-iki cümlelik Türkçe açıklama.
  final String descriptionTr;

  final RuleKind kind;
  final Severity defaultSeverity;

  /// `dart fix` benzeri otomatik düzeltmesi var mı?
  final bool hasFix;

  /// Belgelendirme bağlantısı.
  String get docsUrl => switch (kind) {
    RuleKind.lint => 'https://dart.dev/tools/linter-rules/$id',
    RuleKind.analyzer => 'https://dart.dev/tools/diagnostics/$id',
    RuleKind.syntax => 'https://dart.dev/tools/diagnostics',
  };
}

/// Tek bir tanı (bulgu).
class Finding {
  const Finding({
    required this.ruleId,
    required this.kind,
    required this.severity,
    required this.messageTr,
    this.correctionTr,
    required this.offset,
    required this.length,
    required this.line,
    required this.column,
    required this.fixable,
  });

  final String ruleId;
  final RuleKind kind;

  /// Yapılandırma (severity override) uygulandıktan SONRAKİ önem düzeyi.
  final Severity severity;

  final String messageTr;

  /// Nasıl düzeltilir? (isteğe bağlı Türkçe öneri)
  final String? correctionTr;

  /// Kaynak koddaki konum (0 tabanlı offset; 1 tabanlı satır/sütun).
  final int offset;
  final int length;
  final int line;
  final int column;

  /// Bu bulgu `fix` ile otomatik düzeltilebilir mi?
  final bool fixable;

  @override
  String toString() =>
      '${severity.yamlName} - $line:$column - $messageTr - $ruleId';
}

/// `analysis_options.yaml` + `dart analyze` bayraklarının karşılığı.
class AnalysisConfig {
  const AnalysisConfig({
    required this.enabledRules,
    this.severityOverrides = const {},
    this.fatalInfos = false,
    this.fatalWarnings = true,
    this.pageWidth = 80,
  });

  /// Açık olan lint kuralları (`linter: rules:`). Analyzer tanıları ve
  /// sözdizimi hataları her zaman çalışır; onlar yalnızca
  /// [severityOverrides] ile `ignore` edilebilir.
  final Set<String> enabledRules;

  /// `analyzer: errors:` karşılığı. Değer `null` ise kural `ignore` edilir.
  final Map<String, Severity?> severityOverrides;

  /// `dart analyze --fatal-infos`
  final bool fatalInfos;

  /// `dart analyze --[no-]fatal-warnings` (varsayılan: açık)
  final bool fatalWarnings;

  /// `formatter: page_width:` (varsayılan 80)
  final int pageWidth;

  AnalysisConfig copyWith({
    Set<String>? enabledRules,
    Map<String, Severity?>? severityOverrides,
    bool? fatalInfos,
    bool? fatalWarnings,
    int? pageWidth,
  }) {
    return AnalysisConfig(
      enabledRules: enabledRules ?? this.enabledRules,
      severityOverrides: severityOverrides ?? this.severityOverrides,
      fatalInfos: fatalInfos ?? this.fatalInfos,
      fatalWarnings: fatalWarnings ?? this.fatalWarnings,
      pageWidth: pageWidth ?? this.pageWidth,
    );
  }
}

/// Bir "muayene"nin (`dart analyze`) sonucu.
class AnalysisReport {
  const AnalysisReport({
    required this.findings,
    required this.ignoredByComment,
    required this.elapsed,
    required this.fatalInfos,
    required this.fatalWarnings,
  });

  /// Satır/sütuna göre sıralı bulgular.
  final List<Finding> findings;

  /// `// ignore:` / `// ignore_for_file:` yorumlarıyla susturulan bulgu sayısı.
  final int ignoredByComment;

  final Duration elapsed;
  final bool fatalInfos;
  final bool fatalWarnings;

  int get errorCount => _count(Severity.error);
  int get warningCount => _count(Severity.warning);
  int get infoCount => _count(Severity.info);
  int get fixableCount => findings.where((f) => f.fixable).length;

  int _count(Severity s) => findings.where((f) => f.severity == s).length;

  /// dart.dev/tools/dart-analyze ile aynı kural: error → başarısız;
  /// warning → `fatalWarnings` ise başarısız; info → `fatalInfos` ise başarısız.
  bool get failed =>
      errorCount > 0 ||
      (fatalWarnings && warningCount > 0) ||
      (fatalInfos && infoCount > 0);

  /// Başarısızsa 1, değilse 0.
  int get exitCode => failed ? 1 : 0;

  /// 100 - (15*error + 6*warning + 2*info), [0, 100] aralığında.
  int get healthScore =>
      (100 - (15 * errorCount + 6 * warningCount + 2 * infoCount)).clamp(
        0,
        100,
      );
}

/// Bir "tedavi"nin (`dart fix --apply`) sonucu.
class FixReport {
  const FixReport({required this.fixedSource, required this.appliedFixes});

  final String fixedSource;

  /// Kural kimliği → uygulanan düzeltme sayısı.
  final Map<String, int> appliedFixes;

  int get total => appliedFixes.values.fold(0, (a, b) => a + b);
}

/// Örnek "hasta" kodu.
class SamplePatient {
  const SamplePatient({
    required this.id,
    required this.nameTr,
    required this.complaintTr,
    required this.fileName,
    required this.source,
  });

  final String id;

  /// ör. "Alışveriş Sepeti"
  final String nameTr;

  /// Kısa "şikâyet" açıklaması, ör. "Stil sorunları ve kullanılmayan değişken".
  final String complaintTr;

  /// Terminal şeridinde gösterilecek dosya adı, ör. `sepet.dart`.
  final String fileName;

  final String source;
}

/// Biçimlendirme, sözdizimi hatası yüzünden yapılamadığında fırlatılır.
class ClinicFormatException implements Exception {
  const ClinicFormatException(this.messageTr);
  final String messageTr;

  @override
  String toString() => messageTr;
}
