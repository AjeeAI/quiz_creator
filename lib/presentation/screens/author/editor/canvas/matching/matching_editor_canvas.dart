import 'package:flutter/material.dart';
import 'package:quiz_creator/core/constants/app_spacing.dart';
import 'package:quiz_creator/core/utils/uuid_generator.dart';
import 'package:quiz_creator/data/isar/collections/quiz_collection.dart';

/// Editor canvas for Drag-and-Drop Matching questions.
/// Allows setting prompt-response pairs and extra distractor responses.
class MatchingEditorCanvas extends StatelessWidget {
  const MatchingEditorCanvas({
    super.key,
    required this.question,
    required this.onChanged,
  });

  final QuestionEmbedded question;
  final VoidCallback onChanged;

  void _addPair() {
    final nextIndex = question.matchingPairs.length;
    final pair = MatchingPairEmbedded.create(
      uuid: UuidGenerator.generate(),
      orderIndex: nextIndex,
      promptText: 'Prompt ${nextIndex + 1}',
      responseText: 'Match ${nextIndex + 1}',
    );
    question.matchingPairs.add(pair);
    onChanged();
  }

  void _removePair(int index) {
    if (question.matchingPairs.length <= 1) return;
    question.matchingPairs.removeAt(index);
    for (int i = 0; i < question.matchingPairs.length; i++) {
      question.matchingPairs[i].orderIndex = i;
    }
    onChanged();
  }

  void _addDistractor() {
    final distractor = MatchingDistractorEmbedded.create(
      uuid: UuidGenerator.generate(),
      text: 'Distractor ${question.matchingDistractors.length + 1}',
    );
    question.matchingDistractors.add(distractor);
    onChanged();
  }

  void _removeDistractor(int index) {
    question.matchingDistractors.removeAt(index);
    onChanged();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    if (question.matchingPairs.isEmpty) {
      question.matchingPairs = [
        MatchingPairEmbedded.create(
          uuid: UuidGenerator.generate(),
          orderIndex: 0,
          promptText: 'Prompt 1',
          responseText: 'Response 1',
        ),
      ];
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Matching Pairs',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: AppSpacing.space4),
        Text(
          'Each prompt on the left connects to its matching response on the right.',
          style: theme.textTheme.bodySmall?.copyWith(color: colorScheme.outline),
        ),
        const SizedBox(height: AppSpacing.space12),

        ...List.generate(question.matchingPairs.length, (index) {
          final pair = question.matchingPairs[index];
          return Container(
            margin: const EdgeInsets.only(bottom: AppSpacing.space8),
            padding: const EdgeInsets.all(AppSpacing.space8),
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerLow,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: colorScheme.outlineVariant),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextFormField(
                    initialValue: pair.promptText,
                    decoration: InputDecoration(
                      labelText: 'Prompt ${index + 1}',
                      border: const OutlineInputBorder(),
                    ),
                    onChanged: (val) {
                      pair.promptText = val;
                      onChanged();
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Icon(
                    Icons.arrow_forward,
                    color: colorScheme.primary,
                    size: 20,
                  ),
                ),
                Expanded(
                  child: TextFormField(
                    initialValue: pair.responseText,
                    decoration: InputDecoration(
                      labelText: 'Response ${index + 1}',
                      border: const OutlineInputBorder(),
                    ),
                    onChanged: (val) {
                      pair.responseText = val;
                      onChanged();
                    },
                  ),
                ),
                if (question.matchingPairs.length > 1)
                  IconButton(
                    icon: Icon(
                      Icons.delete_outline,
                      color: colorScheme.error,
                      size: 20,
                    ),
                    onPressed: () => _removePair(index),
                  ),
              ],
            ),
          );
        }),

        OutlinedButton.icon(
          onPressed: _addPair,
          icon: const Icon(Icons.add, size: 18),
          label: const Text('Add Pair'),
        ),

        const SizedBox(height: AppSpacing.space24),
        const Divider(),

        // Distractors section
        Text(
          'Extra Distractors (Optional)',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: AppSpacing.space4),
        Text(
          'Incorrect response choices that have no corresponding prompt.',
          style: theme.textTheme.bodySmall?.copyWith(color: colorScheme.outline),
        ),
        const SizedBox(height: AppSpacing.space8),

        ...List.generate(question.matchingDistractors.length, (index) {
          final distractor = question.matchingDistractors[index];
          return Container(
            margin: const EdgeInsets.only(bottom: AppSpacing.space8),
            child: Row(
              children: [
                Expanded(
                  child: TextFormField(
                    initialValue: distractor.text,
                    decoration: InputDecoration(
                      labelText: 'Distractor ${index + 1}',
                      border: const OutlineInputBorder(),
                    ),
                    onChanged: (val) {
                      distractor.text = val;
                      onChanged();
                    },
                  ),
                ),
                IconButton(
                  icon: Icon(
                    Icons.delete_outline,
                    color: colorScheme.error,
                    size: 20,
                  ),
                  onPressed: () => _removeDistractor(index),
                ),
              ],
            ),
          );
        }),

        OutlinedButton.icon(
          onPressed: _addDistractor,
          icon: const Icon(Icons.add, size: 18),
          label: const Text('Add Distractor'),
        ),
      ],
    );
  }
}
