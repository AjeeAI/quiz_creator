import 'package:fpdart/fpdart.dart';
import '../../../core/errors/failures.dart';
import '../../../data/isar/collections/attempt_collection.dart';
import '../../../data/isar/embedded/student_answer_embedded.dart';
import '../../repositories/attempt_repository.dart';

/// Upserts a student answer inside an in-progress attempt.
/// Called IMMEDIATELY on every answer change — no debounce — to protect
/// against power loss mid-assessment.
class SaveAnswer {
  const SaveAnswer(this._repository);
  final AttemptRepository _repository;

  Future<Either<Failure, void>> call({
    required AttemptCollection attempt,
    required StudentAnswerEmbedded answer,
  }) async {
    final updatedAnswers = List<StudentAnswerEmbedded>.from(attempt.answers);
    final existingIndex = updatedAnswers
        .indexWhere((a) => a.questionUuid == answer.questionUuid);

    // Replace existing answer or append new one.
    if (existingIndex >= 0) {
      updatedAnswers[existingIndex] = answer;
    } else {
      updatedAnswers.add(answer);
    }

    final updated = AttemptCollection()
      ..id = attempt.id
      ..uuid = attempt.uuid
      ..quizUuid = attempt.quizUuid
      ..studentName = attempt.studentName
      ..status = attempt.status
      ..scorePoints = attempt.scorePoints
      ..maxPoints = attempt.maxPoints
      ..startedAt = attempt.startedAt
      ..submittedAt = attempt.submittedAt
      ..durationSeconds = attempt.durationSeconds
      ..answers = updatedAnswers;

    return _repository.save(updated);
  }
}
