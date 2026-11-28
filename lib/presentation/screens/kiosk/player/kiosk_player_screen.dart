import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:just_audio/just_audio.dart';
import 'package:wakelock_plus/wakelock_plus.dart';
import 'package:quiz_creator/core/constants/app_spacing.dart';
import 'package:quiz_creator/data/isar/collections/attempt_collection.dart';
import 'package:quiz_creator/data/isar/collections/quiz_collection.dart';
import 'package:quiz_creator/presentation/providers/app_providers.dart';
import 'canvas/hotspot_player_canvas.dart';
import 'canvas/matching_player_canvas.dart';
import 'canvas/mcq_player_canvas.dart';
import 'canvas/sequence_player_canvas.dart';

/// Full-screen Student Assessment Player.
/// Features:
/// - Screen wakelock during quiz session
/// - Back navigation interception with exit confirmation
/// - Countdown timer with auto-submit on expiry
/// - Immediate answer persistence to Isar (zero debounce)
/// - Audio prompt playback and media display
/// - Submitting assessment with answer completeness verification.
class KioskPlayerScreen extends ConsumerStatefulWidget {
  const KioskPlayerScreen({super.key, required this.attemptUuid});

  final String attemptUuid;

  @override
  ConsumerState<KioskPlayerScreen> createState() => _KioskPlayerScreenState();
}

class _KioskPlayerScreenState extends ConsumerState<KioskPlayerScreen> {
  AttemptCollection? _attempt;
  QuizCollection? _quiz;
  bool _loading = true;
  int _currentIndex = 0;

  Timer? _countdownTimer;
  int _remainingSeconds = 0;
  bool _submitting = false;

  AudioPlayer? _audioPlayer;
  bool _isPlayingAudio = false;

  @override
  void initState() {
    super.initState();
    WakelockPlus.enable();
    _loadAttemptAndQuiz();
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    _audioPlayer?.dispose();
    WakelockPlus.disable();
    super.dispose();
  }

