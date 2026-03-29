import 'package:flutter/material.dart';
import '../../../../shared/constants/app_spacing.dart';

class GateChip extends StatelessWidget {
  final String label;
  final Color? color;

  const GateChip({
    super.key,
    required this.label,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final gateColor = color ?? theme.colorScheme.secondaryContainer;

    return Container(
      width: 40,
      height: 40,
      margin: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
      decoration: BoxDecoration(
        color: gateColor,
        borderRadius: BorderRadius.circular(AppSpacing.xs),
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Center(
        child: Text(
          label,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: theme.colorScheme.onSecondaryContainer,
          ),
        ),
      ),
    );
  }
}
