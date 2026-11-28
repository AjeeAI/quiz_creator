import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/utils/uuid_generator.dart';
import '../../../../data/isar/collections/quiz_collection.dart';
import '../../../providers/app_providers.dart';
import 'widgets/quiz_card.dart';
import 'widgets/create_quiz_dialog.dart';

/// Full Quiz Library screen:
/// - Displays reactive list of quizzes with card layout
/// - Create new quiz via FAB / Dialog
/// - Export .quiz archive and trigger share sheet
/// - Bulk import from JSON file
/// - Import .quiz archive
/// - Duplicate & delete actions
class QuizLibraryScreen extends ConsumerWidget {
  const QuizLibraryScreen({super.key});

  Future<void> _createQuiz(BuildContext context, WidgetRef ref) async {
    final result = await showDialog<Map<String, dynamic>>(
      context: context,
      builder: (context) => const CreateQuizDialog(),
    );

    if (result != null) {
      final newQuiz = QuizCollection.blank(
        uuid: UuidGenerator.generate(),
        title: result['title'] as String,
      )
        ..description = result['description'] as String?
        ..categoryTag = result['categoryTag'] as String?
        ..timeLimitSeconds = result['timeLimitSeconds'] as int?
        ..passingScorePercent = result['passingScorePercent'] as int
        ..shuffleQuestions = result['shuffleQuestions'] as bool
        ..allowReview = result['allowReview'] as bool
        ..status = result['status'] as String;

      final saveQuiz = ref.read(saveQuizProvider);
      final saveResult = await saveQuiz(newQuiz);

      saveResult.fold(
        (failure) {
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Failed to create quiz: ${failure.message}')),
            );
          }
        },
        (_) {
          if (context.mounted) {
            context.go('/author/editor/${newQuiz.uuid}');
          }
        },
      );
    }
  }

  Future<void> _exportQuiz(
    BuildContext context,
    WidgetRef ref,
    QuizCollection quiz,
  ) async {
    final archiveService = ref.read(archiveServiceProvider);
    final result = await archiveService.exportQuiz(quiz.uuid);

    result.fold(
      (failure) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Export failed: ${failure.message}')),
          );
        }
      },
      (file) async {
        final xFile = XFile(file.path);
        await Share.shareXFiles(
          [xFile],
          subject: 'Quiz: ${quiz.title}',
          text: 'QuizCreator assessment archive: ${quiz.title}',
        );
      },
    );
  }

  Future<void> _importQuizArchive(BuildContext context, WidgetRef ref) async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['quiz', 'zip'],
    );

    if (result != null && result.files.single.path != null) {
      final file = File(result.files.single.path!);
      final archiveService = ref.read(archiveServiceProvider);
      final importResult = await archiveService.importQuiz(file);

      importResult.fold(
        (failure) {
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Import failed: ${failure.message}')),
            );
          }
        },
        (quiz) {
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Successfully imported "${quiz.title}"')),
            );
          }
        },
      );
    }
  }

  Future<void> _importJsonQuestions(BuildContext context, WidgetRef ref) async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['json'],
    );

    if (result != null && result.files.single.path != null) {
      final file = File(result.files.single.path!);
      final jsonString = await file.readAsString();
      final jsonService = ref.read(jsonImportServiceProvider);
      final importResult = await jsonService.importFromJsonString(jsonString);

      importResult.fold(
        (failure) {
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('JSON import failed: ${failure.message}')),
            );
          }
        },
        (res) {
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  'Imported "${res.quiz.title}" with ${res.totalParsed} questions'
                  '${res.hasErrors ? " (${res.errors.length} skipped)" : ""}',
                ),
              ),
            );
          }
        },
      );
    }
  }

  Future<void> _duplicateQuiz(
    BuildContext context,
    WidgetRef ref,
    QuizCollection original,
  ) async {
    final duplicated = original.copyWith(
      uuid: UuidGenerator.generate(),
      title: '${original.title} (Copy)',
      createdAt: DateTime.now().millisecondsSinceEpoch,
      updatedAt: DateTime.now().millisecondsSinceEpoch,
    );

    // Give all embedded questions unique UUIDs
    duplicated.questions = original.questions.map((q) {
      final newQ = QuestionEmbedded.blank(
        uuid: UuidGenerator.generate(),
        orderIndex: q.orderIndex,
        type: q.type,
      )
        ..bodyText = q.bodyText
        ..bodyMediaUuid = q.bodyMediaUuid
        ..points = q.points
        ..timeLimitSeconds = q.timeLimitSeconds
        ..shuffleOptions = q.shuffleOptions
        ..feedbackCorrect = q.feedbackCorrect
        ..feedbackIncorrect = q.feedbackIncorrect
        ..mcqOptions = q.mcqOptions
            .map((o) => McqOptionEmbedded.create(
                  uuid: UuidGenerator.generate(),
                  orderIndex: o.orderIndex,
                  text: o.text,
                  mediaUuid: o.mediaUuid,
                  isCorrect: o.isCorrect,
                ))
            .toList()
        ..matchingPairs = q.matchingPairs
            .map((p) => MatchingPairEmbedded.create(
                  uuid: UuidGenerator.generate(),
                  orderIndex: p.orderIndex,
                  promptText: p.promptText,
                  promptMediaUuid: p.promptMediaUuid,
                  responseText: p.responseText,
                  responseMediaUuid: p.responseMediaUuid,
                ))
            .toList()
        ..matchingDistractors = q.matchingDistractors
            .map((d) => MatchingDistractorEmbedded.create(
                  uuid: UuidGenerator.generate(),
                  text: d.text,
                  mediaUuid: d.mediaUuid,
                ))
            .toList()
        ..sequenceItems = q.sequenceItems
            .map((s) => SequenceItemEmbedded.create(
                  uuid: UuidGenerator.generate(),
                  correctOrderIndex: s.correctOrderIndex,
                  text: s.text,
                  mediaUuid: s.mediaUuid,
                ))
            .toList()
        ..hotspotZones = q.hotspotZones
            .map((z) => HotspotZoneEmbedded.create(
                  uuid: UuidGenerator.generate(),
                  label: z.label,
                  xPercent: z.xPercent,
                  yPercent: z.yPercent,
                  widthPercent: z.widthPercent,
                  heightPercent: z.heightPercent,
                  isCorrect: z.isCorrect,
                ))
            .toList();
      return newQ;
    }).toList();

    final saveQuiz = ref.read(saveQuizProvider);
    await saveQuiz(duplicated);
  }

  Future<void> _deleteQuiz(
    BuildContext context,
    WidgetRef ref,
    QuizCollection quiz,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Quiz'),
        content: Text(
          'Are you sure you want to delete "${quiz.title}"? This cannot be undone.',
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
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      final deleteQuiz = ref.read(deleteQuizProvider);
      await deleteQuiz(quiz.uuid);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final quizzesAsync = ref.watch(quizListStreamProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz Library'),
        actions: [
          PopupMenuButton<String>(
            tooltip: 'Import Options',
            icon: const Icon(Icons.file_download_outlined),
            onSelected: (value) {
              if (value == 'import_quiz') {
                _importQuizArchive(context, ref);
              } else if (value == 'import_json') {
                _importJsonQuestions(context, ref);
              }
            },
            itemBuilder: (context) => const [
              PopupMenuItem(
                value: 'import_quiz',
                child: Row(
                  children: [
                    Icon(Icons.archive_outlined, size: 20),
                    SizedBox(width: 8),
                    Text('Import .quiz Archive'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'import_json',
                child: Row(
                  children: [
                    Icon(Icons.code_outlined, size: 20),
                    SizedBox(width: 8),
                    Text('Import from JSON'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: quizzesAsync.when(
        data: (quizzes) {
          if (quizzes.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.space24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.quiz_outlined,
                      size: 72,
                      color: Theme.of(context).colorScheme.outline,
                    ),
                    const SizedBox(height: AppSpacing.space16),
                    Text(
                      'No quizzes in library',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: AppSpacing.space8),
                    Text(
                      'Create a new quiz or import questions to get started.',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context).colorScheme.outline,
                          ),
                    ),
                    const SizedBox(height: AppSpacing.space24),
                    FilledButton.icon(
                      style: FilledButton.styleFrom(
                        minimumSize: const Size(0, AppSpacing.kioskMinTouchTarget),
                      ),
                      onPressed: () => _createQuiz(context, ref),
                      icon: const Icon(Icons.add),
                      label: const Text('Create New Quiz'),
                    ),
                  ],
                ),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(AppSpacing.space16),
            itemCount: quizzes.length,
            itemBuilder: (context, index) {
              final quiz = quizzes[index];
              return QuizCard(
                quiz: quiz,
                onExport: () => _exportQuiz(context, ref, quiz),
                onDuplicate: () => _duplicateQuiz(context, ref, quiz),
                onDelete: () => _deleteQuiz(context, ref, quiz),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(
          child: Text('Error loading quizzes: $err'),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Create Quiz',
        onPressed: () => _createQuiz(context, ref),
        child: const Icon(Icons.add),
      ),
    );
  }
}
