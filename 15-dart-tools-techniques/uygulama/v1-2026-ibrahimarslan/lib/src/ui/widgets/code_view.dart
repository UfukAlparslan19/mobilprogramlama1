import 'package:material_ui/material_ui.dart';

import '../theme.dart';
import 'syntax_highlighter.dart';

enum CodeLanguage { dart, yaml }

/// Satırdaki işaretli aralık (1 tabanlı sütun).
class CodeMark {
  const CodeMark({
    required this.line,
    required this.column,
    required this.length,
    required this.color,
  });

  final int line;
  final int column;
  final int length;
  final Color color;
}

/// Salt okunur, satır numaralı, renklendirilmiş kod kutusu.
///
/// Uzun satırlar yatay kaydırılır (satır numarası sütunu sabit kalır).
class CodeView extends StatelessWidget {
  const CodeView({
    super.key,
    required this.code,
    this.language = CodeLanguage.dart,
    this.lineBackgrounds = const {},
    this.mark,
    this.firstLineNumber = 1,
    this.fontSize = 14,
    this.padding = const EdgeInsets.symmetric(vertical: 12),
    this.showLineNumbers = true,
    this.rulerColumn,
  });

  final String code;
  final CodeLanguage language;

  /// 1 tabanlı satır numarası → arka plan rengi (ör. değişen satırlar).
  final Map<int, Color> lineBackgrounds;
  final CodeMark? mark;
  final int firstLineNumber;
  final double fontSize;
  final EdgeInsets padding;
  final bool showLineNumbers;

  /// Bu sütunda dikey bir kılavuz çizgisi çizer (ör. `page_width`).
  final int? rulerColumn;

  static const _lineLeftPadding = 12.0;

  /// JetBrainsMono'da bir karakterin genişliği.
  static double charWidth(double fontSize) {
    final painter = TextPainter(
      text: TextSpan(
        text: 'M' * 10,
        style: codeStyle(fontSize: fontSize),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    final width = painter.width / 10;
    painter.dispose();
    return width;
  }

  @override
  Widget build(BuildContext context) {
    final lines = code.endsWith('\n')
        ? code.substring(0, code.length - 1).split('\n')
        : code.split('\n');
    final lineHeight = fontSize * 1.5;
    final base = codeStyle(fontSize: fontSize);
    final lastNumber = firstLineNumber + lines.length - 1;
    final gutterChars = '$lastNumber'.length.clamp(2, 4);

    Color? backgroundFor(int number) => lineBackgrounds[number];

    final gutter = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < lines.length; i++)
          Container(
            height: lineHeight,
            color: backgroundFor(firstLineNumber + i)?.withValues(alpha: 0.35),
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.only(right: 10, left: 8),
            child: Text(
              '${firstLineNumber + i}',
              style: codeStyle(
                fontSize: fontSize - 1,
                color: mark?.line == firstLineNumber + i
                    ? mark!.color
                    : ClinicColors.textMuted,
              ),
            ),
          ),
      ],
    );

    final body = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < lines.length; i++)
          _buildLine(lines[i], firstLineNumber + i, lineHeight, base),
      ],
    );

    return Padding(
      padding: padding,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (showLineNumbers)
            Container(
              width: gutterChars * fontSize * 0.62 + 18,
              decoration: const BoxDecoration(
                border: Border(right: BorderSide(color: ClinicColors.outline)),
              ),
              child: gutter,
            ),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final ruler = rulerColumn;
                final rulerX = ruler == null
                    ? null
                    : _lineLeftPadding + ruler * charWidth(fontSize);
                var minWidth = constraints.maxWidth;
                if (rulerX != null && rulerX + 24 > minWidth) {
                  minWidth = rulerX + 24;
                }
                return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minWidth: minWidth),
                    child: IntrinsicWidth(
                      child: rulerX == null
                          ? body
                          : Stack(
                              children: [
                                body,
                                Positioned(
                                  left: rulerX,
                                  top: 0,
                                  bottom: 0,
                                  child: Container(
                                    key: const ValueKey('page-width-ruler'),
                                    width: 1.5,
                                    color: ClinicColors.warning.withValues(
                                      alpha: 0.55,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLine(String line, int number, double height, TextStyle base) {
    final tokens = switch (language) {
      CodeLanguage.dart => tokenizeDartLine(line),
      CodeLanguage.yaml => tokenizeYamlLine(line),
    };
    final m = mark;
    int? markStart;
    int? markEnd;
    if (m != null && m.line == number) {
      markStart = (m.column - 1).clamp(0, line.length);
      markEnd = (markStart + (m.length < 1 ? 1 : m.length)).clamp(
        markStart,
        line.length,
      );
      if (markEnd == markStart && line.isNotEmpty) {
        // Satır sonundaki (ör. eksik `;`) hatalar için son karakteri işaretle.
        markStart = line.length - 1;
        markEnd = line.length;
      }
    }
    final background = lineBackgrounds[number];
    return Container(
      height: height,
      color: background?.withValues(alpha: 0.16),
      padding: const EdgeInsets.only(left: _lineLeftPadding, right: 16),
      alignment: Alignment.centerLeft,
      child: Text.rich(
        TextSpan(
          children: buildLineSpans(
            line,
            tokens,
            base,
            markStart: markStart,
            markEnd: markEnd,
            markColor: m?.color,
          ),
        ),
        softWrap: false,
        maxLines: 1,
      ),
    );
  }
}

/// Kod kutusu çerçevesi: başlık çubuğu (dosya adı) + içerik.
class CodePanel extends StatelessWidget {
  const CodePanel({
    super.key,
    required this.title,
    required this.child,
    this.trailing,
    this.icon = Icons.description,
    this.expand = false,
  });

  final String title;
  final Widget child;
  final Widget? trailing;
  final IconData icon;

  /// İçerik kalan yüksekliği doldursun mu? (Esnek bir üst öğe gerekir.)
  final bool expand;

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: ClinicColors.codeBackground,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: ClinicColors.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            color: ClinicColors.surfaceHigh,
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
            child: Row(
              children: [
                Icon(icon, size: 18, color: ClinicColors.dartCyan),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    title,
                    overflow: TextOverflow.ellipsis,
                    style: codeStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: ClinicColors.textPrimary,
                    ),
                  ),
                ),
                ?trailing,
              ],
            ),
          ),
          if (expand) Expanded(child: child) else child,
        ],
      ),
    );
  }
}
