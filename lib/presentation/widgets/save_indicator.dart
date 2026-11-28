import 'package:flutter/material.dart';
import '../providers/app_providers.dart';

/// Visual save indicator displayed in the AppBar trailing position.
/// Displays saving spinner, saved checkmark, error notice, or idle state.
class SaveIndicator extends StatelessWidget {
  const SaveIndicator({
    super.key,
    required this.autosaveState,
  });

  final AutosaveState autosaveState;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    switch (autosaveState.status) {
      case AutosaveStatus.saving:
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 14,
              height: 14,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: colorScheme.primary,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              'Saving…',
              style: theme.textTheme.bodySmall?.copyWith(
                color: colorScheme.outline,
              ),
            ),
          ],
        );
      case AutosaveStatus.saved:
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.check_circle_outline,
              size: 16,
              color: colorScheme.secondary,
            ),
            const SizedBox(width: 6),
            Text(
              'Saved',
              style: theme.textTheme.bodySmall?.copyWith(
                color: colorScheme.secondary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        );
      case AutosaveStatus.dirty:
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: colorScheme.error,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 6),
            Text(
              'Unsaved',
              style: theme.textTheme.bodySmall?.copyWith(
                color: colorScheme.outline,
              ),
            ),
          ],
        );
      case AutosaveStatus.error:
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.error_outline,
              size: 16,
              color: colorScheme.error,
            ),
            const SizedBox(width: 6),
            Text(
              'Save failed',
              style: theme.textTheme.bodySmall?.copyWith(
                color: colorScheme.error,
              ),
            ),
          ],
        );
      case AutosaveStatus.idle:
        return const SizedBox.shrink();
    }
  }
}
