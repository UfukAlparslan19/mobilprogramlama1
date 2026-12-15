/// Kod Kliniği'nin desteklediği kuralların kimlik kartları.
library;

import '../models.dart';

/// Kural kimlikleri (yazım hatalarına karşı tek kaynak).
abstract final class RuleIds {
  static const avoidPrint = 'avoid_print';
  static const unnecessaryNew = 'unnecessary_new';
  static const preferSingleQuotes = 'prefer_single_quotes';
  static const avoidInitToNull = 'avoid_init_to_null';
  static const preferIsEmpty = 'prefer_is_empty';
  static const preferFinalLocals = 'prefer_final_locals';
  static const curlyBraces = 'curly_braces_in_flow_control_structures';
  static const camelCaseTypes = 'camel_case_types';
  static const emptyCatches = 'empty_catches';
  static const unusedLocalVariable = 'unused_local_variable';
  static const deadCode = 'dead_code';
}

/// Desteklenen tüm kurallar; arayüzde bu sırayla listelenir.
const List<RuleInfo> ruleCatalog = [
  RuleInfo(
    id: RuleIds.avoidPrint,
    titleTr: 'print kullanmayın',
    descriptionTr:
        'print çıktısı üretimde kaybolur ve filtrelenemez. '
        'Bunun yerine bir loglama aracı kullanın.',
    kind: RuleKind.lint,
    defaultSeverity: Severity.info,
    hasFix: false,
  ),
  RuleInfo(
    id: RuleIds.unnecessaryNew,
    titleTr: 'Gereksiz new',
    descriptionTr:
        "Dart 2'den beri 'new' anahtar sözcüğü isteğe bağlıdır; "
        'yazmamak kodu sadeleştirir.',
    kind: RuleKind.lint,
    defaultSeverity: Severity.info,
    hasFix: true,
  ),
  RuleInfo(
    id: RuleIds.preferSingleQuotes,
    titleTr: 'Tek tırnak tercih edin',
    descriptionTr:
        'Dize sabitlerinde tutarlılık için tek tırnak kullanın; '
        'çift tırnak yalnızca içinde tek tırnak varsa gerekir.',
    kind: RuleKind.lint,
    defaultSeverity: Severity.info,
    hasFix: true,
  ),
  RuleInfo(
    id: RuleIds.avoidInitToNull,
    titleTr: 'null ile ilklendirmeyin',
    descriptionTr:
        "Boş bırakılabilir (nullable) değişkenler zaten 'null' ile başlar; "
        "' = null' yazmak gereksizdir.",
    kind: RuleKind.lint,
    defaultSeverity: Severity.info,
    hasFix: true,
  ),
  RuleInfo(
    id: RuleIds.preferIsEmpty,
    titleTr: 'isEmpty / isNotEmpty kullanın',
    descriptionTr:
        "'length == 0' yerine 'isEmpty', 'length > 0' yerine 'isNotEmpty' "
        'daha okunaklıdır ve bazı koleksiyonlarda daha hızlıdır.',
    kind: RuleKind.lint,
    defaultSeverity: Severity.info,
    hasFix: true,
  ),
  RuleInfo(
    id: RuleIds.preferFinalLocals,
    titleTr: 'Yerel değişkenlerde final',
    descriptionTr:
        "Hiç yeniden atanmayan yerel değişkeni 'var' yerine 'final' ile "
        'bildirin; niyetiniz okuyucuya açıkça görünür.',
    kind: RuleKind.lint,
    defaultSeverity: Severity.info,
    hasFix: true,
  ),
  RuleInfo(
    id: RuleIds.curlyBraces,
    titleTr: 'Akış denetiminde süslü parantez',
    descriptionTr:
        'if / for / while gövdelerini { } içine alın; sonradan eklenen '
        'satırların yanlışlıkla gövde dışında kalmasını önler.',
    kind: RuleKind.lint,
    defaultSeverity: Severity.info,
    hasFix: true,
  ),
  RuleInfo(
    id: RuleIds.camelCaseTypes,
    titleTr: 'Tür adları UpperCamelCase',
    descriptionTr:
        'Sınıf, enum, mixin ve typedef adları UpperCamelCase yazılır '
        '(ör. SepetOgesi), alt çizgiyle değil.',
    kind: RuleKind.lint,
    defaultSeverity: Severity.info,
    hasFix: false,
  ),
  RuleInfo(
    id: RuleIds.emptyCatches,
    titleTr: 'Boş catch bloğu',
    descriptionTr:
        'Boş catch hataları sessizce yutar. Hatayı işleyin, loglayın '
        'ya da neden yok sayıldığını bir yorumla açıklayın.',
    kind: RuleKind.lint,
    defaultSeverity: Severity.info,
    hasFix: false,
  ),
  RuleInfo(
    id: RuleIds.unusedLocalVariable,
    titleTr: 'Kullanılmayan yerel değişken',
    descriptionTr:
        'Bildirilen ama hiç okunmayan yerel değişken ölü yüktür; '
        'silin ya da kullanın.',
    kind: RuleKind.analyzer,
    defaultSeverity: Severity.warning,
    hasFix: false,
  ),
  RuleInfo(
    id: RuleIds.deadCode,
    titleTr: 'Ölü kod',
    descriptionTr:
        'return / throw / break / continue sonrasındaki ifadeler asla '
        'çalışmaz; silinmeli ya da yerleri düzeltilmelidir.',
    kind: RuleKind.analyzer,
    defaultSeverity: Severity.info,
    hasFix: false,
  ),
];

/// Kimliğe göre kural (yoksa `null`).
RuleInfo? findRule(String id) {
  for (final rule in ruleCatalog) {
    if (rule.id == id) return rule;
  }
  return null;
}

/// Kuralın katalogdaki sırası (bilinmeyen kurallar sona).
int catalogIndex(String id) {
  final index = ruleCatalog.indexWhere((r) => r.id == id);
  return index < 0 ? ruleCatalog.length : index;
}
