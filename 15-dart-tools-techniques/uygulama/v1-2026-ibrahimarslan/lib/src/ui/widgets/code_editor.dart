import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../theme.dart';
import 'code_view.dart';
import 'syntax_highlighter.dart';

/// Satır numaralı, renklendirilmiş, düzenlenebilir kod editörü.
///
/// [revision] değiştiğinde (ör. başka hasta seçildiğinde) metin [text]
/// ile yeniden eşitlenir; kullanıcı yazarken [onChanged] çağrılır.
class CodeEditor extends StatefulWidget {
  const CodeEditor({
    super.key,
    required this.text,
    required this.revision,
    required this.onChanged,
    this.fontSize = 14,
  });

  final String text;
  final int revision;
  final ValueChanged<String> onChanged;
  final double fontSize;

  @override
  State<CodeEditor> createState() => _CodeEditorState();
}

class _CodeEditorState extends State<CodeEditor> {
  late final DartCodeController _controller = DartCodeController(
    text: widget.text,
  );
  final _vertical = ScrollController();
  final _horizontal = ScrollController();

  @override
  void didUpdateWidget(CodeEditor oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.revision != oldWidget.revision &&
        widget.text != _controller.text) {
      _controller.value = TextEditingValue(
        text: widget.text,
        selection: const TextSelection.collapsed(offset: 0),
      );
      if (_vertical.hasClients) _vertical.jumpTo(0);
      if (_horizontal.hasClients) _horizontal.jumpTo(0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _vertical.dispose();
    _horizontal.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final style = codeStyle(fontSize: widget.fontSize);
    final lineHeight = widget.fontSize * 1.5;
    final lines = _controller.text.split('\n');
    final longest = lines.fold<int>(0, (m, l) => math.max(m, l.length));
    final charWidth = CodeView.charWidth(widget.fontSize);
    final gutterWidth =
        '${lines.length}'.length.clamp(2, 4) * widget.fontSize * 0.62 + 18;

    return Scrollbar(
      controller: _vertical,
      child: SingleChildScrollView(
        controller: _vertical,
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: gutterWidth,
              decoration: const BoxDecoration(
                border: Border(right: BorderSide(color: ClinicColors.outline)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var i = 1; i <= lines.length; i++)
                    Container(
                      height: lineHeight,
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.only(right: 10),
                      child: Text(
                        '$i',
                        style: codeStyle(
                          fontSize: widget.fontSize - 1,
                          color: ClinicColors.textMuted,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final contentWidth = longest * charWidth + 12 + 32;
                  return SingleChildScrollView(
                    controller: _horizontal,
                    scrollDirection: Axis.horizontal,
                    child: SizedBox(
                      width: math.max(constraints.maxWidth, contentWidth),
                      child: TextField(
                        key: const ValueKey('code-editor'),
                        controller: _controller,
                        onChanged: (value) {
                          setState(() {});
                          widget.onChanged(value);
                        },
                        maxLines: null,
                        style: style,
                        strutStyle: StrutStyle(
                          fontFamily: ClinicFonts.code,
                          fontSize: widget.fontSize,
                          height: 1.5,
                          forceStrutHeight: true,
                        ),
                        keyboardType: TextInputType.multiline,
                        autocorrect: false,
                        enableSuggestions: false,
                        smartDashesType: SmartDashesType.disabled,
                        smartQuotesType: SmartQuotesType.disabled,
                        textCapitalization: TextCapitalization.none,
                        scrollPhysics: const NeverScrollableScrollPhysics(),
                        decoration:
                            const InputDecoration.collapsed(
                              hintText: '// Dart kodunuzu buraya yazın',
                            ).copyWith(
                              contentPadding: const EdgeInsets.only(left: 12),
                              isCollapsed: true,
                            ),
                        inputFormatters: [_TabToSpaces()],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Sekme karakterini iki boşluğa çevirir (Dart stili).
class _TabToSpaces extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    if (!newValue.text.contains('\t')) return newValue;
    final before = newValue.selection.baseOffset < 0
        ? newValue.text
        : newValue.text.substring(0, newValue.selection.baseOffset);
    final tabsBefore = '\t'.allMatches(before).length;
    final text = newValue.text.replaceAll('\t', '  ');
    final offset = newValue.selection.baseOffset < 0
        ? text.length
        : newValue.selection.baseOffset + tabsBefore;
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: offset),
    );
  }
}
