import 'package:material_ui/material_ui.dart';

import '../theme.dart';

/// Bir terminal satırı: `$ komut  # yorum`.
class TerminalLine {
  const TerminalLine(this.command, {this.comment});

  final String command;
  final String? comment;
}

/// Ekranın yaptığı işin eşdeğer terminal komutunu gösteren siyah şerit.
///
/// Telefonda yer kaplamasın diye her komut tek satırdır; uzun komutlar
/// alt satıra kaymak yerine yatay kaydırılır.
class TerminalStrip extends StatelessWidget {
  const TerminalStrip({super.key, required this.lines});

  final List<TerminalLine> lines;

  @override
  Widget build(BuildContext context) {
    return Container(
      key: const ValueKey('terminal-strip'),
      width: double.infinity,
      decoration: const BoxDecoration(
        color: ClinicColors.terminal,
        border: Border(top: BorderSide(color: ClinicColors.outline)),
      ),
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [for (final line in lines) _line(line)],
      ),
    );
  }

  Widget _line(TerminalLine line) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: r'$ ',
              style: codeStyle(
                fontSize: 13,
                color: ClinicColors.prompt,
                fontWeight: FontWeight.w700,
              ),
            ),
            TextSpan(
              text: line.command,
              style: codeStyle(fontSize: 13, color: const Color(0xFFF1F5F9)),
            ),
            if (line.comment != null)
              TextSpan(
                text: '   # ${line.comment}',
                style: codeStyle(fontSize: 13, color: ClinicColors.textMuted),
              ),
          ],
        ),
        softWrap: false,
      ),
    );
  }
}
