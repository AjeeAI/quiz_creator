import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:quiz_creator/core/constants/app_spacing.dart';
import 'package:quiz_creator/data/isar/collections/attempt_collection.dart';
import 'package:quiz_creator/data/isar/collections/quiz_collection.dart';
import 'package:quiz_creator/presentation/providers/app_providers.dart';

/// Student / Kiosk Mode Entry Screen.
/// Provides a distraction-free, touch-friendly kiosk UI for students to:
/// 1. Enter their name
/// 2. Pick a published ("ready") assessment
/// 3. Resume an in-progress attempt or start a fresh one.
class KioskEntryScreen extends ConsumerStatefulWidget {
  const KioskEntryScreen({super.key});

  @override
  ConsumerState<KioskEntryScreen> createState() => _KioskEntryScreenState();
}

class _KioskEntryScreenState extends ConsumerState<KioskEntryScreen> {
  final _nameController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  String? _selectedQuizUuid;
  AttemptCollection? _existingAttempt;
  bool _starting = false;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _checkExistingAttempt() async {
    final name = _nameController.text.trim();
    final quizUuid = _selectedQuizUuid;

    if (name.isEmpty || quizUuid == null) {
      if (_existingAttempt != null) {
        setState(() => _existingAttempt = null);
      }
      return;
    }

    final attemptRepo = ref.read(attemptRepositoryProvider);
    final result = await attemptRepo.findInProgress(
      quizUuid: quizUuid,
      studentName: name,
    );

    if (mounted) {
      result.fold(
        (_) => setState(() => _existingAttempt = null),
        (attempt) => setState(() => _existingAttempt = attempt),
      );
    }
  }

