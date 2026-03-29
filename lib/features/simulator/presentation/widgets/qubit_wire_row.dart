import 'package:flutter/material.dart';
import '../../../../shared/constants/app_spacing.dart';
import 'gate_chip.dart';

class QubitWireRow extends StatelessWidget {
  final String label;
  final List<Widget> gates;

  const QubitWireRow({
    super.key,
    required this.label,
    this.gates = const [],
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: Row(
        children: [
          SizedBox(
            width: 30,
            child: Text(
              label,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Stack(
              alignment: Alignment.centerLeft,
              children: [
                Divider(
                  color: theme.colorScheme.outline,
                  thickness: 1,
                ),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: gates,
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
