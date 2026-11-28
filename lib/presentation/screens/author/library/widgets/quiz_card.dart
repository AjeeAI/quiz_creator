import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:quiz_creator/core/constants/app_spacing.dart';
import 'package:quiz_creator/data/isar/collections/quiz_collection.dart';
import 'package:quiz_creator/presentation/widgets/quiz_status_badge.dart';

/// Card widget representing a single Quiz in the Author Library.
class QuizCard extends StatelessWidget {
  const QuizCard({
    super.key,
    required this.quiz,
    required this.onExport,
    required this.onDelete,
    required this.onDuplicate,
  });

  final QuizCollection quiz;
  final VoidCallback onExport;
  final VoidCallback onDelete;
  final VoidCallback onDuplicate;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final updatedDate = DateTime.fromMillisecondsSinceEpoch(quiz.updatedAt);
    final dateFormatted =
        '${updatedDate.month}/${updatedDate.day}/${updatedDate.year}';

    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.space16),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => context.go('/author/editor/${quiz.uuid}'),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.space16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header row: Category / Tag & Status badge
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (quiz.categoryTag != null && quiz.categoryTag!.isNotEmpty)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: colorScheme.primaryContainer,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        quiz.categoryTag!,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: colorScheme.onPrimaryContainer,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    )
                  else
                    const SizedBox.shrink(),
                  QuizStatusBadge(status: quiz.status),
                ],
              ),
              const SizedBox(height: AppSpacing.space12),

              // Title
              Text(
                quiz.title,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),

              if (quiz.description != null && quiz.description!.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.space4),
                Text(
                  quiz.description!,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.outline,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],

              const SizedBox(height: AppSpacing.space8),

              // Meta row (questions count, updated date)
              Text(
                '${quiz.questions.length} questions · Last edited $dateFormatted',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colorScheme.outline,
                ),
              ),

              const SizedBox(height: AppSpacing.space12),
              const Divider(),

              // Action buttons row
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton.icon(
                    style: TextButton.styleFrom(
                      minimumSize: const Size(0, AppSpacing.minTouchTarget),
                    ),
                    onPressed: () => context.go('/author/editor/${quiz.uuid}'),
                    icon: const Icon(Icons.edit_outlined, size: 18),
                    label: const Text('Edit'),
                  ),
                  const SizedBox(width: AppSpacing.space8),
                  TextButton.icon(
                    style: TextButton.styleFrom(
                      minimumSize: const Size(0, AppSpacing.minTouchTarget),
                    ),
                    onPressed: onExport,
                    icon: const Icon(Icons.share_outlined, size: 18),
                    label: const Text('Export'),
                  ),
                  PopupMenuButton<String>(
                    tooltip: 'More actions',
                    onSelected: (value) {
                      switch (value) {
                        case 'duplicate':
                          onDuplicate();
                          break;
                        case 'delete':
                          onDelete();
                          break;
                      }
                    },
                    itemBuilder: (context) => [
                      const PopupMenuItem(
                        value: 'duplicate',
                        child: Row(
                          children: [
                            Icon(Icons.copy_outlined, size: 20),
                            SizedBox(width: 8),
                            Text('Duplicate'),
                          ],
                        ),
                      ),
                      PopupMenuItem(
                        value: 'delete',
                        child: Row(
                          children: [
                            Icon(
                              Icons.delete_outline,
                              size: 20,
                              color: colorScheme.error,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Delete',
                              style: TextStyle(color: colorScheme.error),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
