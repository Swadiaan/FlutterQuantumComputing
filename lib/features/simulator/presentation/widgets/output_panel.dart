import 'package:flutter/material.dart';
import '../../../../shared/widgets/app_section_card.dart';
import '../../../../shared/constants/app_spacing.dart';
import '../../data/simulator_mock_data.dart';

class OutputPanel extends StatelessWidget {
  const OutputPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppSectionCard(
      title: 'Output / Results',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ...SimulatorMockData.statusInfo.entries.map((entry) {
            return Padding(
              padding: const EdgeInsets.all(AppSpacing.sm),
              child: RichText(
                text: TextSpan(
                  style: theme.textTheme.bodyMedium,
                  children: [
                    TextSpan(
                      text: '${entry.key}: ',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    TextSpan(text: entry.value),
                  ],
                ),
              ),
            );
          }),
          const SizedBox(height: AppSpacing.md),
          Text(
            'Probabilities:',
            style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: AppSpacing.sm),
          ...SimulatorMockData.probabilities.entries.map((entry) {
            final percentage = (entry.value * 100).toStringAsFixed(0);
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
              child: Row(
                children: [
                  SizedBox(
                    width: 50,
                    child: Text(entry.key, style: const TextStyle(fontFamily: 'monospace')),
                  ),
                  Expanded(
                    child: LinearProgressIndicator(
                      value: entry.value,
                      backgroundColor: theme.colorScheme.surfaceVariant,
                      borderRadius: BorderRadius.circular(AppSpacing.xs),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  SizedBox(
                    width: 40,
                    child: Text('$percentage%', textAlign: TextAlign.end),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}
