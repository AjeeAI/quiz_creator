import 'package:flutter/material.dart';
import '../../core/constants/question_type_colors.dart';

/// Segmented badge/chip displaying question type with fixed semantic color.
class QuestionTypeBadge extends StatelessWidget {
  const QuestionTypeBadge({
    super.key,
    required this.type,
    this.compact = false,
  });

  final String type;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final color = QuestionTypeColors.forType(type);
    final label = switch (type) {
      'mcq' => 'Multiple Choice',
      'matching' => 'Matching',
      'hotspot' => 'Hotspot',
      'sequence' => 'Sequencing',
      _ => type.toUpperCase(),
    };

    final icon = switch (type) {
      'mcq' => Icons.radio_button_checked,
      'matching' => Icons.compare_arrows,
      'hotspot' => Icons.touch_app,
      'sequence' => Icons.sort,
      _ => Icons.help_outline,
    };

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 6 : 10,
        vertical: compact ? 2 : 4,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: compact ? 12 : 16, color: color),
          const SizedBox(width: 4),
          Text(
            compact ? type.toUpperCase() : label,
            style: TextStyle(
              color: color,
              fontSize: compact ? 11 : 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
