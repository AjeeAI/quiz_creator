import 'package:flutter/material.dart';
import 'package:quiz_creator/core/constants/app_spacing.dart';
import 'package:quiz_creator/data/isar/collections/quiz_collection.dart';

/// Player canvas for Matching Questions.
/// Uses accessible tap-to-select + tap-to-assign mechanism (especially for phone viewports).
class MatchingPlayerCanvas extends StatefulWidget {
  const MatchingPlayerCanvas({
    super.key,
    required this.question,
    required this.answer,
    required this.onAnswerChanged,
  });

  final QuestionEmbedded question;
  final StudentAnswerEmbedded answer;
  final ValueChanged<StudentAnswerEmbedded> onAnswerChanged;

  @override
  State<MatchingPlayerCanvas> createState() => _MatchingPlayerCanvasState();
}

class _MatchingPlayerCanvasState extends State<MatchingPlayerCanvas> {
  String? _selectedPromptUuid;

  // Map of promptUuid -> responseUuid
  Map<String, String> _pairMap = {};

  @override
  void initState() {
    super.initState();
    _loadPairs();
  }

  @override
  void didUpdateWidget(covariant MatchingPlayerCanvas oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.answer != widget.answer) {
      _loadPairs();
    }
  }

  void _loadPairs() {
    _pairMap = {};
    for (final entry in widget.answer.matchedPairJson) {
      final parts = entry.split(':');
      if (parts.length == 2) {
        _pairMap[parts[0]] = parts[1];
      }
    }
  }

  void _onPromptTapped(String promptUuid) {
    setState(() {
      if (_selectedPromptUuid == promptUuid) {
        _selectedPromptUuid = null; // deselect
      } else {
        _selectedPromptUuid = promptUuid;
      }
    });
  }

  void _onResponseTapped(String responseUuid) {
    if (_selectedPromptUuid == null) {
      // Check if this response is already matched; if so, unpair it
      final promptForThisResponse = _pairMap.entries
          .where((e) => e.value == responseUuid)
          .map((e) => e.key)
          .firstOrNull;

      if (promptForThisResponse != null) {
        _pairMap.remove(promptForThisResponse);
        _persist();
      }
      return;
    }

    setState(() {
      // If already paired with someone else, remove old link
      _pairMap.removeWhere((k, v) => v == responseUuid);
      // Assign to currently selected prompt
      _pairMap[_selectedPromptUuid!] = responseUuid;
      _selectedPromptUuid = null;
    });

    _persist();
  }

  void _unpair(String promptUuid) {
    setState(() {
      _pairMap.remove(promptUuid);
      if (_selectedPromptUuid == promptUuid) _selectedPromptUuid = null;
    });
    _persist();
  }

  void _persist() {
    final list = _pairMap.entries.map((e) => '${e.key}:${e.value}').toList();
    final updated = StudentAnswerEmbedded.empty(widget.question.uuid)
      ..matchedPairJson = list
      ..selectedOptionUuids = widget.answer.selectedOptionUuids
      ..tapXPercent = widget.answer.tapXPercent
      ..tapYPercent = widget.answer.tapYPercent
      ..orderedItemUuids = widget.answer.orderedItemUuids
      ..answeredAt = DateTime.now().millisecondsSinceEpoch;

    widget.onAnswerChanged(updated);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final pairs = widget.question.matchingPairs;
    final distractors = widget.question.matchingDistractors;

    // Build unique response list: each pair's response (keyed by pair.uuid) + distractors
    final allResponses = <_ResponseItem>[
      for (final p in pairs)
        _ResponseItem(uuid: p.uuid, text: p.responseText),
      for (final d in distractors)
        _ResponseItem(uuid: d.uuid, text: d.text),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Helper instruction banner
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
              Icon(Icons.touch_app, size: 18, color: colorScheme.primary),
              const SizedBox(width: AppSpacing.space8),
              Expanded(
                child: Text(
                  _selectedPromptUuid == null
                      ? '1. Tap an item on the left, then tap its match on the right.'
                      : '2. Now tap the matching response on the right.',
                  style: theme.textTheme.labelMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: _selectedPromptUuid != null
                        ? colorScheme.primary
                        : colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: AppSpacing.space16),

        // Prompts Column
        Text(
          'Prompts',
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: AppSpacing.space8),

        ...pairs.map((pair) {
          final isSelected = _selectedPromptUuid == pair.uuid;
          final matchedResponseUuid = _pairMap[pair.uuid];
          final matchedResponse = allResponses
              .where((r) => r.uuid == matchedResponseUuid)
              .firstOrNull;

          return Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.space8),
            child: Material(
              color: isSelected
                  ? colorScheme.primaryContainer.withValues(alpha: 0.5)
                  : (matchedResponse != null
                      ? colorScheme.surfaceContainer
                      : colorScheme.surfaceContainerLow),
              borderRadius: BorderRadius.circular(10),
              child: InkWell(
                onTap: () => _onPromptTapped(pair.uuid),
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  constraints: const BoxConstraints(
                    minHeight: AppSpacing.kioskMinTouchTarget,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.space16,
                    vertical: AppSpacing.space8,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: isSelected
                          ? colorScheme.primary
                          : (matchedResponse != null
                              ? colorScheme.primary.withValues(alpha: 0.4)
                              : colorScheme.outlineVariant),
                      width: isSelected ? 2 : 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              pair.promptText,
                              style: theme.textTheme.bodyLarge?.copyWith(
                                fontWeight: isSelected
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                              ),
                            ),
                            if (matchedResponse != null) ...[
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  Icon(Icons.link,
                                      size: 16, color: colorScheme.primary),
                                  const SizedBox(width: 4),
                                  Expanded(
                                    child: Text(
                                      'Matched: ${matchedResponse.text}',
                                      style: theme.textTheme.labelMedium?.copyWith(
                                        color: colorScheme.primary,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ],
                        ),
                      ),
                      if (matchedResponse != null)
                        IconButton(
                          icon: const Icon(Icons.close, size: 18),
                          tooltip: 'Unpair',
                          onPressed: () => _unpair(pair.uuid),
                        )
                      else
                        Icon(
                          isSelected
                              ? Icons.arrow_forward
                              : Icons.radio_button_unchecked,
                          color: isSelected
                              ? colorScheme.primary
                              : colorScheme.outline,
                          size: 20,
                        ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }),

        const SizedBox(height: AppSpacing.space16),

        // Responses Pool
        Text(
          'Responses',
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: AppSpacing.space8),

        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: allResponses.map((response) {
            final isMatched = _pairMap.values.contains(response.uuid);
            final matchedPrompt = isMatched
                ? pairs
                    .where((p) => _pairMap[p.uuid] == response.uuid)
                    .firstOrNull
                : null;

            return ActionChip(
              avatar: isMatched
                  ? const Icon(Icons.check, size: 16, color: Colors.green)
                  : (_selectedPromptUuid != null
                      ? Icon(Icons.add, size: 16, color: colorScheme.primary)
                      : null),
              label: Text(
                response.text,
                style: TextStyle(
                  fontWeight: isMatched ? FontWeight.bold : FontWeight.normal,
                  color: isMatched
                      ? colorScheme.onSurface
                      : (_selectedPromptUuid != null
                          ? colorScheme.primary
                          : colorScheme.onSurface),
                ),
              ),
              backgroundColor: isMatched
                  ? colorScheme.surfaceContainerHighest
                  : (_selectedPromptUuid != null
                      ? colorScheme.primaryContainer.withValues(alpha: 0.3)
                      : colorScheme.surfaceContainerLow),
              side: BorderSide(
                color: isMatched
                    ? Colors.green.shade600
                    : (_selectedPromptUuid != null
                        ? colorScheme.primary
                        : colorScheme.outlineVariant),
              ),
              onPressed: () => _onResponseTapped(response.uuid),
              tooltip: matchedPrompt != null
                  ? 'Paired with "${matchedPrompt.promptText}". Tap to unpair.'
                  : (_selectedPromptUuid != null
                      ? 'Tap to match with selected prompt'
                      : 'Select a prompt first'),
            );
          }).toList(),
        ),
      ],
    );
  }
}

class _ResponseItem {
  const _ResponseItem({required this.uuid, required this.text});
  final String uuid;
  final String text;
}
