import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:quiz_creator/core/constants/app_spacing.dart';
import 'package:quiz_creator/data/isar/collections/attempt_collection.dart';
import 'package:quiz_creator/data/isar/collections/quiz_collection.dart';
import 'package:quiz_creator/presentation/providers/app_providers.dart';
import 'package:quiz_creator/presentation/widgets/question_type_badge.dart';

/// Results and Review screen shown after an assessment is submitted.
/// Provides instant scoring, pass/fail status, and optional question-by-question review.
class KioskResultsScreen extends ConsumerStatefulWidget {
  const KioskResultsScreen({super.key, required this.attemptUuid});

  final String attemptUuid;

  @override
  ConsumerState<KioskResultsScreen> createState() => _KioskResultsScreenState();
}

class _KioskResultsScreenState extends ConsumerState<KioskResultsScreen> {
  AttemptCollection? _attempt;
  QuizCollection? _quiz;
  bool _loading = true;
  bool _showReview = false;

  @override
  void initState() {
    super.initState();
    _loadResults();
  }

  Future<void> _loadResults() async {
    final attemptRepo = ref.read(attemptRepositoryProvider);
    final quizRepo = ref.read(quizRepositoryProvider);

    final attemptResult = await attemptRepo.getByUuid(widget.attemptUuid);

    attemptResult.fold(
      (failure) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Failed to load results: ${failure.message}')),
          );
        }
      },
      (attempt) async {
        if (attempt == null) {
          if (mounted) context.go('/kiosk/entry');
          return;
        }

        final quizResult = await quizRepo.getByUuid(attempt.quizUuid);
        quizResult.fold(
          (failure) {},
          (quiz) {
            if (mounted) {
              setState(() {
                _attempt = attempt;
                _quiz = quiz;
                _loading = false;
              });
            }
          },
        );
      },
    );
  }

  String _formatDuration(int? seconds) {
    if (seconds == null || seconds <= 0) return '< 1 min';
    final m = seconds ~/ 60;
    final s = seconds % 60;
    if (m == 0) return '${s}s';
    return '${m}m ${s}s';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    if (_loading || _attempt == null || _quiz == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final maxPoints = _attempt!.maxPoints > 0 ? _attempt!.maxPoints : 1;
    final percent = ((_attempt!.scorePoints / maxPoints) * 100).round();
    final passed = percent >= _quiz!.passingScorePercent;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) context.go('/kiosk/entry');
      },
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: const Text('Assessment Results'),
          actions: [
            TextButton.icon(
              icon: const Icon(Icons.home),
              label: const Text('Done'),
              onPressed: () => context.go('/kiosk/entry'),
            ),
          ],
        ),
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 680),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(AppSpacing.space24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Result Header Card
                    Container(
                      padding: const EdgeInsets.all(AppSpacing.space24),
                      decoration: BoxDecoration(
                        color: passed
                            ? Colors.green.shade50
                            : Colors.red.shade50,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: passed
                              ? Colors.green.shade600
                              : Colors.red.shade400,
                          width: 2,
                        ),
                      ),
                      child: Column(
                        children: [
                          Icon(
                            passed
                                ? Icons.check_circle_outline
                                : Icons.cancel_outlined,
                            size: 64,
                            color: passed
                                ? Colors.green.shade700
                                : Colors.red.shade700,
                          ),
                          const SizedBox(height: AppSpacing.space12),
                          Text(
                            passed ? 'Congratulations!' : 'Keep Practicing!',
                            style: theme.textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: passed
                                  ? Colors.green.shade900
                                  : Colors.red.shade900,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.space4),
                          Text(
                            passed
                                ? 'You have successfully passed this assessment.'
                                : 'You did not meet the passing score this time.',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: passed
                                  ? Colors.green.shade800
                                  : Colors.red.shade800,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.space16),
                          // Big score badge
                          Text(
                            '$percent%',
                            style: theme.textTheme.displayMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: passed
                                  ? Colors.green.shade900
                                  : Colors.red.shade900,
                            ),
                          ),
                          Text(
                            '${_attempt!.scorePoints} of ${_attempt!.maxPoints} points',
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: AppSpacing.space24),

                    // Metrics Grid
                    Row(
                      children: [
                        Expanded(
                          child: _buildMetricTile(
                            context: context,
                            icon: Icons.person_outline,
                            label: 'Student',
                            value: _attempt!.studentName,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.space12),
                        Expanded(
                          child: _buildMetricTile(
                            context: context,
                            icon: Icons.timer_outlined,
                            label: 'Time Taken',
                            value: _formatDuration(_attempt!.durationSeconds),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.space12),
                        Expanded(
                          child: _buildMetricTile(
                            context: context,
                            icon: Icons.flag_outlined,
                            label: 'Required',
                            value: '${_quiz!.passingScorePercent}%',
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: AppSpacing.space24),

                    // Review Section (if allowed by quiz author)
                    if (_quiz!.allowReview) ...[
                      OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size.fromHeight(52),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () =>
                            setState(() => _showReview = !_showReview),
                        icon: Icon(_showReview
                            ? Icons.expand_less
                            : Icons.visibility),
                        label: Text(
                          _showReview
                              ? 'Hide Question Review'
                              : 'Review Your Answers',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      if (_showReview) ...[
                        const SizedBox(height: AppSpacing.space16),
                        ..._buildQuestionReviewList(context),
                      ],
                    ],

                    const SizedBox(height: AppSpacing.space32),

                    // Return Button
                    FilledButton.icon(
                      style: FilledButton.styleFrom(
                        minimumSize: const Size.fromHeight(
                            AppSpacing.kioskMinTouchTarget),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () => context.go('/kiosk/entry'),
                      icon: const Icon(Icons.check),
                      label: const Text(
                        'Finish & Return to Start',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMetricTile({
    required BuildContext context,
    required IconData icon,
    required String label,
    required String value,
  }) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.space12),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: colorScheme.outline),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  label,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colorScheme.outline,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  List<Widget> _buildQuestionReviewList(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final questions = _quiz!.questions;
    final answers = _attempt!.answers;

    return questions.asMap().entries.map((entry) {
      final index = entry.key;
      final q = entry.value;
      final a = answers
          .where((ans) => ans.questionUuid == q.uuid)
          .firstOrNull;

      final isCorrect = a?.isCorrect ?? false;
      final pointsAwarded = a?.pointsAwarded ?? 0;

      return Container(
        margin: const EdgeInsets.only(bottom: AppSpacing.space12),
        padding: const EdgeInsets.all(AppSpacing.space16),
        decoration: BoxDecoration(
          color: colorScheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isCorrect ? Colors.green.shade400 : Colors.red.shade300,
            width: 1.5,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Text(
                      'Q${index + 1}',
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 8),
                    QuestionTypeBadge(type: q.type, compact: true),
                  ],
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: isCorrect
                        ? Colors.green.shade100
                        : Colors.red.shade100,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        isCorrect ? Icons.check : Icons.close,
                        size: 14,
                        color: isCorrect
                            ? Colors.green.shade800
                            : Colors.red.shade800,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '$pointsAwarded / ${q.points} pts',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: isCorrect
                              ? Colors.green.shade900
                              : Colors.red.shade900,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: AppSpacing.space8),

            // Question body
            Text(
              q.bodyText,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: AppSpacing.space8),

            // Feedback if available
            if (isCorrect && q.feedbackCorrect != null && q.feedbackCorrect!.isNotEmpty)
              Container(
                margin: const EdgeInsets.only(top: 4),
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.green.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  'Feedback: ${q.feedbackCorrect}',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.green.shade900,
                  ),
                ),
              ),

            if (!isCorrect && q.feedbackIncorrect != null && q.feedbackIncorrect!.isNotEmpty)
              Container(
                margin: const EdgeInsets.only(top: 4),
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.red.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  'Feedback: ${q.feedbackIncorrect}',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.red.shade900,
                  ),
                ),
              ),
          ],
        ),
      );
    }).toList();
  }
}
