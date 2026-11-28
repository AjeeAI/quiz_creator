import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:quiz_creator/core/constants/app_spacing.dart';
import 'package:quiz_creator/data/isar/collections/attempt_collection.dart';
import 'package:quiz_creator/data/isar/collections/quiz_collection.dart';
import 'package:quiz_creator/presentation/providers/app_providers.dart';
import 'package:quiz_creator/presentation/widgets/question_type_badge.dart';

/// Author Reports & Grading Analytics Screen.
/// Provides teachers with:
/// - Summary metrics (total attempts, average score, pass rate, score range)
/// - Per-student attempt records
/// - Detailed question-by-question student answer inspection
/// - Offline CSV export via system share sheet
/// - Data management (clearing attempts per quiz).
class ReportsScreen extends ConsumerStatefulWidget {
  const ReportsScreen({super.key});

  @override
  ConsumerState<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends ConsumerState<ReportsScreen> {
  String? _selectedQuizUuid;
  List<AttemptCollection> _attempts = [];
  bool _loadingAttempts = false;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
  }

  Future<void> _loadAttemptsForQuiz(String quizUuid) async {
    setState(() {
      _selectedQuizUuid = quizUuid;
      _loadingAttempts = true;
    });

    final attemptRepo = ref.read(attemptRepositoryProvider);
    final result = await attemptRepo.getAttemptsForQuiz(quizUuid);

    if (mounted) {
      result.fold(
        (failure) {
          setState(() => _loadingAttempts = false);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Failed to load attempts: ${failure.message}')),
          );
        },
        (attempts) {
          setState(() {
            _attempts = attempts..sort((a, b) => b.startedAt.compareTo(a.startedAt));
            _loadingAttempts = false;
          });
        },
      );
    }
  }

  Future<void> _exportCsv(QuizCollection quiz) async {
    if (_attempts.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No attempts to export for this quiz.')),
      );
      return;
    }

    final buffer = StringBuffer();
    // CSV Header
    buffer.writeln(
        'Student Name,Status,Score,Max Points,Percentage,Passed,Started At,Submitted At,Duration (Seconds)');

    for (final a in _attempts) {
      final max = a.maxPoints > 0 ? a.maxPoints : 1;
      final pct = ((a.scorePoints / max) * 100).round();
      final passed = pct >= quiz.passingScorePercent;
      final started = DateTime.fromMillisecondsSinceEpoch(a.startedAt).toIso8601String();
      final submitted = a.submittedAt != null
          ? DateTime.fromMillisecondsSinceEpoch(a.submittedAt!).toIso8601String()
          : '';

      buffer.writeln(
        '"${a.studentName.replaceAll('"', '""')}",'
        '${a.status},'
        '${a.scorePoints},'
        '${a.maxPoints},'
        '$pct%,'
        '${passed ? 'PASS' : 'FAIL'},'
        '$started,'
        '$submitted,'
        '${a.durationSeconds ?? 0}',
      );
    }

    try {
      final tempDir = await getTemporaryDirectory();
      final safeTitle = quiz.title.replaceAll(RegExp(r'[^\w\s]+'), '_').trim();
      final file = File('${tempDir.path}/${safeTitle}_results.csv');
      await file.writeAsString(buffer.toString());

      await Share.shareXFiles(
        [XFile(file.path)],
        subject: 'Results: ${quiz.title}',
        text: 'Assessment results export for ${quiz.title}',
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to export CSV: $e')),
        );
      }
    }
  }

  Future<void> _clearAllAttempts(QuizCollection quiz) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Clear All Attempts?'),
          content: Text(
            'Are you sure you want to delete all ${_attempts.length} attempts for "${quiz.title}"? '
            'This action cannot be undone.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.error,
              ),
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Delete All'),
            ),
          ],
        );
      },
    );

    if (confirm == true) {
      final attemptRepo = ref.read(attemptRepositoryProvider);
      final result = await attemptRepo.deleteAllForQuiz(quiz.uuid);

      result.fold(
        (failure) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Failed to clear: ${failure.message}')),
            );
          }
        },
        (_) {
          if (mounted) {
            setState(() => _attempts.clear());
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('All attempts cleared.')),
            );
          }
        },
      );
    }
  }

  void _showAttemptDetail(AttemptCollection attempt, QuizCollection quiz) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        final theme = Theme.of(context);
        final colorScheme = theme.colorScheme;
        final max = attempt.maxPoints > 0 ? attempt.maxPoints : 1;
        final pct = ((attempt.scorePoints / max) * 100).round();
        final passed = pct >= quiz.passingScorePercent;

        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.75,
          maxChildSize: 0.95,
          builder: (context, scrollController) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.space16),
                child: ListView(
                  controller: scrollController,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                attempt.studentName,
                                style: theme.textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                'Attempt Record • Status: ${attempt.status}',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: colorScheme.outline,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: passed
                                ? Colors.green.shade100
                                : Colors.red.shade100,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            '$pct% • ${passed ? 'PASSED' : 'FAILED'}',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: passed
                                  ? Colors.green.shade900
                                  : Colors.red.shade900,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.space16),
                    const Divider(),
                    const SizedBox(height: AppSpacing.space8),
                    Text(
                      'Question Breakdown (${quiz.questions.length})',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.space12),

                    ...quiz.questions.asMap().entries.map((entry) {
                      final i = entry.key;
                      final q = entry.value;
                      final a = attempt.answers
                          .where((ans) => ans.questionUuid == q.uuid)
                          .firstOrNull;

                      final isCorrect = a?.isCorrect ?? false;
                      final points = a?.pointsAwarded ?? 0;

                      return Container(
                        margin: const EdgeInsets.only(bottom: AppSpacing.space12),
                        padding: const EdgeInsets.all(AppSpacing.space12),
                        decoration: BoxDecoration(
                          color: colorScheme.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: isCorrect
                                ? Colors.green.shade400
                                : Colors.red.shade300,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Text('Q${i + 1}',
                                        style: const TextStyle(
                                            fontWeight: FontWeight.bold)),
                                    const SizedBox(width: 8),
                                    QuestionTypeBadge(type: q.type, compact: true),
                                  ],
                                ),
                                Text(
                                  '$points / ${q.points} pts',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: isCorrect
                                        ? Colors.green.shade800
                                        : Colors.red.shade800,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              q.bodyText,
                              style: const TextStyle(fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                      );
                    }),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final quizzesAsync = ref.watch(quizListStreamProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Reports & Analytics'),
      ),
      body: quizzesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Error loading quizzes: $err')),
        data: (quizzes) {
          if (quizzes.isEmpty) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.assessment_outlined,
                      size: 64, color: colorScheme.outline),
                  const SizedBox(height: AppSpacing.space16),
                  Text(
                    'No Quizzes Created Yet',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.space4),
                  const Text('Create quizzes in the library to track student performance.'),
                ],
              ),
            );
          }

          // Auto-select first quiz if not set
          if (_selectedQuizUuid == null && quizzes.isNotEmpty) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              _loadAttemptsForQuiz(quizzes.first.uuid);
            });
          }

          final activeQuiz = quizzes
              .where((q) => q.uuid == _selectedQuizUuid)
              .firstOrNull;

          final submittedAttempts =
              _attempts.where((a) => a.status == 'submitted').toList();

          // Calculate Analytics
          final totalAttempts = _attempts.length;
          final passCount = activeQuiz != null
              ? submittedAttempts.where((a) {
                  final max = a.maxPoints > 0 ? a.maxPoints : 1;
                  return ((a.scorePoints / max) * 100).round() >=
                      activeQuiz.passingScorePercent;
                }).length
              : 0;

          final passRate = submittedAttempts.isNotEmpty
              ? ((passCount / submittedAttempts.length) * 100).round()
              : 0;

          final avgScore = submittedAttempts.isNotEmpty
              ? (submittedAttempts.fold<int>(
                          0,
                          (sum, a) =>
                              sum +
                              ((a.scorePoints / (a.maxPoints > 0 ? a.maxPoints : 1)) *
                                      100)
                                  .round()) /
                      submittedAttempts.length)
                  .round()
              : 0;

          final filteredAttempts = _attempts.where((a) {
            if (_searchQuery.isEmpty) return true;
            return a.studentName
                .toLowerCase()
                .contains(_searchQuery.toLowerCase());
          }).toList();

          return SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.space16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Quiz Selector Bar
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        key: ValueKey(_selectedQuizUuid),
                        isExpanded: true,
                        initialValue: _selectedQuizUuid,
                        decoration: const InputDecoration(
                          labelText: 'Select Quiz',
                          border: OutlineInputBorder(),
                          contentPadding:
                              EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        ),
                        items: quizzes.map((q) {
                          return DropdownMenuItem(
                            value: q.uuid,
                            child: Text(
                              '${q.title} (${q.questions.length} Qs)',
                              overflow: TextOverflow.ellipsis,
                            ),
                          );
                        }).toList(),
                        onChanged: (val) {
                          if (val != null) _loadAttemptsForQuiz(val);
                        },
                      ),
                    ),
                    const SizedBox(width: AppSpacing.space12),
                    if (activeQuiz != null) ...[
                      FilledButton.icon(
                        style: FilledButton.styleFrom(
                          minimumSize: const Size(120, 48),
                        ),
                        onPressed: _attempts.isNotEmpty
                            ? () => _exportCsv(activeQuiz)
                            : null,
                        icon: const Icon(Icons.download),
                        label: const Text('Export CSV'),
                      ),
                      const SizedBox(width: AppSpacing.space8),
                      IconButton.outlined(
                        icon: Icon(Icons.delete_sweep, color: colorScheme.error),
                        tooltip: 'Clear All Attempts',
                        onPressed: _attempts.isNotEmpty
                            ? () => _clearAllAttempts(activeQuiz)
                            : null,
                      ),
                    ],
                  ],
                ),

                const SizedBox(height: AppSpacing.space16),

                // Metrics Overview Cards
                Row(
                  children: [
                    Expanded(
                      child: _buildKpiCard(
                        context,
                        title: 'Total Attempts',
                        value: '$totalAttempts',
                        icon: Icons.people_outline,
                        color: Colors.blue,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.space12),
                    Expanded(
                      child: _buildKpiCard(
                        context,
                        title: 'Average Score',
                        value: '$avgScore%',
                        icon: Icons.score_outlined,
                        color: Colors.purple,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.space12),
                    Expanded(
                      child: _buildKpiCard(
                        context,
                        title: 'Pass Rate',
                        value: '$passRate%',
                        icon: Icons.check_circle_outline,
                        color: passRate >= 60 ? Colors.green : Colors.orange,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: AppSpacing.space24),

                // Search Filter Field
                TextField(
                  decoration: InputDecoration(
                    hintText: 'Search by student name...',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                  ),
                  onChanged: (val) => setState(() => _searchQuery = val.trim()),
                ),

                const SizedBox(height: AppSpacing.space16),

                // Attempts List Header
                Text(
                  'Student Attempts (${filteredAttempts.length})',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: AppSpacing.space8),

                if (_loadingAttempts)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.all(AppSpacing.space24),
                      child: CircularProgressIndicator(),
                    ),
                  )
                else if (filteredAttempts.isEmpty)
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.space32),
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainerLowest,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: colorScheme.outlineVariant),
                    ),
                    child: Center(
                      child: Text(
                        _searchQuery.isNotEmpty
                            ? 'No students matching "$_searchQuery".'
                            : 'No student attempts recorded for this quiz yet.',
                        style: TextStyle(color: colorScheme.outline),
                      ),
                    ),
                  )
                else
                  ...filteredAttempts.map((attempt) {
                    final max = attempt.maxPoints > 0 ? attempt.maxPoints : 1;
                    final pct = ((attempt.scorePoints / max) * 100).round();
                    final passed = activeQuiz != null &&
                        pct >= activeQuiz.passingScorePercent;
                    final dateStr = DateTime.fromMillisecondsSinceEpoch(
                            attempt.startedAt)
                        .toString()
                        .substring(0, 16);

                    return Card(
                      margin: const EdgeInsets.only(bottom: AppSpacing.space8),
                      child: ListTile(
                        onTap: activeQuiz != null
                            ? () => _showAttemptDetail(attempt, activeQuiz)
                            : null,
                        leading: CircleAvatar(
                          backgroundColor: attempt.status == 'submitted'
                              ? (passed
                                  ? Colors.green.shade100
                                  : Colors.red.shade100)
                              : Colors.amber.shade100,
                          child: Icon(
                            attempt.status == 'submitted'
                                ? (passed ? Icons.check : Icons.close)
                                : Icons.timelapse,
                            color: attempt.status == 'submitted'
                                ? (passed
                                    ? Colors.green.shade800
                                    : Colors.red.shade800)
                                : Colors.amber.shade900,
                          ),
                        ),
                        title: Text(
                          attempt.studentName,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(
                          '$dateStr • Duration: ${attempt.durationSeconds != null ? '${(attempt.durationSeconds! / 60).round()} min' : 'In Progress'}',
                          style: TextStyle(
                            fontSize: 12,
                            color: colorScheme.outline,
                          ),
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  '${attempt.scorePoints} / ${attempt.maxPoints}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                ),
                                Text(
                                  '$pct% • ${attempt.status == 'submitted' ? (passed ? 'PASSED' : 'FAILED') : 'IN PROGRESS'}',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                    color: attempt.status == 'submitted'
                                        ? (passed
                                            ? Colors.green.shade800
                                            : Colors.red.shade800)
                                        : Colors.amber.shade900,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(width: 8),
                            const Icon(Icons.chevron_right, size: 20),
                          ],
                        ),
                      ),
                    );
                  }),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildKpiCard(
    BuildContext context, {
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.space16),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: theme.textTheme.labelMedium?.copyWith(
                  color: colorScheme.outline,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              Icon(icon, size: 20, color: color),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
