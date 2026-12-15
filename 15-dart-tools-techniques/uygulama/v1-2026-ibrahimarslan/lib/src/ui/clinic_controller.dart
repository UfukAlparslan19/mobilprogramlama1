import 'package:flutter/foundation.dart';

import '../engine/engine.dart';

/// Reçete ekranındaki önem seçicinin seçenekleri.
///
/// `analysis_options.yaml` karşılığı: [defaultLevel] → satır yok,
/// [ignore] → `kural: ignore`, diğerleri → `kural: info|warning|error`.
enum SeverityChoice {
  defaultLevel('varsayılan'),
  ignore('ignore'),
  info('info'),
  warning('warning'),
  error('error');

  const SeverityChoice(this.label);

  final String label;
}

/// Uygulamanın tek durum kaynağı: seçili hasta, kaynak kod, yapılandırma,
/// son muayene (analiz) raporu, son tedavi (fix) raporu ve biçimlendirme
/// önizlemesi. Arayüz bunu `ListenableBuilder` ile dinler.
class ClinicController extends ChangeNotifier {
  ClinicController({
    this.engine = const ClinicEngine(),
    this.showElapsed = true,
  }) : patients = List.unmodifiable(engine.samples),
       _config = engine.defaultConfig() {
    _selectedPatient = patients.isEmpty ? null : patients.first;
    _source = _selectedPatient?.source ?? '';
  }

  /// Gezinme sekmeleri (NavigationBar sırasıyla).
  static const tabMuayene = 0;
  static const tabTeshis = 1;
  static const tabTedavi = 2;
  static const tabRecete = 3;

  final ClinicEngine engine;
  final List<SamplePatient> patients;

  /// Teşhis ekranında analiz süresi (ms) gösterilsin mi? Ekran görüntüsü
  /// testleri, deterministik çıktı için kapatır.
  final bool showElapsed;

  SamplePatient? _selectedPatient;
  String _source = '';
  AnalysisConfig _config;
  AnalysisReport? _report;
  FixReport? _fixReport;
  int _tabIndex = tabMuayene;
  int _sourceRevision = 0;

  // Biçimlendirme önizlemesi önbelleği (kaynak + sayfa genişliği).
  String? _formatKey;
  String? _formatted;
  String? _formatError;

  SamplePatient? get selectedPatient => _selectedPatient;
  String get source => _source;
  AnalysisConfig get config => _config;
  AnalysisReport? get report => _report;
  FixReport? get fixReport => _fixReport;
  int get tabIndex => _tabIndex;

  /// Kaynak kod dışarıdan (hasta seçimi, tedavi aktarımı) değiştiğinde artar;
  /// editör metin denetleyicisini buna göre eşitler.
  int get sourceRevision => _sourceRevision;

  /// Terminal şeridinde görünen dosya adı.
  String get fileName => _selectedPatient?.fileName ?? 'hasta.dart';

  int get pageWidth => _config.pageWidth;

  /// Kaynak, en son muayeneden sonra değişti mi?
  bool get reportIsStale => _report != null && _reportSource != _source;
  String? _reportSource;

  /// `dart analyze ...` (motorun ürettiği eşdeğer komut).
  String get analyzeCommand => engine.analyzeCommand(fileName, _config);

  String get fixCommand => 'dart fix --apply';

  String get formatCommand => 'dart format --page-width=$pageWidth $fileName';

  /// Canlı `analysis_options.yaml` önizlemesi.
  String get analysisOptionsYaml => engine.toAnalysisOptionsYaml(_config);

  /// `dart format` önizlemesi; sözdizimi hatasında `null`
  /// (bkz. [formatError]).
  String? get formattedSource {
    _ensureFormatted();
    return _formatted;
  }

  /// [ClinicFormatException] mesajı (yoksa `null`).
  String? get formatError {
    _ensureFormatted();
    return _formatError;
  }

  bool isRuleEnabled(String ruleId) => _config.enabledRules.contains(ruleId);

  SeverityChoice severityChoiceFor(String ruleId) {
    final overrides = _config.severityOverrides;
    if (!overrides.containsKey(ruleId)) return SeverityChoice.defaultLevel;
    return switch (overrides[ruleId]) {
      null => SeverityChoice.ignore,
      Severity.info => SeverityChoice.info,
      Severity.warning => SeverityChoice.warning,
      Severity.error => SeverityChoice.error,
    };
  }

