import 'package:flutter/material.dart';
import 'package:quiz_creator/core/constants/app_spacing.dart';
import 'package:quiz_creator/core/utils/uuid_generator.dart';
import 'package:quiz_creator/data/isar/collections/quiz_collection.dart';

/// Editor canvas for Multiple Choice (MCQ) questions.
/// Supports single-choice and multi-choice, adding/removing options,
/// marking correct choices, and inline editing.
class McqEditorCanvas extends StatelessWidget {
  const McqEditorCanvas({
    super.key,
    required this.question,
    required this.onChanged,
  });

  final QuestionEmbedded question;
  final VoidCallback onChanged;

  void _addOption() {
    final nextIndex = question.mcqOptions.length;
    final newOption = McqOptionEmbedded.create(
      uuid: UuidGenerator.generate(),
      orderIndex: nextIndex,
      text: 'Option ${String.fromCharCode(65 + nextIndex)}',
      isCorrect: question.mcqOptions.isEmpty,
    );
    question.mcqOptions.add(newOption);
    onChanged();
  }

  void _removeOption(int index) {
    if (question.mcqOptions.length <= 2) return;
    question.mcqOptions.removeAt(index);
    for (int i = 0; i < question.mcqOptions.length; i++) {
      question.mcqOptions[i].orderIndex = i;
    }
    onChanged();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    // Ensure at least 2 default options if empty
    if (question.mcqOptions.isEmpty) {
      question.mcqOptions = [
        McqOptionEmbedded.create(
          uuid: UuidGenerator.generate(),
          orderIndex: 0,
          text: 'Option A',
          isCorrect: true,
        ),
        McqOptionEmbedded.create(
          uuid: UuidGenerator.generate(),
          orderIndex: 1,
          text: 'Option B',
          isCorrect: false,
        ),
      ];
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Answer Options',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            Row(
              children: [
                Checkbox(
                  value: question.shuffleOptions,
                  onChanged: (val) {
                    question.shuffleOptions = val ?? false;
                    onChanged();
                  },
                ),
                Text('Shuffle Options', style: theme.textTheme.bodySmall),
              ],
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.space8),

        // List of option rows
        ...List.generate(question.mcqOptions.length, (index) {
          final option = question.mcqOptions[index];
          return Container(
            margin: const EdgeInsets.only(bottom: AppSpacing.space8),
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.space12,
              vertical: AppSpacing.space4,
            ),
            decoration: BoxDecoration(
              color: option.isCorrect
                  ? colorScheme.secondaryContainer.withValues(alpha: 0.4)
                  : colorScheme.surfaceContainerLow,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: option.isCorrect
                    ? colorScheme.secondary
                    : colorScheme.outlineVariant,
                width: option.isCorrect ? 1.5 : 1,
              ),
            ),
            child: Row(
              children: [
                // Radio/Checkbox toggle to mark correct
                IconButton(
                  tooltip: option.isCorrect
                      ? 'Marked as correct'
                      : 'Mark as correct answer',
                  icon: Icon(
                    option.isCorrect
                        ? Icons.check_circle
                        : Icons.radio_button_unchecked,
                    color: option.isCorrect
                        ? colorScheme.secondary
                        : colorScheme.outline,
                  ),
                  onPressed: () {
                    // For single correct, uncheck others. For multi-correct, toggle.
                    option.isCorrect = !option.isCorrect;
                    onChanged();
                  },
                ),
                Expanded(
                  child: TextFormField(
                    initialValue: option.text,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: 'Option ${String.fromCharCode(65 + index)}',
                    ),
                    onChanged: (text) {
                      option.text = text;
                      onChanged();
                    },
                  ),
                ),
                if (question.mcqOptions.length > 2)
                  IconButton(
                    icon: Icon(
                      Icons.delete_outline,
                      color: colorScheme.error,
                      size: 20,
                    ),
                    tooltip: 'Delete option',
                    onPressed: () => _removeOption(index),
                  ),
              ],
            ),
          );
        }),

        const SizedBox(height: AppSpacing.space8),
        if (question.mcqOptions.length < 8)
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              minimumSize: const Size.fromHeight(44),
            ),
            onPressed: _addOption,
            icon: const Icon(Icons.add, size: 18),
            label: const Text('Add Option'),
          ),
      ],
    );
  }
}
