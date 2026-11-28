import 'package:fpdart/fpdart.dart';
import '../../../core/errors/failures.dart';
import '../../../data/isar/collections/quiz_collection.dart';
import '../../repositories/quiz_repository.dart';

/// Persists a quiz document to Isar.
/// Used by the autosave flow and explicit quiz creation.
class SaveQuiz {
  const SaveQuiz(this._repository);
  final QuizRepository _repository;

  Future<Either<Failure, void>> call(QuizCollection quiz) =>
      _repository.save(quiz);
}