  Future<void> _loadAttemptAndQuiz() async {
    final attemptRepo = ref.read(attemptRepositoryProvider);
    final quizRepo = ref.read(quizRepositoryProvider);

    final attemptResult = await attemptRepo.getByUuid(widget.attemptUuid);

    attemptResult.fold(
      (failure) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Failed to load attempt: ${failure.message}')),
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
          (failure) {
            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Failed to load quiz: ${failure.message}')),
              );
            }
          },
          (quiz) {
            if (quiz == null) {
              if (mounted) context.go('/kiosk/entry');
              return;
            }

            if (mounted) {
              setState(() {
                _attempt = attempt;
                _quiz = quiz;
                _loading = false;
              });
              _initTimer();
            }
          },
        );
      },
    );
  }

  void _initTimer() {
    if (_quiz?.timeLimitSeconds == null || _attempt == null) return;

    final elapsedSeconds =
        ((DateTime.now().millisecondsSinceEpoch - _attempt!.startedAt) / 1000)
            .round();
    _remainingSeconds = _quiz!.timeLimitSeconds! - elapsedSeconds;

    if (_remainingSeconds <= 0) {
      _submitAssessment(autoSubmitted: true);
      return;
    }

    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds <= 1) {
        timer.cancel();
        _submitAssessment(autoSubmitted: true);
      } else {
        if (mounted) {
          setState(() {
            _remainingSeconds--;
          });
        }
      }
    });
  }

  String _formatTime(int totalSeconds) {
    if (totalSeconds < 0) totalSeconds = 0;
    final minutes = totalSeconds ~/ 60;
    final seconds = totalSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  StudentAnswerEmbedded _getOrCreateAnswer(String questionUuid) {
    final existing = _attempt?.answers
        .where((a) => a.questionUuid == questionUuid)
        .firstOrNull;
    if (existing != null) return existing;
    return StudentAnswerEmbedded.empty(questionUuid);
  }

  Future<void> _onAnswerChanged(StudentAnswerEmbedded answer) async {
    if (_attempt == null) return;

    // Update in-memory state
    final index =
        _attempt!.answers.indexWhere((a) => a.questionUuid == answer.questionUuid);
    if (index >= 0) {
      _attempt!.answers[index] = answer;
    } else {
      _attempt!.answers.add(answer);
    }
    setState(() {});

    // Save immediately to Isar (student mode guarantee)
    final saveAnswer = ref.read(saveAnswerProvider);
    await saveAnswer(attempt: _attempt!, answer: answer);
  }

  Future<void> _playPromptAudio(String localPath) async {
    try {
      _audioPlayer ??= AudioPlayer();

      if (_isPlayingAudio) {
        await _audioPlayer!.pause();
        setState(() => _isPlayingAudio = false);
      } else {
        await _audioPlayer!.setFilePath(localPath);
        setState(() => _isPlayingAudio = true);
        await _audioPlayer!.play();
        if (mounted) setState(() => _isPlayingAudio = false);
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not play audio prompt.')),
        );
      }
    }
  }

  bool _isQuestionAnswered(QuestionEmbedded question) {
    final answer = _attempt?.answers
        .where((a) => a.questionUuid == question.uuid)
        .firstOrNull;
    if (answer == null) return false;

    switch (question.type) {
      case 'mcq':
        return answer.selectedOptionUuids.isNotEmpty;
      case 'matching':
        return answer.matchedPairJson.isNotEmpty;
      case 'hotspot':
        return answer.tapXPercent != null && answer.tapYPercent != null;
      case 'sequence':
        return answer.orderedItemUuids.isNotEmpty;
      default:
        return false;
    }
  }

  Future<void> _confirmExit() async {
    final shouldExit = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Exit Assessment?'),
          content: const Text(
            'Your current answers are saved. However, if this quiz has a time limit, '
            'the clock will continue running until submitted.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Continue Quiz'),
            ),
            FilledButton.tonal(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Exit to Menu'),
            ),
          ],
        );
      },
    );

    if (shouldExit == true && mounted) {
      context.go('/kiosk/entry');
    }
  }

  Future<void> _submitAssessment({bool autoSubmitted = false}) async {
    if (_submitting || _attempt == null) return;

    if (!autoSubmitted) {
      final total = _quiz?.questions.length ?? 0;
      final answeredCount = _quiz?.questions.where(_isQuestionAnswered).length ?? 0;
      final hasUnanswered = answeredCount < total;

      final confirm = await showDialog<bool>(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text('Submit Assessment?'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('You have answered $answeredCount of $total questions.'),
                if (hasUnanswered) ...[
                  const SizedBox(height: AppSpacing.space12),
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.space8),
                    decoration: BoxDecoration(
                      color: Colors.amber.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.amber),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.warning_amber, color: Colors.amber, size: 20),
                        const SizedBox(width: AppSpacing.space8),
                        Expanded(
                          child: Text(
                            'You have ${total - answeredCount} unanswered questions!',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: AppSpacing.space12),
                const Text('Once submitted, you will receive your score immediately.'),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: const Text('Review Answers'),
              ),
              FilledButton(
                onPressed: () => Navigator.of(context).pop(true),
                child: const Text('Confirm Submit'),
              ),
            ],
          );
        },
      );

      if (confirm != true) return;
    }

    setState(() => _submitting = true);
    _countdownTimer?.cancel();

    final submitAttempt = ref.read(submitAttemptProvider);
    final result = await submitAttempt(
      attempt: _attempt!,
      quiz: _quiz!,
    );

    if (mounted) {
      result.fold(
        (failure) {
          setState(() => _submitting = false);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Failed to submit: ${failure.message}')),
          );
        },
        (submittedAttempt) {
          context.go('/kiosk/results/${submittedAttempt.uuid}');
        },
      );
    }
  }

  void _showQuestionJumpSheet() {
    final questions = _quiz?.questions ?? [];

    showModalBottomSheet<void>(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.space16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Question Navigator',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.space12),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: List.generate(questions.length, (i) {
                    final isCurrent = i == _currentIndex;
                    final isAnswered = _isQuestionAnswered(questions[i]);

                    return InkWell(
                      onTap: () {
                        setState(() => _currentIndex = i);
                        Navigator.of(context).pop();
                      },
                      borderRadius: BorderRadius.circular(8),
                      child: Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: isCurrent
                              ? Theme.of(context).colorScheme.primary
                              : (isAnswered
                                  ? Theme.of(context)
                                      .colorScheme
                                      .primaryContainer
                                      .withValues(alpha: 0.5)
                                  : Theme.of(context)
                                      .colorScheme
                                      .surfaceContainerHighest),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: isCurrent
                                ? Theme.of(context).colorScheme.primary
                                : Theme.of(context).colorScheme.outlineVariant,
                            width: isCurrent ? 2 : 1,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            '${i + 1}',
                            style: TextStyle(
                              color: isCurrent
                                  ? Colors.white
                                  : Theme.of(context).colorScheme.onSurface,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    if (_loading || _quiz == null || _attempt == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final questions = _quiz!.questions;
    final totalQuestions = questions.length;
    final currentQuestion =
        _currentIndex < totalQuestions ? questions[_currentIndex] : null;
    final currentAnswer = currentQuestion != null
        ? _getOrCreateAnswer(currentQuestion.uuid)
        : null;

    final progress =
        totalQuestions > 0 ? (_currentIndex + 1) / totalQuestions : 0.0;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _confirmExit();
      },
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          leading: IconButton(
            icon: const Icon(Icons.close),
            tooltip: 'Exit Assessment',
            onPressed: _confirmExit,
          ),
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _quiz!.title,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                'Student: ${_attempt!.studentName}',
                style: theme.textTheme.labelSmall?.copyWith(
                  color: colorScheme.outline,
                ),
              ),
            ],
          ),
          actions: [
            // Timer Badge
            if (_quiz!.timeLimitSeconds != null)
              Container(
                margin: const EdgeInsets.only(right: AppSpacing.space16),
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.space12,
                  vertical: AppSpacing.space4,
                ),
                decoration: BoxDecoration(
                  color: _remainingSeconds <= 60
                      ? Colors.red.shade100
                      : colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: _remainingSeconds <= 60
                        ? Colors.red.shade700
                        : colorScheme.outlineVariant,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.timer_outlined,
                      size: 16,
                      color: _remainingSeconds <= 60
                          ? Colors.red.shade700
                          : colorScheme.onSurface,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      _formatTime(_remainingSeconds),
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: _remainingSeconds <= 60
                            ? Colors.red.shade700
                            : colorScheme.onSurface,
                      ),
                    ),
                  ],
                ),
              ),
          ],
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(4),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 4,
              backgroundColor: colorScheme.surfaceContainerHighest,
            ),
          ),
        ),
        body: SafeArea(
          child: currentQuestion == null
              ? const Center(child: Text('No questions available.'))
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSpacing.space16),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 720),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Question Header Row
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Question ${_currentIndex + 1} of $totalQuestions',
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: colorScheme.primary,
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: colorScheme.surfaceContainerHighest,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  '${currentQuestion.points} Point${currentQuestion.points > 1 ? 's' : ''}',
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: AppSpacing.space12),

                          // Question Body Text
                          Text(
                            currentQuestion.bodyText,
                            style: theme.textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),

                          const SizedBox(height: AppSpacing.space16),

                          // Prompt Media (Audio or Image)
                          if (currentQuestion.bodyMediaUuid != null)
                            FutureBuilder(
                              future: ref
                                  .read(mediaRepositoryProvider)
                                  .getByUuid(currentQuestion.bodyMediaUuid!),
                              builder: (context, snapshot) {
                                final asset = snapshot.data
                                    ?.fold((_) => null, (a) => a);
                                if (asset == null ||
                                    !File(asset.localPath).existsSync()) {
                                  return const SizedBox.shrink();
                                }

                                if (asset.mimeType.startsWith('audio/')) {
                                  return Padding(
                                    padding: const EdgeInsets.only(
                                        bottom: AppSpacing.space16),
                                    child: ActionChip(
                                      avatar: Icon(
                                        _isPlayingAudio
                                            ? Icons.pause
                                            : Icons.play_arrow,
                                        color: colorScheme.primary,
                                      ),
                                      label: Text(_isPlayingAudio
                                          ? 'Pause Audio Prompt'
                                          : 'Play Audio Prompt'),
                                      onPressed: () =>
                                          _playPromptAudio(asset.localPath),
                                    ),
                                  );
                                } else if (asset.mimeType.startsWith('image/') &&
                                    currentQuestion.type != 'hotspot') {
                                  return Padding(
                                    padding: const EdgeInsets.only(
                                        bottom: AppSpacing.space16),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(12),
                                      child: ConstrainedBox(
                                        constraints: const BoxConstraints(maxHeight: 240),
                                        child: Image.file(
                                          File(asset.localPath),
                                          fit: BoxFit.contain,
                                        ),
                                      ),
                                    ),
                                  );
                                }
                                return const SizedBox.shrink();
                              },
                            ),

                          // Active Player Canvas
                          if (currentAnswer != null) ...[
                            if (currentQuestion.type == 'mcq')
                              McqPlayerCanvas(
                                question: currentQuestion,
                                answer: currentAnswer,
                                onAnswerChanged: _onAnswerChanged,
                              )
                            else if (currentQuestion.type == 'matching')
                              MatchingPlayerCanvas(
                                question: currentQuestion,
                                answer: currentAnswer,
                                onAnswerChanged: _onAnswerChanged,
                              )
                            else if (currentQuestion.type == 'hotspot')
                              HotspotPlayerCanvas(
                                question: currentQuestion,
                                answer: currentAnswer,
                                onAnswerChanged: _onAnswerChanged,
                              )
                            else if (currentQuestion.type == 'sequence')
                              SequencePlayerCanvas(
                                question: currentQuestion,
                                answer: currentAnswer,
                                onAnswerChanged: _onAnswerChanged,
                              ),
                          ],

                          const SizedBox(height: 80), // Bottom bar padding
                        ],
                      ),
                    ),
                  ),
                ),
        ),
        bottomNavigationBar: BottomAppBar(
          height: 68,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Previous Button
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(100, 48),
                ),
                onPressed: _currentIndex > 0
                    ? () => setState(() => _currentIndex--)
                    : null,
                icon: const Icon(Icons.arrow_back),
                label: const Text('Back'),
              ),

              // Question Jump Button
              IconButton.filledTonal(
                icon: const Icon(Icons.grid_view),
                tooltip: 'All Questions',
                onPressed: _showQuestionJumpSheet,
              ),

              // Next or Submit Button
              if (_currentIndex < totalQuestions - 1)
                FilledButton.icon(
                  style: FilledButton.styleFrom(
                    minimumSize: const Size(100, 48),
                  ),
                  onPressed: () => setState(() => _currentIndex++),
                  icon: const Icon(Icons.arrow_forward),
                  label: const Text('Next'),
                )
              else
                FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.green.shade700,
                    foregroundColor: Colors.white,
                    minimumSize: const Size(120, 48),
                  ),
                  onPressed: _submitting ? null : () => _submitAssessment(),
                  icon: _submitting
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(Icons.check_circle_outline),
                  label: const Text('Submit'),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
