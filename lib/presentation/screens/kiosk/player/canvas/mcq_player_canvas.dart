import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quiz_creator/core/constants/app_spacing.dart';
import 'package:quiz_creator/data/isar/collections/quiz_collection.dart';
import 'package:quiz_creator/presentation/providers/app_providers.dart';

/// Student player canvas for Multiple Choice Questions.
/// Enforces touch targets >= 56 dp and high contrast visual feedback.
class McqPlayerCanvas extends ConsumerWidget {
  const McqPlayerCanvas({
    super.key,
    required this.question,
    required this.answer,
    required this.onAnswerChanged,
  });

  final QuestionEmbedded question;
  final StudentAnswerEmbedded answer;
  final ValueChanged<StudentAnswerEmbedded> onAnswerChanged;

  bool get _isMultiSelect {
    final correctCount = question.mcqOptions.where((o) => o.isCorrect).length;
    return correctCount > 1;
  }

  void _toggleOption(String optionUuid) {
    final selected = List<String>.from(answer.selectedOptionUuids);

    if (_isMultiSelect) {
      if (selected.contains(optionUuid)) {
        selected.remove(optionUuid);
      } else {
        selected.add(optionUuid);
      }
    } else {
      selected.clear();
      selected.add(optionUuid);
    }

    final updated = StudentAnswerEmbedded.empty(question.uuid)
      ..selectedOptionUuids = selected
      ..matchedPairJson = answer.matchedPairJson
      ..tapXPercent = answer.tapXPercent
      ..tapYPercent = answer.tapYPercent
      ..orderedItemUuids = answer.orderedItemUuids
      ..answeredAt = DateTime.now().millisecondsSinceEpoch;

    onAnswerChanged(updated);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final options = question.mcqOptions;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (_isMultiSelect)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.space12),
            child: Row(
              children: [
                Icon(Icons.checklist, size: 18, color: colorScheme.primary),
                const SizedBox(width: AppSpacing.space8),
                Text(
                  'Select all correct answers',
                  style: theme.textTheme.labelMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.primary,
                  ),
                ),
              ],
            ),
          ),

        ...options.map((option) {
          final isSelected = answer.selectedOptionUuids.contains(option.uuid);

          return Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.space12),
            child: Material(
              color: isSelected
                  ? colorScheme.primaryContainer.withValues(alpha: 0.4)
                  : colorScheme.surfaceContainerLow,
              borderRadius: BorderRadius.circular(12),
              child: InkWell(
                onTap: () => _toggleOption(option.uuid),
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  constraints: const BoxConstraints(
                    minHeight: AppSpacing.kioskMinTouchTarget,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.space16,
                    vertical: AppSpacing.space12,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected
                          ? colorScheme.primary
                          : colorScheme.outlineVariant,
                      width: isSelected ? 2 : 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        _isMultiSelect
                            ? (isSelected
                                ? Icons.check_box
                                : Icons.check_box_outline_blank)
                            : (isSelected
                                ? Icons.radio_button_checked
                                : Icons.radio_button_unchecked),
                        color: isSelected
                            ? colorScheme.primary
                            : colorScheme.outline,
                        size: 26,
                      ),
                      const SizedBox(width: AppSpacing.space16),
                      Expanded(
                        child: Text(
                          option.text,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: isSelected
                                ? FontWeight.bold
                                : FontWeight.normal,
                            color: isSelected
                                ? colorScheme.primary
                                : colorScheme.onSurface,
                          ),
                        ),
                      ),
                      if (option.mediaUuid != null)
                        FutureBuilder(
                          future: ref
                              .read(mediaRepositoryProvider)
                              .getByUuid(option.mediaUuid!),
                          builder: (context, snapshot) {
                            if (snapshot.hasData) {
                              final asset = snapshot.data?.fold((_) => null, (a) => a);
                              if (asset != null && File(asset.localPath).existsSync()) {
                                return ClipRRect(
                                  borderRadius: BorderRadius.circular(6),
                                  child: Image.file(
                                    File(asset.localPath),
                                    width: 48,
                                    height: 48,
                                    fit: BoxFit.cover,
                                  ),
                                );
                              }
                            }
                            return const SizedBox.shrink();
                          },
                        ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }),
      ],
    );
  }
}
