/// Kaynak metin düzenlemeleri: `dart fix`'in yaptığı gibi düzeltmeler,
/// AST'yi değil METNİ değiştiren (offset, uzunluk, yeni metin) üçlüleridir.
library;

/// Kaynak kodda tek bir metin değişikliği.
class SourceEdit {
  const SourceEdit(this.offset, this.length, this.replacement);

  /// Silme düzenlemesi.
  const SourceEdit.delete(this.offset, this.length) : replacement = '';

  final int offset;
  final int length;
  final String replacement;

  int get end => offset + length;

  /// İki düzenleme aynı metin aralığına dokunuyor mu?
  bool overlaps(SourceEdit other) {
    if (offset == other.offset) return true;
    return offset < other.end && other.offset < end;
  }

  @override
  String toString() => 'SourceEdit($offset, $length, "$replacement")';
}

/// Düzenlemeleri SONDAN BAŞA uygular; böylece öndeki offset'ler kaymaz.
/// Düzenlemelerin birbiriyle çakışmadığı varsayılır.
String applyEdits(String source, Iterable<SourceEdit> edits) {
  final sorted = edits.toList()..sort((a, b) => b.offset.compareTo(a.offset));
  var result = source;
  for (final edit in sorted) {
    result = result.replaceRange(edit.offset, edit.end, edit.replacement);
  }
  return result;
}
