import 'package:material_ui/material_ui.dart';

import '../../engine/engine.dart';
import '../clinic_controller.dart';
import '../line_diff.dart';
import '../theme.dart';
import '../widgets/code_view.dart';
import '../widgets/common.dart';
import '../widgets/terminal_strip.dart';

/// Tedavi: `dart fix --apply` ve `dart format`.
class TedaviScreen extends StatelessWidget {
  const TedaviScreen({
    super.key,
    required this.controller,
    this.scrollController,
  });

  final ClinicController controller;

  /// Ekran görüntüsü testleri format bölümüne kaydırmak için kullanır.
  final ScrollController? scrollController;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: ListView(
            key: const ValueKey('tedavi-list'),
            controller: scrollController,
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
            children: [
              _FixSection(controller: controller),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: Divider(),
              ),
              _FormatSection(controller: controller),
            ],
          ),
        ),
        TerminalStrip(
          lines: [
            TerminalLine(controller.fixCommand),
            TerminalLine(controller.formatCommand),
          ],
        ),
      ],
    );
  }
}

class _FixSection extends StatefulWidget {
  const _FixSection({required this.controller});

  final ClinicController controller;

  @override
  State<_FixSection> createState() => _FixSectionState();
}

class _FixSectionState extends State<_FixSection> {
  bool _showAfter = true;

  @override
  Widget build(BuildContext context) {
    final controller = widget.controller;
    final fix = controller.fixReport;
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SectionHeader(
          icon: Icons.healing,
          title: 'dart fix --apply',
          subtitle: 'Bulguları tek seferde onarır.',
        ),
        const SizedBox(height: 14),
        SizedBox(
          height: 54,
          child: FilledButton.icon(
            key: const ValueKey('fix-button'),
            onPressed: controller.applyFix,
            icon: const Icon(Icons.auto_fix_high),
            label: const Text('Tedavi Et'),
          ),
        ),
        if (fix != null) ...[
          const SizedBox(height: 18),
          _FixSummary(fix: fix, controller: controller),
          if (fix.total > 0) ...[
            const SizedBox(height: 16),
            _buildComparison(controller, fix, theme),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              key: const ValueKey('accept-fix-button'),
              onPressed: controller.acceptFixedSource,
              icon: const Icon(Icons.input),
              label: const Text('Sonucu editöre aktar'),
            ),
          ],
        ],
      ],
    );
  }

  Widget _buildComparison(
    ClinicController controller,
    FixReport fix,
    ThemeData theme,
  ) {
    final diff = LineDiff.compute(controller.source, fix.fixedSource);
    final changedColor = _showAfter ? ClinicColors.success : ClinicColors.error;
    final changed = _showAfter ? diff.added : diff.removed;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SegmentedButton<bool>(
          key: const ValueKey('before-after'),
          segments: const [
            ButtonSegment(value: false, label: Text('Öncesi')),
            ButtonSegment(value: true, label: Text('Sonrası')),
          ],
          selected: {_showAfter},
          showSelectedIcon: false,
          onSelectionChanged: (s) => setState(() => _showAfter = s.first),
        ),
        const SizedBox(height: 12),
        CodePanel(
          title: controller.fileName,
          icon: _showAfter ? Icons.check_circle : Icons.history,
          trailing: Pill(
            label: '${changed.length} satır değişti',
            color: changedColor,
          ),
          child: CodeView(
            code: _showAfter ? fix.fixedSource : controller.source,
            lineBackgrounds: {for (final l in changed) l: changedColor},
          ),
        ),
      ],
    );
  }
}

class _FixSummary extends StatelessWidget {
  const _FixSummary({required this.fix, required this.controller});

