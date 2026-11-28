import 'package:flutter/material.dart';

/// Material 3 Status Badge for Quizzes (Draft, Ready, Archived)
class QuizStatusBadge extends StatelessWidget {
  const QuizStatusBadge({
    super.key,
    required this.status,
  });

  final String status;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    Color backgroundColor;
    Color textColor;
    IconData icon;
    String label;

    switch (status.toLowerCase()) {
      case 'ready':
        backgroundColor = colorScheme.secondaryContainer;
        textColor = colorScheme.onSecondaryContainer;
        icon = Icons.check_circle_outline;
        label = 'Ready';
        break;
      case 'archived':
        backgroundColor = colorScheme.surfaceContainerHigh;
        textColor = colorScheme.outline;
        icon = Icons.archive_outlined;
        label = 'Archived';
        break;
      case 'draft':
      default:
        backgroundColor = colorScheme.surfaceContainerHigh;
        textColor = colorScheme.onSurfaceVariant;
        icon = Icons.edit_outlined;
        label = 'Draft';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: textColor),
          const SizedBox(width: 4),
          Text(
            label,
            style: theme.textTheme.labelMedium?.copyWith(
              color: textColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