  // ---------------------------------------------------------------- eylemler

  void setTab(int index) {
    if (index == _tabIndex) return;
    _tabIndex = index;
    notifyListeners();
  }

  /// Örnek hastayı editöre yükler; önceki raporlar temizlenir.
  void selectPatient(SamplePatient patient) {
    _selectedPatient = patient;
    _setSourceInternal(patient.source);
    _report = null;
    _reportSource = null;
    _fixReport = null;
    notifyListeners();
  }

  /// Editörde yazılan metin. (Editörün kendisi zaten günceldir, bu yüzden
  /// [sourceRevision] artmaz.)
  void updateSource(String source) {
    if (source == _source) return;
    _source = source;
    _fixReport = null;
    notifyListeners();
  }

  /// `dart analyze`
  AnalysisReport analyze() {
    _runAnalysis();
    notifyListeners();
    return _report!;
  }

  /// "Muayene Et": analiz yapar ve Teşhis sekmesine geçer.
  void examine() {
    _runAnalysis();
    _tabIndex = tabTeshis;
    notifyListeners();
  }

  void toggleFatalInfos([bool? value]) {
    _config = _config.copyWith(fatalInfos: value ?? !_config.fatalInfos);
    _configChanged();
  }

  void toggleFatalWarnings([bool? value]) {
    _config = _config.copyWith(fatalWarnings: value ?? !_config.fatalWarnings);
    _configChanged();
  }

  /// Lint kuralını aç/kapat (`linter: rules:`).
  void toggleRule(String ruleId, [bool? enabled]) {
    final rules = Set<String>.of(_config.enabledRules);
    final enable = enabled ?? !rules.contains(ruleId);
    if (enable) {
      rules.add(ruleId);
    } else {
      rules.remove(ruleId);
    }
    _config = _config.copyWith(enabledRules: rules);
    _configChanged();
  }

  /// Kuralın önem düzeyini değiştir (`analyzer: errors:`).
  void setSeverity(String ruleId, SeverityChoice choice) {
    final overrides = Map<String, Severity?>.of(_config.severityOverrides);
    switch (choice) {
      case SeverityChoice.defaultLevel:
        overrides.remove(ruleId);
      case SeverityChoice.ignore:
        overrides[ruleId] = null;
      case SeverityChoice.info:
        overrides[ruleId] = Severity.info;
      case SeverityChoice.warning:
        overrides[ruleId] = Severity.warning;
      case SeverityChoice.error:
        overrides[ruleId] = Severity.error;
    }
    _config = _config.copyWith(severityOverrides: overrides);
    _configChanged();
  }

  /// `dart fix --apply`
  FixReport applyFix() {
    _fixReport = engine.fix(_source, _config);
    notifyListeners();
    return _fixReport!;
  }

  /// Tedavi sonucunu editöre aktarır ve yeniden muayene eder.
  void acceptFixedSource() {
    final fixed = _fixReport;
    if (fixed == null) return;
    _setSourceInternal(fixed.fixedSource);
    _fixReport = null;
    _runAnalysis();
    notifyListeners();
  }

  /// `formatter: page_width:` (40 / 80 / 120).
  void setPageWidth(int width) {
    if (width == _config.pageWidth) return;
    _config = _config.copyWith(pageWidth: width);
    notifyListeners();
  }

  // ---------------------------------------------------------------- yardımcı

  void _setSourceInternal(String source) {
    _source = source;
    _sourceRevision++;
  }

  void _runAnalysis() {
    _report = engine.analyze(_source, _config);
    _reportSource = _source;
  }

  void _configChanged() {
    if (_report != null) _runAnalysis();
    if (_fixReport != null) _fixReport = engine.fix(_source, _config);
    notifyListeners();
  }

  void _ensureFormatted() {
    final key = '${_config.pageWidth}\u0000$_source';
    if (key == _formatKey) return;
    _formatKey = key;
    try {
      _formatted = engine.format(_source, pageWidth: _config.pageWidth);
      _formatError = null;
    } on ClinicFormatException catch (e) {
      _formatted = null;
      _formatError = e.messageTr;
    }
  }
}
