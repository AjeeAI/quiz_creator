import 'package:fpdart/fpdart.dart';
import '../../../core/errors/failures.dart';
import '../../repositories/quiz_repository.dart';

/// Deletes a quiz by UUID.
/// Does NOT delete media files — that is the GarbageCollector's responsibility.
class DeleteQuiz {
  const DeleteQuiz(this._repository);
  final QuizRepository _repository;

  Future<Either<Failure, void>> call(String quizUuid) =>
      _repository.delete(quizUuid);
}
