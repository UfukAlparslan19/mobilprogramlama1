import 'package:material_ui/material_ui.dart';

import '../../engine/engine.dart';
import '../clinic_controller.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../widgets/health_gauge.dart';
import '../widgets/terminal_strip.dart';
import 'finding_detail_sheet.dart';

/// Teşhis: sağlık puanı, önem sayaçları, çıkış kodu bandı, bulgular.
class TeshisScreen extends StatelessWidget {
  const TeshisScreen({super.key, required this.controller});

  final ClinicController controller;

  @override
  Widget build(BuildContext context) {
    final report = controller.report;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: report == null
              ? EmptyState(
                  icon: Icons.monitor_heart,
                  title: 'Henüz muayene yok',
                  message:
                      'Muayene sekmesinde bir hasta seçip "Muayene Et" '
                      'düğmesine basın.',
                  action: FilledButton.icon(
                    onPressed: controller.examine,
                    icon: const Icon(Icons.medical_services),
                    label: const Text('Şimdi Muayene Et'),
                  ),
                )
              : _ReportView(controller: controller, report: report),
        ),
        TerminalStrip(lines: [TerminalLine(controller.analyzeCommand)]),
      ],
    );
  }
}

class _ReportView extends StatelessWidget {
  const _ReportView({required this.controller, required this.report});

  final ClinicController controller;
  final AnalysisReport report;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final findings = report.findings;
    return ListView(
      key: const ValueKey('teshis-list'),
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: [
        if (controller.reportIsStale) ...[
          _StaleBanner(onReanalyze: controller.analyze),
          const SizedBox(height: 12),
        ],
        _SummaryCard(report: report),
        const SizedBox(height: 12),
        ExitCodeBand(report: report),
        const SizedBox(height: 12),
        Card(
          child: Column(
            children: [
              _FlagSwitch(
                key: const ValueKey('fatal-infos-switch'),
                flag: '--fatal-infos',
                description: 'info da başarısız sayılır',
                value: controller.config.fatalInfos,
                onChanged: controller.toggleFatalInfos,
              ),
              const Divider(indent: 16, endIndent: 16),
              _FlagSwitch(
                key: const ValueKey('fatal-warnings-switch'),
                flag: '--fatal-warnings',
                description: 'warning başarısız sayılır (varsayılan)',
                value: controller.config.fatalWarnings,
                onChanged: controller.toggleFatalWarnings,
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: Text('Bulgular', style: theme.textTheme.titleLarge),
            ),
            Pill(
              key: const ValueKey('finding-count'),
              label: '${findings.length} bulgu',
              color: findings.isEmpty
                  ? ClinicColors.success
                  : ClinicColors.dartCyan,
            ),
          ],
        ),
        const SizedBox(height: 10),
        if (findings.isEmpty)
          const _CleanCard()
        else
          for (var i = 0; i < findings.length; i++) ...[
            FindingTile(
              key: ValueKey('finding-$i'),
              finding: findings[i],
              onTap: () => showFindingDetail(context, controller, findings[i]),
            ),
            const SizedBox(height: 10),
          ],
      ],
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.report});

