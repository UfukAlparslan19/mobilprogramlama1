/// `// ignore:` ve `// ignore_for_file:` yorumlarının ayrıştırılması.
///
/// Yorumlar belirteç (token) akışından okunur; böylece bir dize sabitinin
/// içindeki "// ignore:" metni yanlışlıkla yorum sanılmaz.
library;

import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/token.dart';
import 'package:analyzer/source/line_info.dart';

import 'models.dart';

/// Dosyadaki susturma yorumlarının özeti.
class IgnoreComments {
  IgnoreComments._(this._byLine, this._forFile);

  /// Boş (hiçbir şey susturmayan) örnek.
  IgnoreComments.none() : _byLine = const {}, _forFile = const {};

  static final _ignorePattern = RegExp(r'^//\s*ignore:(.*)$');
  static final _ignoreForFilePattern = RegExp(r'^//\s*ignore_for_file:(.*)$');

  /// `type=lint` belirteci: tüm lint kurallarını susturur.
  static const typeLint = 'type=lint';

  /// Satır (1 tabanlı) → o satırda susturulan kurallar.
  final Map<int, Set<String>> _byLine;

  /// Tüm dosyada susturulan kurallar (ve/veya `type=lint`).
  final Set<String> _forFile;

  factory IgnoreComments.parse(
    CompilationUnit unit,
    String source,
    LineInfo lineInfo,
  ) {
    final byLine = <int, Set<String>>{};
    final forFile = <String>{};
    Token? token = unit.beginToken;
    while (token != null) {
      Token? comment = token.precedingComments;
      while (comment != null) {
        final text = comment.lexeme;
        final fileMatch = _ignoreForFilePattern.firstMatch(text);
        final lineMatch = fileMatch == null
            ? _ignorePattern.firstMatch(text)
            : null;
        if (fileMatch != null) {
          forFile.addAll(_names(fileMatch.group(1)!));
        } else if (lineMatch != null) {
          final line = lineInfo.getLocation(comment.offset).lineNumber;
          // Yorumdan önce aynı satırda kod varsa o satıra, yoksa bir
          // sonraki satıra uygulanır.
          final lineStart = lineInfo.getOffsetOfLine(line - 1);
          final hasCodeBefore = source
              .substring(lineStart, comment.offset)
              .trim()
              .isNotEmpty;
          final target = hasCodeBefore ? line : line + 1;
          byLine
              .putIfAbsent(target, () => <String>{})
              .addAll(_names(lineMatch.group(1)!));
        }
        comment = comment.next;
      }
      if (token.isEof) break;
      token = token.next;
    }
    return IgnoreComments._(byLine, forFile);
  }

  static Iterable<String> _names(String list) => list
      .split(',')
      .map((s) => s.trim().replaceAll(' ', ''))
      .where((s) => s.isNotEmpty);

  /// [ruleId] kuralının [line] satırındaki bulgusu susturulmuş mu?
  bool isIgnored(String ruleId, RuleKind kind, int line) {
    // Sözdizimi hataları gerçek analyzer'da da susturulamaz.
    if (kind == RuleKind.syntax) return false;
    if (_forFile.contains(ruleId)) return true;
    if (kind == RuleKind.lint && _forFile.contains(typeLint)) return true;
    final names = _byLine[line];
    if (names == null) return false;
    return names.contains(ruleId) ||
        (kind == RuleKind.lint && names.contains(typeLint));
  }
}
