import 'package:flutter/material.dart';
import '../../../../shared/widgets/app_section_card.dart';
import '../../../../shared/constants/app_spacing.dart';

class ControlsPanel extends StatelessWidget {
  const ControlsPanel({super.key});

  void _showActionSnackbar(BuildContext context, String action) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$action tetiklendi')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppSectionCard(
      title: 'Controls',
      child: Wrap(
        spacing: AppSpacing.sm,
        runSpacing: AppSpacing.sm,
        children: [
          ElevatedButton.icon(
            onPressed: () => _showActionSnackbar(context, 'Run'),
            icon: const Icon(Icons.play_arrow),
            label: const Text('Run'),
          ),
          OutlinedButton.icon(
            onPressed: () => _showActionSnackbar(context, 'Step'),
            icon: const Icon(Icons.redo),
            label: const Text('Step'),
          ),
          OutlinedButton.icon(
            onPressed: () => _showActionSnackbar(context, 'Reset'),
            icon: const Icon(Icons.refresh),
            label: const Text('Reset'),
          ),
          TextButton.icon(
            onPressed: () => _showActionSnackbar(context, 'Clear'),
            icon: const Icon(Icons.delete_outline),
            label: const Text('Clear'),
            style: TextButton.styleFrom(foregroundColor: Colors.redAccent),
          ),
        ],
      ),
    );
  }
}
