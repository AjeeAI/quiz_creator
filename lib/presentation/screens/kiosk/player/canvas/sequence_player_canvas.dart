import 'package:flutter/material.dart';
import 'package:quiz_creator/core/constants/app_spacing.dart';
import 'package:quiz_creator/data/isar/collections/quiz_collection.dart';

/// Player canvas for Sequencing / Ordering questions.
/// Students rearrange items into the correct chronological or step order.
class SequencePlayerCanvas extends StatefulWidget {
  const SequencePlayerCanvas({
    super.key,
    required this.question,
    required this.answer,
    required this.onAnswerChanged,
  });

  final QuestionEmbedded question;
  final StudentAnswerEmbedded answer;
  final ValueChanged<StudentAnswerEmbedded> onAnswerChanged;

  @override
  State<SequencePlayerCanvas> createState() => _SequencePlayerCanvasState();
}

class _SequencePlayerCanvasState extends State<SequencePlayerCanvas> {
  late List<String> _currentOrder;

  @override
  void initState() {
    super.initState();
    _initOrder();
  }

  @override
  void didUpdateWidget(covariant SequencePlayerCanvas oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.answer.orderedItemUuids != widget.answer.orderedItemUuids) {
      _initOrder();
    }
  }

  void _initOrder() {
    if (widget.answer.orderedItemUuids.isNotEmpty &&
        widget.answer.orderedItemUuids.length ==
            widget.question.sequenceItems.length) {
      _currentOrder = List<String>.from(widget.answer.orderedItemUuids);
    } else {
      // Shuffled presentation order
      final items = List<SequenceItemEmbedded>.from(widget.question.sequenceItems)
        ..shuffle();
      _currentOrder = items.map((i) => i.uuid).toList();
    }
  }

  void _moveItem(int oldIndex, int newIndex) {
    if (newIndex < 0 || newIndex >= _currentOrder.length) return;
    setState(() {
      final item = _currentOrder.removeAt(oldIndex);
      _currentOrder.insert(newIndex, item);
    });
    _persistOrder();
  }

  void _persistOrder() {
    final updated = StudentAnswerEmbedded.empty(widget.question.uuid)
      ..orderedItemUuids = List<String>.from(_currentOrder)
      ..selectedOptionUuids = widget.answer.selectedOptionUuids
      ..matchedPairJson = widget.answer.matchedPairJson
      ..tapXPercent = widget.answer.tapXPercent
      ..tapYPercent = widget.answer.tapYPercent
      ..answeredAt = DateTime.now().millisecondsSinceEpoch;

    widget.onAnswerChanged(updated);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final itemMap = {
      for (final item in widget.question.sequenceItems) item.uuid: item
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.space12,
            vertical: AppSpacing.space8,
          ),
          decoration: BoxDecoration(
            color: colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Icon(Icons.sort, size: 18, color: colorScheme.primary),
              const SizedBox(width: AppSpacing.space8),
              Expanded(
                child: Text(
                  'Use up/down buttons or drag handles to put steps in order.',
                  style: theme.textTheme.labelMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: AppSpacing.space16),

        ReorderableListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _currentOrder.length,
          onReorderItem: (oldIndex, newIndex) {
            _moveItem(oldIndex, newIndex);
          },
          itemBuilder: (context, index) {
            final uuid = _currentOrder[index];
            final item = itemMap[uuid];
            if (item == null) return SizedBox.shrink(key: ValueKey(uuid));

            return Container(
              key: ValueKey(uuid),
              margin: const EdgeInsets.only(bottom: AppSpacing.space8),
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerLow,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: colorScheme.outlineVariant),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.space12,
                  vertical: AppSpacing.space4,
                ),
                leading: CircleAvatar(
                  radius: 16,
                  backgroundColor: colorScheme.primary,
                  child: Text(
                    '${index + 1}',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                title: Text(
                  item.text,
                  style: theme.textTheme.titleMedium,
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_upward, size: 20),
                      tooltip: 'Move up',
                      onPressed: index > 0
                          ? () => _moveItem(index, index - 1)
                          : null,
                    ),
                    IconButton(
                      icon: const Icon(Icons.arrow_downward, size: 20),
                      tooltip: 'Move down',
                      onPressed: index < _currentOrder.length - 1
                          ? () => _moveItem(index, index + 1)
                          : null,
                    ),
                    const Icon(Icons.drag_handle, color: Colors.grey),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
