import 'package:material_ui/material_ui.dart';

import '../../engine/engine.dart';
import '../clinic_controller.dart';
import '../theme.dart';
import '../widgets/code_editor.dart';
import '../widgets/code_view.dart';
import '../widgets/terminal_strip.dart';

/// Muayene: hasta seç, kodu düzenle, "Muayene Et" (`dart analyze`).
class MuayeneScreen extends StatelessWidget {
  const MuayeneScreen({super.key, required this.controller});

  final ClinicController controller;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final lineCount = controller.source.split('\n').length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
          child: Text(
            'Hasta seçin',
            style: theme.textTheme.titleSmall?.copyWith(
              color: ClinicColors.textSecondary,
            ),
          ),
        ),
        SizedBox(
          height: 104,
          child: ListView.separated(
            key: const ValueKey('patient-list'),
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: controller.patients.length,
            separatorBuilder: (_, _) => const SizedBox(width: 10),
            itemBuilder: (context, i) {
              final patient = controller.patients[i];
              return PatientCard(
                patient: patient,
                index: i,
                selected: identical(patient, controller.selectedPatient),
                onTap: () => controller.selectPatient(patient),
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: CodePanel(
              title: controller.fileName,
              icon: Icons.code,
              expand: true,
              trailing: Text(
                '$lineCount satır',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: ClinicColors.textSecondary,
                ),
              ),
              child: CodeEditor(
                text: controller.source,
                revision: controller.sourceRevision,
                onChanged: controller.updateSource,
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          child: SizedBox(
            height: 56,
            child: FilledButton.icon(
              key: const ValueKey('examine-button'),
              onPressed: controller.examine,
              icon: const Icon(Icons.medical_services, size: 24),
              label: const Text('Muayene Et'),
            ),
          ),
        ),
        TerminalStrip(lines: [TerminalLine(controller.analyzeCommand)]),
      ],
    );
  }
}

/// Yatay listedeki "hasta kartı": ad + şikâyet.
class PatientCard extends StatelessWidget {
  const PatientCard({
    super.key,
    required this.patient,
    required this.index,
    required this.selected,
    required this.onTap,
  });

  final SamplePatient patient;
  final int index;
  final bool selected;
  final VoidCallback onTap;

  static const _accents = [
    ClinicColors.dartCyan,
    ClinicColors.error,
    ClinicColors.warning,
    Color(0xFFA78BFA),
    ClinicColors.success,
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accent = _accents[index % _accents.length];
    return Semantics(
      selected: selected,
      button: true,
      child: Material(
        color: selected
            ? ClinicColors.dartBlue.withValues(alpha: 0.22)
            : ClinicColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: selected ? ClinicColors.dartCyan : ClinicColors.outline,
            width: selected ? 2 : 1,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          key: ValueKey('patient-${patient.id}'),
          onTap: onTap,
          child: SizedBox(
            width: 212,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color: accent.withValues(alpha: 0.18),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(Icons.favorite, size: 16, color: accent),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          patient.nameTr,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    patient.complaintTr,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: ClinicColors.textSecondary,
                      height: 1.3,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
