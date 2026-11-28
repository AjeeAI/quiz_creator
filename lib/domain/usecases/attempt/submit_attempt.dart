import 'package:fpdart/fpdart.dart';
import '../../../core/errors/failures.dart';
import '../../../data/isar/collections/attempt_collection.dart';
import '../../repositories/attempt_repository.dart';
import 'grade_attempt.dart';

/// Finalises a student attempt: grades all answers and sets status to 'submitted'.
class SubmitAttempt {
  const SubmitAttempt(this._repository, this._gradeAttempt);
  final AttemptRepository _repository;
  final GradeAttempt _gradeAttempt;

  Future<Either<Failure, AttemptCollection>> call({
    required AttemptCollection attempt,
    required dynamic quiz, // QuizCollection — typed as dynamic to avoid circular import
  }) async {
    final now = DateTime.now().millisecondsSinceEpoch;
    final duration = ((now - attempt.startedAt) / 1000).round();

    final gradedAnswers = _gradeAttempt.gradeAnswers(
      attempt: attempt,
      quiz: quiz,
    );
    final totalScore =
        gradedAnswers.fold<int>(0, (sum, a) => sum + a.pointsAwarded);

    final submitted = AttemptCollection()
      ..id = attempt.id
      ..uuid = attempt.uuid
      ..quizUuid = attempt.quizUuid
      ..studentName = attempt.studentName
      ..status = 'submitted'
      ..scorePoints = totalScore
      ..maxPoints = attempt.maxPoints
      ..startedAt = attempt.startedAt
      ..submittedAt = now
      ..durationSeconds = duration
      ..answers = gradedAnswers;

    final result = await _repository.save(submitted);
    return result.map((_) => submitted);
  }
}
