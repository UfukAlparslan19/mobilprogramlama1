import 'package:material_ui/material_ui.dart';

import '../theme.dart';

/// Basit, satır tabanlı sözdizimi renklendirmesi (Dart ve YAML).
///
/// Bu bir ayrıştırıcı değildir; yalnızca görsel amaçlıdır.
abstract final class SyntaxColors {
  static const plain = ClinicColors.textPrimary;
  static const keyword = Color(0xFFC792EA);
  static const type = Color(0xFF5EEAD4);
  static const string = Color(0xFFA5E075);
  static const comment = Color(0xFF6B7A99);
  static const number = Color(0xFFF9A66C);
  static const annotation = Color(0xFFFCD34D);
  static const yamlKey = ClinicColors.dartCyan;
  static const yamlValue = Color(0xFFFCD34D);
  static const punctuation = Color(0xFF8A9BBD);
}

/// Bir satırdaki renkli parça: `[start, end)`.
class SyntaxToken {
  const SyntaxToken(this.start, this.end, this.color);

  final int start;
  final int end;
  final Color color;
}

const _dartKeywords = {
  'abstract', 'as', 'assert', 'async', 'await', 'base', 'break', 'case', //
  'catch', 'class', 'const', 'continue', 'covariant', 'default', 'deferred',
  'do', 'dynamic', 'else', 'enum', 'export', 'extends', 'extension',
  'external', 'factory', 'false', 'final', 'finally', 'for', 'Function',
  'get', 'hide', 'if', 'implements', 'import', 'in', 'interface', 'is',
  'late', 'library', 'mixin', 'new', 'null', 'on', 'operator', 'part',
  'required', 'rethrow', 'return', 'sealed', 'set', 'show', 'static',
  'super', 'switch', 'sync', 'this', 'throw', 'true', 'try', 'typedef',
  'var', 'void', 'when', 'while', 'with', 'yield',
};

final _dartPattern = RegExp(
  r'''(//.*$)|(/\*.*?(?:\*/|$))|(r?'(?:\\.|[^'\\])*'?)|(r?"(?:\\.|[^"\\])*"?)|(@[A-Za-z_]\w*)|(\b\d+(?:\.\d+)?\b)|([A-Za-z_$][\w$]*)''',
);

/// Bir Dart satırını renkli parçalara ayırır.
List<SyntaxToken> tokenizeDartLine(String line) {
  final tokens = <SyntaxToken>[];
  for (final m in _dartPattern.allMatches(line)) {
    final Color color;
    if (m.group(1) != null || m.group(2) != null) {
      color = SyntaxColors.comment;
    } else if (m.group(3) != null || m.group(4) != null) {
      color = SyntaxColors.string;
    } else if (m.group(5) != null) {
      color = SyntaxColors.annotation;
    } else if (m.group(6) != null) {
      color = SyntaxColors.number;
    } else {
      final word = m.group(7)!;
      if (_dartKeywords.contains(word)) {
        color = SyntaxColors.keyword;
      } else if (word.startsWith(RegExp('[A-Z]'))) {
        color = SyntaxColors.type;
      } else {
        continue;
      }
    }
    tokens.add(SyntaxToken(m.start, m.end, color));
  }
  return tokens;
}

final _yamlKey = RegExp(r'^(\s*)([A-Za-z_][\w-]*)(:)');
final _yamlListItem = RegExp(r'^(\s*)(-)(\s+)(.*)$');

/// Bir YAML satırını renkli parçalara ayırır (anahtar / değer / liste).
List<SyntaxToken> tokenizeYamlLine(String line) {
  final hash = line.indexOf('#');
  if (hash >= 0 && line.substring(0, hash).trim().isEmpty) {
    return [SyntaxToken(hash, line.length, SyntaxColors.comment)];
  }
  final key = _yamlKey.firstMatch(line);
  if (key != null) {
    final keyStart = key.group(1)!.length;
    final keyEnd = keyStart + key.group(2)!.length;
    final tokens = [
      SyntaxToken(keyStart, keyEnd, SyntaxColors.yamlKey),
      SyntaxToken(keyEnd, keyEnd + 1, SyntaxColors.punctuation),
    ];
    final rest = line.substring(keyEnd + 1);
    final valueStart = keyEnd + 1 + (rest.length - rest.trimLeft().length);
    if (valueStart < line.length) {
      final value = line.substring(valueStart);
      final color = int.tryParse(value.trim()) != null
          ? SyntaxColors.number
          : SyntaxColors.yamlValue;
      tokens.add(SyntaxToken(valueStart, line.length, color));
    }
    return tokens;
  }
  final item = _yamlListItem.firstMatch(line);
  if (item != null) {
    final dash = item.group(1)!.length;
    final valueStart = dash + 1 + item.group(3)!.length;
    return [
      SyntaxToken(dash, dash + 1, SyntaxColors.punctuation),
      SyntaxToken(valueStart, line.length, SyntaxColors.string),
    ];
  }
  return const [];
}

/// Satırı, isteğe bağlı bir işaretli aralıkla (`markStart..markEnd`)
/// birlikte [TextSpan] listesine çevirir.
List<TextSpan> buildLineSpans(
  String line,
  List<SyntaxToken> tokens,
  TextStyle base, {
  int? markStart,
  int? markEnd,
  Color? markColor,
}) {
  // Her karakterin rengini belirle, sonra aynı stildeki komşuları birleştir.
  final colors = List<Color>.filled(
    line.length,
    base.color ?? SyntaxColors.plain,
  );
  for (final t in tokens) {
    for (var i = t.start; i < t.end && i < line.length; i++) {
      colors[i] = t.color;
    }
  }
  bool marked(int i) =>
      markStart != null && markEnd != null && i >= markStart && i < markEnd;

  final spans = <TextSpan>[];
  var start = 0;
  for (var i = 1; i <= line.length; i++) {
    final boundary =
        i == line.length ||
        colors[i] != colors[start] ||
        marked(i) != marked(start);
    if (!boundary) continue;
    final isMarked = marked(start);
    spans.add(
      TextSpan(
        text: line.substring(start, i),
        style: base.copyWith(
          color: colors[start],
          backgroundColor: isMarked ? markColor?.withValues(alpha: 0.28) : null,
          decoration: isMarked ? TextDecoration.underline : null,
          decorationStyle: isMarked ? TextDecorationStyle.wavy : null,
          decorationColor: isMarked ? markColor : null,
          decorationThickness: isMarked ? 1.6 : null,
        ),
      ),
    );
    start = i;
  }
  return spans;
}

/// Editörde canlı renklendirme yapan metin denetleyicisi.
class DartCodeController extends TextEditingController {
  DartCodeController({super.text});

  @override
  TextSpan buildTextSpan({
    required BuildContext context,
    TextStyle? style,
    required bool withComposing,
  }) {
    final composing = value.composing;
    if (withComposing && composing.isValid && !composing.isCollapsed) {
      return super.buildTextSpan(
        context: context,
        style: style,
        withComposing: withComposing,
      );
    }
    final base = style ?? codeStyle();
    final lines = text.split('\n');
    final children = <TextSpan>[];
    for (var i = 0; i < lines.length; i++) {
      children.addAll(
        buildLineSpans(lines[i], tokenizeDartLine(lines[i]), base),
      );
      if (i < lines.length - 1) children.add(const TextSpan(text: '\n'));
    }
    return TextSpan(style: base, children: children);
  }
}
