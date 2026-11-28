import 'package:flutter/material.dart';
import 'package:quiz_creator/core/constants/app_spacing.dart';
import 'package:quiz_creator/core/utils/uuid_generator.dart';
import 'package:quiz_creator/data/isar/collections/quiz_collection.dart';

/// Editor canvas for Sequencing questions.
/// Items are stored in their correct chronological or step order.
/// Authors can reorder with drag handles or up/down arrows.
class SequenceEditorCanvas extends StatelessWidget {
  const SequenceEditorCanvas({
    super.key,
    required this.question,
    required this.onChanged,
  });

  final QuestionEmbedded question;
  final VoidCallback onChanged;

  void _addItem() {
    final nextIndex = question.sequenceItems.length;
    final item = SequenceItemEmbedded.create(
      uuid: UuidGenerator.generate(),
      correctOrderIndex: nextIndex,
      text: 'Step ${nextIndex + 1}',
    );
    question.sequenceItems.add(item);
    onChanged();
  }

  void _removeItem(int index) {
    if (question.sequenceItems.length <= 2) return;
    question.sequenceItems.removeAt(index);
    for (int i = 0; i < question.sequenceItems.length; i++) {
      question.sequenceItems[i].correctOrderIndex = i;
    }
    onChanged();
  }

  void _move(int from, int to) {
    if (to < 0 || to >= question.sequenceItems.length) return;
    final item = question.sequenceItems.removeAt(from);
    question.sequenceItems.insert(to, item);
    for (int i = 0; i < question.sequenceItems.length; i++) {
      question.sequenceItems[i].correctOrderIndex = i;
    }
    onChanged();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    if (question.sequenceItems.isEmpty) {
      question.sequenceItems = [
        SequenceItemEmbedded.create(
          uuid: UuidGenerator.generate(),
          correctOrderIndex: 0,
          text: 'Step 1',
        ),
        SequenceItemEmbedded.create(
          uuid: UuidGenerator.generate(),
          correctOrderIndex: 1,
          text: 'Step 2',
        ),
      ];
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Sequence Items (in Correct Order)',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: AppSpacing.space4),
        Text(
          'List items here in the correct chronological or procedural order. In assessment mode, they will be shuffled.',
          style: theme.textTheme.bodySmall?.copyWith(color: colorScheme.outline),
        ),
        const SizedBox(height: AppSpacing.space12),

        ...List.generate(question.sequenceItems.length, (index) {
          final item = question.sequenceItems[index];
          return Container(
            margin: const EdgeInsets.only(bottom: AppSpacing.space8),
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.space12,
              vertical: AppSpacing.space4,
            ),
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerLow,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: colorScheme.outlineVariant),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 12,
                  backgroundColor: colorScheme.primaryContainer,
                  child: Text(
                    '${index + 1}',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: colorScheme.onPrimaryContainer,
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.space12),
                Expanded(
                  child: TextFormField(
                    initialValue: item.text,
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      hintText: 'Step description',
                    ),
                    onChanged: (val) {
                      item.text = val;
                      onChanged();
                    },
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.arrow_upward, size: 18),
                  tooltip: 'Move up',
                  onPressed: index > 0 ? () => _move(index, index - 1) : null,
                ),
                IconButton(
                  icon: const Icon(Icons.arrow_downward, size: 18),
                  tooltip: 'Move down',
                  onPressed: index < question.sequenceItems.length - 1
                      ? () => _move(index, index + 1)
                      : null,
                ),
                if (question.sequenceItems.length > 2)
                  IconButton(
                    icon: Icon(
                      Icons.delete_outline,
                      color: colorScheme.error,
                      size: 20,
                    ),
                    tooltip: 'Delete item',
                    onPressed: () => _removeItem(index),
                  ),
              ],
            ),
          );
        }),

        const SizedBox(height: AppSpacing.space8),
        OutlinedButton.icon(
          style: OutlinedButton.styleFrom(
            minimumSize: const Size.fromHeight(44),
          ),
          onPressed: _addItem,
          icon: const Icon(Icons.add, size: 18),
          label: const Text('Add Step / Item'),
        ),
      ],
    );
  }
}
