import '../source_edit.dart';

/// Yapılandırma ve ignore yorumları uygulanmadan ÖNCEKİ ham bulgu.
class RawFinding {
  const RawFinding({
    required this.ruleId,
    required this.offset,
    required this.length,
    required this.messageTr,
    this.correctionTr,
    this.edits = const [],
  });

  final String ruleId;
  final int offset;
  final int length;
  final String messageTr;
  final String? correctionTr;

  /// Otomatik düzeltme (boşsa düzeltilemez). Hepsi birlikte uygulanır.
  final List<SourceEdit> edits;

  bool get fixable => edits.isNotEmpty;
}
