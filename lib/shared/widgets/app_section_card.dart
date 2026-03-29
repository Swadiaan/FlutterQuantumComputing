import 'package:flutter/material.dart';
import '../constants/app_spacing.dart';

class AppSectionCard extends StatelessWidget {
  final String title;
  final Widget child;
  final List<Widget>? actions;

  const AppSectionCard({
    super.key,
    required this.title,
    required this.child,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Padding(
        padding: AppSpacing.panelPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: theme.colorScheme.primary,
                  ),
                ),
                if (actions != null) Row(children: actions!),
              ],
            ),
            const Divider(height: AppSpacing.lg),
            child,
          ],
        ),
      ),
    );
  }
}
