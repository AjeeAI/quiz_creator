import '../../../data/isar/collections/quiz_collection.dart';
import '../../repositories/quiz_repository.dart';

/// Returns a live stream of all quizzes sorted by most-recently updated.
/// The stream updates automatically via Isar's watch mechanism — no manual invalidation needed.
class GetAllQuizzes {
  const GetAllQuizzes(this._repository);
  final QuizRepository _repository;

  Stream<List<QuizCollection>> call() => _repository.watchAllQuizzes();
}
