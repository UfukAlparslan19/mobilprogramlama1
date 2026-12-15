import 'package:material_ui/material_ui.dart';

import '../../engine/engine.dart';
import '../clinic_controller.dart';
import '../theme.dart';
import '../widgets/code_view.dart';
import '../widgets/common.dart';

/// Bulgu detayını alt sayfada (bottom sheet) gösterir.
Future<void> showFindingDetail(
  BuildContext context,
  ClinicController controller,
  Finding finding,
) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (context) => FindingDetailSheet(
      finding: finding,
      rule: controller.engine.ruleById(finding.ruleId),
      source: controller.source,
      fileName: controller.fileName,
    ),
  );
}

class FindingDetailSheet extends StatelessWidget {
  const FindingDetailSheet({
    super.key,
    required this.finding,
    required this.rule,
    required this.source,
    required this.fileName,
  });

  final Finding finding;
  final RuleInfo? rule;
  final String source;
  final String fileName;

  static const _context = 2;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = severityColor(finding.severity);
    final lines = source.split('\n');
    final first = (finding.line - _context).clamp(1, lines.length);
    final last = (finding.line + _context).clamp(1, lines.length);
    final snippet = lines.sublist(first - 1, last).join('\n');
    final docsUrl = rule?.docsUrl ?? 'https://dart.dev/tools/diagnostics';
    final description =
        rule?.descriptionTr ??
        'Ayrıştırıcı (parser) kodu Dart dilbilgisine göre okuyamadı. '
            'Sözdizimi hataları her zaman error düzeyindedir ve kapatılamaz.';

    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.86,
      ),
      child: SingleChildScrollView(
        key: const ValueKey('finding-detail'),
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                Pill(
                  label: finding.severity.yamlName.toUpperCase(),
                  icon: severityIcon(finding.severity),
                  color: color,
                  filled: true,
                ),
                Pill(
                  label: kindLabel(finding.kind),
                  color: kindColor(finding.kind),
                ),
                Pill(
                  label: '$fileName:${finding.line}:${finding.column}',
                  color: ClinicColors.textSecondary,
                  mono: true,
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(finding.messageTr, style: theme.textTheme.titleLarge),
            if (finding.correctionTr != null) ...[
              const SizedBox(height: 12),
              _InfoBox(
                icon: Icons.lightbulb_outline,
                color: ClinicColors.warning,
                child: Text(
                  finding.correctionTr!,
                  style: theme.textTheme.bodyLarge,
                ),
              ),
            ],
            const SizedBox(height: 16),
            CodePanel(
              title: '$fileName · satır ${finding.line}',
              icon: Icons.code,
              child: CodeView(
                code: snippet,
                firstLineNumber: first,
                lineBackgrounds: {finding.line: color},
                mark: CodeMark(
                  line: finding.line,
                  column: finding.column,
                  length: finding.length,
                  color: color,
                ),
                padding: const EdgeInsets.symmetric(vertical: 8),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              finding.ruleId,
              style: codeStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: kindColor(finding.kind),
              ),
            ),
            if (rule != null) ...[
              const SizedBox(height: 2),
              Text(rule!.titleTr, style: theme.textTheme.titleMedium),
            ],
            const SizedBox(height: 6),
            Text(
              description,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: ClinicColors.textSecondary,
              ),
            ),
            const SizedBox(height: 14),
            _MetaRow(
              label: 'Kural türü',
              value: switch (finding.kind) {
                RuleKind.lint => 'lint (linter kuralı)',
                RuleKind.analyzer => 'analyzer (yerleşik tanı)',
                RuleKind.syntax => 'sözdizimi (ayrıştırıcı hatası)',
              },
            ),
            _MetaRow(
              label: 'Otomatik düzeltme',
              value: finding.fixable ? 'var · dart fix --apply' : 'yok',
            ),
            const SizedBox(height: 10),
            _InfoBox(
              icon: Icons.link,
              color: ClinicColors.dartCyan,
              child: SelectableText(
                docsUrl,
                style: codeStyle(fontSize: 13, color: ClinicColors.dartCyan),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MetaRow extends StatelessWidget {
  const _MetaRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 140,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                color: ClinicColors.textMuted,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(child: Text(value, style: const TextStyle(fontSize: 14))),
        ],
      ),
    );
  }
}

class _InfoBox extends StatelessWidget {
  const _InfoBox({
    required this.icon,
    required this.color,
    required this.child,
  });

  final IconData icon;
  final Color color;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 10),
          Expanded(child: child),
        ],
      ),
    );
  }
}