  final AnalysisReport report;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                HealthGauge(score: report.healthScore, size: 124),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    children: [
                      _CounterTile(
                        severity: Severity.error,
                        count: report.errorCount,
                      ),
                      const SizedBox(height: 8),
                      _CounterTile(
                        severity: Severity.warning,
                        count: report.warningCount,
                      ),
                      const SizedBox(height: 8),
                      _CounterTile(
                        severity: Severity.info,
                        count: report.infoCount,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (report.fixableCount > 0 || report.ignoredByComment > 0) ...[
              const SizedBox(height: 14),
              if (report.fixableCount > 0)
                _SummaryNote(
                  icon: Icons.auto_fix_high,
                  color: ClinicColors.success,
                  text: '${report.fixableCount} bulgu otomatik düzeltilebilir',
                ),
              if (report.ignoredByComment > 0)
                _SummaryNote(
                  key: const ValueKey('ignored-count'),
                  icon: Icons.volume_off,
                  color: ClinicColors.textSecondary,
                  text:
                      '${report.ignoredByComment} bulgu // ignore ile susturuldu',
                ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Özet kartının altındaki tek satırlık sade not.
class _SummaryNote extends StatelessWidget {
  const _SummaryNote({
    super.key,
    required this.icon,
    required this.color,
    required this.text,
  });

  final IconData icon;
  final Color color;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Icon(icon, size: 20, color: color),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CounterTile extends StatelessWidget {
  const _CounterTile({required this.severity, required this.count});

  final Severity severity;
  final int count;

  @override
  Widget build(BuildContext context) {
    final color = severityColor(severity);
    final active = count > 0;
    return Container(
      key: ValueKey('counter-${severity.name}'),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: active ? 0.14 : 0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: active ? 0.5 : 0.2)),
      ),
      child: Row(
        children: [
          Icon(severityIcon(severity), size: 20, color: color),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              severity.yamlName,
              overflow: TextOverflow.ellipsis,
              style: codeStyle(
                fontSize: 14,
                color: ClinicColors.textSecondary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Text(
            '$count',
            style: TextStyle(
              fontSize: 22,
              height: 1.2,
              fontWeight: FontWeight.w700,
              color: active ? color : ClinicColors.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}

/// `dart analyze` sonuç bandı: BAŞARILI / BAŞARISIZ + çıkış kodu + neden.
class ExitCodeBand extends StatelessWidget {
  const ExitCodeBand({super.key, required this.report});

  final AnalysisReport report;

  String _reason() {
    final r = report;
    if (r.failed) {
      final reasons = <String>[
        if (r.errorCount > 0) 'error bulguları her zaman başarısız sayılır',
        if (r.fatalWarnings && r.warningCount > 0)
          'warning bulguları var (--fatal-warnings açık)',
        if (r.fatalInfos && r.infoCount > 0)
          'info bulguları var (--fatal-infos açık)',
      ];
      return reasons.join(' · ');
    }
    if (r.findings.isEmpty) return 'Hiç sorun bulunmadı.';
    final parts = <String>[
      if (r.infoCount > 0) 'info bulguları başarısızlık sayılmaz',
      if (r.warningCount > 0) 'warning bulguları da (--no-fatal-warnings)',
    ];
    return '${parts.join(', ')}.';
  }

  @override
  Widget build(BuildContext context) {
    final failed = report.failed;
    final color = failed ? ClinicColors.error : ClinicColors.success;
    return Container(
      key: const ValueKey('exit-band'),
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color, width: 1.5),
      ),
      child: Row(
        children: [
          Icon(
            failed ? Icons.cancel : Icons.check_circle,
            color: color,
            size: 30,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  failed
                      ? 'BAŞARISIZ · çıkış kodu ${report.exitCode}'
                      : 'BAŞARILI · çıkış kodu ${report.exitCode}',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: color,
                    letterSpacing: 0.2,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  _reason(),
                  style: const TextStyle(
                    fontSize: 14,
                    height: 1.35,
                    color: ClinicColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FlagSwitch extends StatelessWidget {
  const _FlagSwitch({
    super.key,
    required this.flag,
    required this.description,
    required this.value,
    required this.onChanged,
  });

  final String flag;
  final String description;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      value: value,
      onChanged: onChanged,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
      dense: true,
      visualDensity: VisualDensity.compact,
      title: Text(
        flag,
        style: codeStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: value ? ClinicColors.dartCyan : ClinicColors.textPrimary,
        ),
      ),
      subtitle: Text(
        description,
        style: const TextStyle(fontSize: 14, color: ClinicColors.textSecondary),
      ),
    );
  }
}

/// Bulgu listesindeki tek satır.
class FindingTile extends StatelessWidget {
  const FindingTile({super.key, required this.finding, required this.onTap});

  final Finding finding;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = severityColor(finding.severity);
    return Material(
      color: ClinicColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: const BorderSide(color: ClinicColors.outline),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(width: 5, color: color),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(12, 12, 8, 12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(severityIcon(finding.severity), color: color),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              finding.messageTr,
                              style: const TextStyle(
                                fontSize: 16,
                                height: 1.4,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 6),
                            // Künye: kural adı, altında satır (+ düzeltme).
                            Text(
                              finding.ruleId,
                              style: codeStyle(
                                fontSize: 13,
                                color: kindColor(finding.kind),
                              ),
                            ),
                            const SizedBox(height: 2),
                            Row(
                              children: [
                                Text(
                                  'satır ${finding.line}',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: ClinicColors.textSecondary,
                                  ),
                                ),
                                if (finding.fixable) ...[
                                  const Text(
                                    '  ·  ',
                                    style: TextStyle(
                                      color: ClinicColors.textMuted,
                                    ),
                                  ),
                                  const Icon(
                                    Icons.auto_fix_high,
                                    size: 16,
                                    color: ClinicColors.success,
                                  ),
                                  const SizedBox(width: 4),
                                  const Flexible(
                                    child: Text(
                                      'düzeltilebilir',
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        color: ClinicColors.success,
                                      ),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ],
                        ),
                      ),
                      const Icon(
                        Icons.chevron_right,
                        color: ClinicColors.textMuted,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StaleBanner extends StatelessWidget {
  const _StaleBanner({required this.onReanalyze});

  final VoidCallback onReanalyze;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 6, 6, 6),
      decoration: BoxDecoration(
        color: ClinicColors.warning.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: ClinicColors.warning.withValues(alpha: 0.5)),
      ),
      child: Row(
        children: [
          const Icon(Icons.edit_note, color: ClinicColors.warning),
          const SizedBox(width: 8),
          const Expanded(
            child: Text(
              'Kod değişti; rapor eski.',
              style: TextStyle(fontSize: 14, color: ClinicColors.textPrimary),
            ),
          ),
          TextButton(
            onPressed: onReanalyze,
            child: const Text('Yeniden muayene'),
          ),
        ],
      ),
    );
  }
}

class _CleanCard extends StatelessWidget {
  const _CleanCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: ClinicColors.success.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: ClinicColors.success.withValues(alpha: 0.5)),
      ),
      child: const Row(
        children: [
          Icon(Icons.check_circle, color: ClinicColors.success, size: 32),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              'Hasta sağlıklı! Hiç bulgu yok.',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
