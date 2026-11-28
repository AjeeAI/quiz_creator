import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quiz_creator/data/isar/isar_provider.dart';
import 'package:quiz_creator/data/isar/collections/quiz_collection.dart';
import 'package:quiz_creator/data/repositories/isar_quiz_repository.dart';
import 'package:quiz_creator/data/repositories/isar_attempt_repository.dart';
import 'package:quiz_creator/data/repositories/isar_media_repository.dart';
import 'package:quiz_creator/data/services/archive_service.dart';
import 'package:quiz_creator/data/services/media_service.dart';
import 'package:quiz_creator/data/services/json_import_service.dart';
import 'package:quiz_creator/domain/repositories/quiz_repository.dart';
import 'package:quiz_creator/domain/repositories/attempt_repository.dart';
import 'package:quiz_creator/domain/repositories/media_repository.dart';
import 'package:quiz_creator/domain/usecases/quiz/get_all_quizzes.dart';
import 'package:quiz_creator/domain/usecases/quiz/save_quiz.dart';
import 'package:quiz_creator/domain/usecases/quiz/delete_quiz.dart';
import 'package:quiz_creator/domain/usecases/attempt/start_attempt.dart';
import 'package:quiz_creator/domain/usecases/attempt/save_answer.dart';
import 'package:quiz_creator/domain/usecases/attempt/submit_attempt.dart';
import 'package:quiz_creator/domain/usecases/attempt/grade_attempt.dart';
import 'package:quiz_creator/core/utils/debouncer.dart';

// ── 1. Repository Providers ──────────────────────────────────────────────────

final quizRepositoryProvider = Provider<QuizRepository>((ref) {
  final isar = ref.watch(isarProvider);
  return IsarQuizRepository(isar);
});

final attemptRepositoryProvider = Provider<AttemptRepository>((ref) {
  final isar = ref.watch(isarProvider);
  return IsarAttemptRepository(isar);
});

final mediaRepositoryProvider = Provider<MediaRepository>((ref) {
  final isar = ref.watch(isarProvider);
  return IsarMediaRepository(isar);
});

// ── 2. Service Providers ─────────────────────────────────────────────────────

final archiveServiceProvider = Provider<ArchiveService>((ref) {
  return ArchiveService(
    quizRepository: ref.watch(quizRepositoryProvider),
    mediaRepository: ref.watch(mediaRepositoryProvider),
  );
});

final mediaServiceProvider = Provider<MediaService>((ref) {
  return MediaService(
    quizRepository: ref.watch(quizRepositoryProvider),
    mediaRepository: ref.watch(mediaRepositoryProvider),
  );
});

final jsonImportServiceProvider = Provider<JsonImportService>((ref) {
  return JsonImportService(ref.watch(quizRepositoryProvider));
});

// ── 3. Use Case Providers ───────────────────────────────────────────────────

final getAllQuizzesProvider = Provider<GetAllQuizzes>((ref) {
  return GetAllQuizzes(ref.watch(quizRepositoryProvider));
});

final saveQuizProvider = Provider<SaveQuiz>((ref) {
  return SaveQuiz(ref.watch(quizRepositoryProvider));
});

final deleteQuizProvider = Provider<DeleteQuiz>((ref) {
  return DeleteQuiz(ref.watch(quizRepositoryProvider));
});

final gradeAttemptProvider = Provider<GradeAttempt>((ref) {
  return const GradeAttempt();
});

final startAttemptProvider = Provider<StartAttempt>((ref) {
  return StartAttempt(ref.watch(attemptRepositoryProvider));
});

final saveAnswerProvider = Provider<SaveAnswer>((ref) {
  return SaveAnswer(ref.watch(attemptRepositoryProvider));
});

final submitAttemptProvider = Provider<SubmitAttempt>((ref) {
  return SubmitAttempt(
    ref.watch(attemptRepositoryProvider),
    ref.watch(gradeAttemptProvider),
  );
});

// ── 4. Reactive UI Stream Providers ─────────────────────────────────────────

/// Emits the reactive live list of all quizzes from Isar's watch stream.
final quizListStreamProvider = StreamProvider<List<QuizCollection>>((ref) {
  final getAll = ref.watch(getAllQuizzesProvider);
  return getAll();
});

// ── 5. Autosave State Machine ───────────────────────────────────────────────

enum AutosaveStatus { idle, dirty, saving, saved, error }

class AutosaveState {
  const AutosaveState({
    this.status = AutosaveStatus.idle,
    this.errorMessage,
  });

  final AutosaveStatus status;
  final String? errorMessage;

  AutosaveState copyWith({AutosaveStatus? status, String? errorMessage}) {
    return AutosaveState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}

class AutosaveNotifier extends StateNotifier<AutosaveState> {
  AutosaveNotifier(this._saveQuiz) : super(const AutosaveState()) {
    _debouncer = Debouncer(delay: const Duration(seconds: 2));
  }

  final SaveQuiz _saveQuiz;
  late final Debouncer _debouncer;

  void onContentChanged(QuizCollection quiz) {
    state = state.copyWith(status: AutosaveStatus.dirty);
    _debouncer.run(() => _executeSave(quiz));
  }

  Future<void> saveImmediately(QuizCollection quiz) async {
    _debouncer.cancel();
    await _executeSave(quiz);
  }

  Future<void> _executeSave(QuizCollection quiz) async {
    state = state.copyWith(status: AutosaveStatus.saving);
    quiz.updatedAt = DateTime.now().millisecondsSinceEpoch;
    final result = await _saveQuiz(quiz);
    result.fold(
      (failure) => state = state.copyWith(
        status: AutosaveStatus.error,
        errorMessage: failure.message,
      ),
      (_) => state = state.copyWith(status: AutosaveStatus.saved),
    );
  }

  @override
  void dispose() {
    _debouncer.dispose();
    super.dispose();
  }
}

final autosaveProvider =
    StateNotifierProvider<AutosaveNotifier, AutosaveState>((ref) {
  final saveQuiz = ref.watch(saveQuizProvider);
  return AutosaveNotifier(saveQuiz);
});