  Future<void> _startOrResumeAssessment(QuizCollection quiz, {bool resume = false}) async {
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter your name to begin.')),
      );
      return;
    }

    if (resume && _existingAttempt != null) {
      context.go('/kiosk/player/${_existingAttempt!.uuid}');
      return;
    }

    setState(() => _starting = true);
    final startAttempt = ref.read(startAttemptProvider);
    final result = await startAttempt(quiz: quiz, studentName: name);

    if (mounted) {
      setState(() => _starting = false);
      result.fold(
        (failure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Failed to start assessment: ${failure.message}')),
          );
        },
        (attempt) {
          context.go('/kiosk/player/${attempt.uuid}');
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final quizzesAsync = ref.watch(quizListStreamProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Assessment Entry'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          tooltip: 'Back to Mode Selection',
          onPressed: () => context.go('/'),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.space24),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Title Banner
                    Container(
                      padding: const EdgeInsets.all(AppSpacing.space16),
                      decoration: BoxDecoration(
                        color: colorScheme.primaryContainer.withValues(alpha: 0.3),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: colorScheme.primary.withValues(alpha: 0.2)),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.school, size: 36, color: colorScheme.primary),
                          const SizedBox(width: AppSpacing.space16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Ready to Test Your Knowledge?',
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  'Enter your full name and choose an assessment to begin.',
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: colorScheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: AppSpacing.space24),

                    // Name Input
                    Text(
                      'Student Name',
                      style: theme.textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.space8),
                    TextFormField(
                      controller: _nameController,
                      textCapitalization: TextCapitalization.words,
                      decoration: InputDecoration(
                        hintText: 'e.g. John Doe',
                        prefixIcon: const Icon(Icons.person),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        filled: true,
                        fillColor: colorScheme.surfaceContainerLow,
                      ),
                      style: theme.textTheme.bodyLarge,
                      validator: (value) {
                        if (value == null || value.trim().length < 2) {
                          return 'Please enter your name (at least 2 characters).';
                        }
                        return null;
                      },
                      onChanged: (_) => _checkExistingAttempt(),
                    ),

                    const SizedBox(height: AppSpacing.space24),

                    // Quiz Picker
                    Text(
                      'Select an Assessment',
                      style: theme.textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.space8),

                    quizzesAsync.when(
                      loading: () => const Center(
                        child: Padding(
                          padding: EdgeInsets.all(AppSpacing.space32),
                          child: CircularProgressIndicator(),
                        ),
                      ),
                      error: (err, _) => Center(
                        child: Text(
                          'Error loading assessments: $err',
                          style: TextStyle(color: colorScheme.error),
                        ),
                      ),
                      data: (quizzes) {
                        final readyQuizzes = quizzes
                            .where((q) => q.status == 'ready' && q.questions.isNotEmpty)
                            .toList();

                        if (readyQuizzes.isEmpty) {
                          return Container(
                            padding: const EdgeInsets.all(AppSpacing.space24),
                            decoration: BoxDecoration(
                              color: colorScheme.surfaceContainerHighest,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Column(
                              children: [
                                Icon(Icons.quiz_outlined,
                                    size: 48, color: colorScheme.outline),
                                const SizedBox(height: AppSpacing.space12),
                                Text(
                                  'No Published Quizzes Found',
                                  style: theme.textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: AppSpacing.space4),
                                Text(
                                  'Ask your teacher to mark quizzes as "Ready" in Author Mode.',
                                  textAlign: TextAlign.center,
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: colorScheme.outline,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }

                        return Column(
                          children: readyQuizzes.map((quiz) {
                            final isSelected = _selectedQuizUuid == quiz.uuid;
                            final timeText = quiz.timeLimitSeconds != null
                                ? '${(quiz.timeLimitSeconds! / 60).round()} min'
                                : 'No time limit';

                            return Padding(
                              padding: const EdgeInsets.only(bottom: AppSpacing.space8),
                              child: InkWell(
                                onTap: () {
                                  setState(() => _selectedQuizUuid = quiz.uuid);
                                  _checkExistingAttempt();
                                },
                                borderRadius: BorderRadius.circular(12),
                                child: Container(
                                  padding: const EdgeInsets.all(AppSpacing.space16),
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? colorScheme.primaryContainer.withValues(alpha: 0.3)
                                        : colorScheme.surfaceContainerLow,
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
                                        isSelected
                                            ? Icons.radio_button_checked
                                            : Icons.radio_button_unchecked,
                                        color: isSelected
                                            ? colorScheme.primary
                                            : colorScheme.outline,
                                      ),
                                      const SizedBox(width: AppSpacing.space16),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              quiz.title,
                                              style: theme.textTheme.titleMedium?.copyWith(
                                                fontWeight: FontWeight.bold,
                                                color: isSelected
                                                    ? colorScheme.primary
                                                    : colorScheme.onSurface,
                                              ),
                                            ),
                                            const SizedBox(height: 4),
                                            Row(
                                              children: [
                                                Icon(Icons.help_outline,
                                                    size: 14, color: colorScheme.outline),
                                                const SizedBox(width: 4),
                                                Text(
                                                  '${quiz.questions.length} questions',
                                                  style: theme.textTheme.labelSmall?.copyWith(
                                                    color: colorScheme.outline,
                                                  ),
                                                ),
                                                const SizedBox(width: 12),
                                                Icon(Icons.timer_outlined,
                                                    size: 14, color: colorScheme.outline),
                                                const SizedBox(width: 4),
                                                Text(
                                                  timeText,
                                                  style: theme.textTheme.labelSmall?.copyWith(
                                                    color: colorScheme.outline,
                                                  ),
                                                ),
                                                const SizedBox(width: 12),
                                                Icon(Icons.grade_outlined,
                                                    size: 14, color: colorScheme.outline),
                                                const SizedBox(width: 4),
                                                Text(
                                                  'Pass: ${quiz.passingScorePercent}%',
                                                  style: theme.textTheme.labelSmall?.copyWith(
                                                    color: colorScheme.outline,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        );
                      },
                    ),

                    // Resume prompt banner if in-progress attempt found
                    if (_existingAttempt != null) ...[
                      const SizedBox(height: AppSpacing.space16),
                      Container(
                        padding: const EdgeInsets.all(AppSpacing.space16),
                        decoration: BoxDecoration(
                          color: Colors.amber.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.amber.shade700),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.history, color: Colors.amber.shade800),
                                const SizedBox(width: AppSpacing.space8),
                                Text(
                                  'In-Progress Attempt Found',
                                  style: theme.textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.amber.shade900,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: AppSpacing.space4),
                            Text(
                              'You have an unfinished assessment for this quiz. You can resume right where you left off!',
                              style: theme.textTheme.bodySmall,
                            ),
                            const SizedBox(height: AppSpacing.space12),
                            Row(
                              children: [
                                Expanded(
                                  child: FilledButton.tonal(
                                    style: FilledButton.styleFrom(
                                      minimumSize: const Size.fromHeight(48),
                                    ),
                                    onPressed: () {
                                      quizzesAsync.whenData((quizzes) {
                                        final quiz = quizzes.firstWhere(
                                            (q) => q.uuid == _selectedQuizUuid);
                                        _startOrResumeAssessment(quiz, resume: false);
                                      });
                                    },
                                    child: const Text('Start Fresh'),
                                  ),
                                ),
                                const SizedBox(width: AppSpacing.space12),
                                Expanded(
                                  child: FilledButton(
                                    style: FilledButton.styleFrom(
                                      minimumSize: const Size.fromHeight(48),
                                      backgroundColor: Colors.amber.shade800,
                                      foregroundColor: Colors.white,
                                    ),
                                    onPressed: () {
                                      quizzesAsync.whenData((quizzes) {
                                        final quiz = quizzes.firstWhere(
                                            (q) => q.uuid == _selectedQuizUuid);
                                        _startOrResumeAssessment(quiz, resume: true);
                                      });
                                    },
                                    child: const Text('Resume Quiz'),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],

                    const SizedBox(height: AppSpacing.space32),

                    // Primary Start Button
                    if (_existingAttempt == null)
                      FilledButton.icon(
                        style: FilledButton.styleFrom(
                          minimumSize: const Size.fromHeight(AppSpacing.kioskMinTouchTarget),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: _starting || _selectedQuizUuid == null
                            ? null
                            : () {
                                if (_formKey.currentState?.validate() ?? false) {
                                  quizzesAsync.whenData((quizzes) {
                                    final quiz = quizzes.firstWhere(
                                        (q) => q.uuid == _selectedQuizUuid);
                                    _startOrResumeAssessment(quiz);
                                  });
                                }
                              },
                        icon: _starting
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Icon(Icons.play_arrow),
                        label: Text(
                          _starting ? 'Starting...' : 'Begin Assessment',
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: Colors.white,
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
}