  final FixReport fix;
  final ClinicController controller;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    if (fix.total == 0) {
      final syntaxError = controller.formatError != null;
      return Row(
        children: [
          Icon(
            syntaxError ? Icons.error : Icons.check_circle,
            color: syntaxError ? ClinicColors.error : ClinicColors.success,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              syntaxError
                  ? 'Sözdizimi hatası varken otomatik düzeltme yapılamaz.'
                  : 'Uygulanacak otomatik düzeltme yok.',
              key: const ValueKey('fix-total'),
              style: theme.textTheme.bodyLarge,
            ),
          ),
        ],
      );
    }
    final entries = fix.appliedFixes.entries.where((e) => e.value > 0).toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(Icons.check_circle, color: ClinicColors.success),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                '${fix.total} düzeltme uygulandı',
                key: const ValueKey('fix-total'),
                style: theme.textTheme.titleLarge?.copyWith(
                  color: ClinicColors.success,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        // Telefonda yer kaplamasın: tek kutuda ince satırlar.
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: ClinicColors.success.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: ClinicColors.success.withValues(alpha: 0.35),
            ),
          ),
          child: Column(
            children: [
              for (final e in entries)
                _FixChip(
                  key: ValueKey('fix-chip-${e.key}'),
                  ruleId: e.key,
                  count: e.value,
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _FixChip extends StatelessWidget {
  const _FixChip({super.key, required this.ruleId, required this.count});

  final String ruleId;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(
            child: Text(
              ruleId,
              overflow: TextOverflow.ellipsis,
              style: codeStyle(fontSize: 13, fontWeight: FontWeight.w500),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 1),
            decoration: BoxDecoration(
              color: ClinicColors.success,
              borderRadius: BorderRadius.circular(7),
            ),
            child: Text(
              '×$count',
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: Color(0xFF00261A),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FormatSection extends StatelessWidget {
  const _FormatSection({required this.controller});

  final ClinicController controller;

  static const widths = [40, 80, 120];

  @override
  Widget build(BuildContext context) {
    final formatted = controller.formattedSource;
    final error = controller.formatError;
    final theme = Theme.of(context);
    return Column(
      key: const ValueKey('format-section'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SectionHeader(
          icon: Icons.format_align_left,
          title: 'dart format',
          subtitle: 'Resmî Dart stiliyle biçimlendirir.',
        ),
        const SizedBox(height: 14),
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: 'formatter: page_width',
                style: codeStyle(fontSize: 14, color: ClinicColors.dartCyan),
              ),
              TextSpan(
                text: '  · satır sınırı',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: ClinicColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        SegmentedButton<int>(
          key: const ValueKey('page-width'),
          segments: [
            for (final w in widths) ButtonSegment(value: w, label: Text('$w')),
          ],
          selected: {controller.pageWidth},
          showSelectedIcon: false,
          onSelectionChanged: (s) => controller.setPageWidth(s.first),
        ),
        const SizedBox(height: 14),
        if (error != null)
          _FormatErrorCard(message: error)
        else if (formatted != null)
          _FormattedPreview(controller: controller, formatted: formatted),
      ],
    );
  }
}

class _FormattedPreview extends StatelessWidget {
  const _FormattedPreview({required this.controller, required this.formatted});

  final ClinicController controller;
  final String formatted;

  @override
  Widget build(BuildContext context) {
    final diff = LineDiff.compute(controller.source, formatted);
    return CodePanel(
      key: const ValueKey('format-preview'),
      title: controller.fileName,
      icon: Icons.format_align_left,
      trailing: Pill(
        label: diff.added.isEmpty
            ? 'zaten biçimli'
            : '${diff.added.length} satır değişti',
        color: diff.added.isEmpty
            ? ClinicColors.success
            : ClinicColors.dartCyan,
      ),
      child: CodeView(
        code: formatted,
        rulerColumn: controller.pageWidth,
        lineBackgrounds: {for (final l in diff.added) l: ClinicColors.dartCyan},
      ),
    );
  }
}

class _FormatErrorCard extends StatelessWidget {
  const _FormatErrorCard({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      key: const ValueKey('format-error'),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: ClinicColors.error.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: ClinicColors.error, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.error, color: ClinicColors.error),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Biçimlendirilemedi',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: ClinicColors.error,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            // Başlık zaten "Biçimlendirilemedi" diyor; tekrar etme.
            message.replaceFirst('Biçimlendirilemedi: ', ''),
            style: const TextStyle(
              fontSize: 15,
              height: 1.4,
              color: Color(0xFFFECACA),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'dart format yalnızca hatasız kodu biçimlendirir.',
            style: TextStyle(fontSize: 14, color: ClinicColors.textSecondary),
          ),
        ],
      ),
    );
  }
}
