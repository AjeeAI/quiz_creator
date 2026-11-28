import 'package:fpdart/fpdart.dart';
import '../../../core/errors/failures.dart';
import '../../../core/utils/uuid_generator.dart';
import '../../../data/isar/collections/attempt_collection.dart';
import '../../../data/isar/collections/quiz_collection.dart';
import '../../repositories/attempt_repository.dart';

/// Creates and persists a new in-progress student attempt.
class StartAttempt {
  const StartAttempt(this._repository);
  final AttemptRepository _repository;

  Future<Either<Failure, AttemptCollection>> call({
    required QuizCollection quiz,
    required String studentName,
  }) async {
    final maxPoints =
        quiz.questions.fold<int>(0, (sum, q) => sum + q.points);

    final attempt = AttemptCollection.start(
      uuid: UuidGenerator.generate(),
      quizUuid: quiz.uuid,
      studentName: studentName.trim(),
      maxPoints: maxPoints,
    );

    final result = await _repository.save(attempt);
    return result.map((_) => attempt);
  }
}
