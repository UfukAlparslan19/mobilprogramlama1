import 'package:material_ui/material_ui.dart';

import '../../engine/engine.dart';
import '../clinic_controller.dart';
import '../theme.dart';
import '../widgets/code_view.dart';
import '../widgets/common.dart';
import '../widgets/terminal_strip.dart';

/// Reçete: kuralları aç/kapat, önem düzeyini değiştir, canlı YAML.
class ReceteScreen extends StatelessWidget {
  const ReceteScreen({super.key, required this.controller});

  final ClinicController controller;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final rules = controller.engine.rules;
    final report = controller.report;
    final counts = <String, int>{};
    for (final f in report?.findings ?? const <Finding>[]) {
      counts[f.ruleId] = (counts[f.ruleId] ?? 0) + 1;
    }
    return LayoutBuilder(
      builder: (context, constraints) {
        final yamlHeight = (constraints.maxHeight * 0.32).clamp(150.0, 260.0);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: ListView.separated(
                key: const ValueKey('recete-list'),
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                itemCount: rules.length + 1,
                separatorBuilder: (_, _) => const SizedBox(height: 10),
                itemBuilder: (context, i) {
                  if (i == 0) {
                    return Text(
                      'Kuralı aç/kapat, önem düzeyini seç: '
                      'YAML anında güncellenir.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: ClinicColors.textSecondary,
                      ),
                    );
                  }
                  final rule = rules[i - 1];
                  return RuleCard(
                    key: ValueKey('rule-${rule.id}'),
                    rule: rule,
                    enabled:
                        rule.kind != RuleKind.lint ||
                        controller.isRuleEnabled(rule.id),
                    choice: controller.severityChoiceFor(rule.id),
                    findingCount: report == null ? null : counts[rule.id] ?? 0,
                    onToggle: rule.kind == RuleKind.lint
                        ? (v) => controller.toggleRule(rule.id, v)
                        : null,
                    onSeverity: (c) => controller.setSeverity(rule.id, c),
                  );
                },
              ),
            ),
            Container(
              height: yamlHeight,
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
              decoration: const BoxDecoration(
                color: ClinicColors.surface,
                border: Border(top: BorderSide(color: ClinicColors.outline)),
              ),
              child: CodePanel(
                title: 'analysis_options.yaml',
                icon: Icons.receipt_long,
                expand: true,
                trailing: const Pill(
                  label: 'canlı',
                  icon: Icons.bolt,
                  color: ClinicColors.success,
                ),
                child: SingleChildScrollView(
                  child: CodeView(
                    key: const ValueKey('yaml-preview'),
                    code: controller.analysisOptionsYaml,
                    language: CodeLanguage.yaml,
                    padding: const EdgeInsets.symmetric(vertical: 8),
                  ),
                ),
              ),
            ),
            TerminalStrip(lines: [TerminalLine(controller.analyzeCommand)]),
          ],
        );
      },
    );
  }
}

/// Reçetedeki tek kural kartı.
class RuleCard extends StatelessWidget {
  const RuleCard({
    super.key,
    required this.rule,
    required this.enabled,
    required this.choice,
    required this.findingCount,
    required this.onToggle,
    required this.onSeverity,
  });

  final RuleInfo rule;
  final bool enabled;
  final SeverityChoice choice;
  final int? findingCount;

  /// Yalnızca lint kurallarında (analyzer tanıları her zaman açıktır).
  final ValueChanged<bool>? onToggle;
  final ValueChanged<SeverityChoice> onSeverity;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 10, 8, 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Opacity(
                    opacity: enabled ? 1 : 0.5,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          rule.id,
                          style: codeStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: enabled
                                ? ClinicColors.textPrimary
                                : ClinicColors.textSecondary,
                          ).copyWith(height: 1.35),
                        ),
                        Text(
                          rule.titleTr,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: ClinicColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                if (onToggle != null)
                  Switch(
                    key: ValueKey('rule-switch-${rule.id}'),
                    value: enabled,
                    onChanged: onToggle,
                  )
                else
                  const Padding(
                    padding: EdgeInsets.only(right: 6),
                    child: Tooltip(
                      message: 'Analyzer tanıları her zaman çalışır',
                      child: Icon(
                        Icons.lock_outline,
                        color: ClinicColors.textMuted,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                // Tek satır sade künye: tür · fix · bulgu sayısı.
                Expanded(
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: kindLabel(rule.kind),
                          style: TextStyle(color: kindColor(rule.kind)),
                        ),
                        if (rule.hasFix)
                          const TextSpan(
                            text: ' · fix',
                            style: TextStyle(color: ClinicColors.success),
                          ),
                        if (findingCount != null && enabled)
                          TextSpan(
                            text: ' · $findingCount bulgu',
                            style: TextStyle(
                              color: findingCount! > 0
                                  ? ClinicColors.warning
                                  : ClinicColors.textMuted,
                            ),
                          ),
                      ],
                    ),
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                _SeverityPicker(
                  key: ValueKey('severity-${rule.id}'),
                  rule: rule,
                  choice: choice,
                  onChanged: enabled ? onSeverity : null,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SeverityPicker extends StatelessWidget {
  const _SeverityPicker({
    super.key,
    required this.rule,
    required this.choice,
    required this.onChanged,
  });

  final RuleInfo rule;
  final SeverityChoice choice;
  final ValueChanged<SeverityChoice>? onChanged;

  Color _color(SeverityChoice c) => switch (c) {
    SeverityChoice.defaultLevel => severityColor(rule.defaultSeverity),
    SeverityChoice.ignore => ClinicColors.textMuted,
    SeverityChoice.info => ClinicColors.info,
    SeverityChoice.warning => ClinicColors.warning,
    SeverityChoice.error => ClinicColors.error,
  };

  String _label(SeverityChoice c) =>
      c == SeverityChoice.defaultLevel ? 'varsayılan' : c.label;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      // Açılan menü düğme genişliğini alır; "varsayılan" sığsın.
      constraints: const BoxConstraints(minWidth: 140),
      padding: const EdgeInsets.only(left: 10, right: 4),
      decoration: BoxDecoration(
        color: ClinicColors.surfaceHigh,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: _color(choice).withValues(alpha: 0.6)),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<SeverityChoice>(
          value: choice,
          onChanged: onChanged == null ? null : (c) => onChanged!(c!),
          dropdownColor: ClinicColors.surfaceHigh,
          borderRadius: BorderRadius.circular(12),
          iconEnabledColor: ClinicColors.textSecondary,
          isDense: true,
          // Kapalıyken kısa etiket (ör. `info`); tam etiketler menüde.
          selectedItemBuilder: (context) => [
            for (final c in SeverityChoice.values)
              Center(
                child: Text(
                  c == SeverityChoice.defaultLevel
                      ? rule.defaultSeverity.yamlName
                      : c.label,
                  style: codeStyle(fontSize: 14, color: _color(c)),
                ),
              ),
          ],
          items: [
            for (final c in SeverityChoice.values)
              DropdownMenuItem(
                value: c,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: _color(c),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      _label(c),
                      style: codeStyle(fontSize: 13, color: _color(c)),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
