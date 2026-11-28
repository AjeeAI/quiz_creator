import 'package:fpdart/fpdart.dart';
import '../../core/errors/failures.dart';
import '../../data/isar/collections/quiz_collection.dart';

/// Abstract interface for all quiz data operations.
/// The presentation layer never touches Isar directly — only this interface.
abstract class QuizRepository {
  /// Returns a live stream of all quizzes sorted by most-recently updated.
  /// Updates automatically via Isar's watch mechanism.
  Stream<List<QuizCollection>> watchAllQuizzes();

  /// Returns a quiz by its stable UUID, or null if not found.
  Future<Either<Failure, QuizCollection?>> getByUuid(String uuid);

  /// Inserts or updates a quiz document (single writeTxn).
  Future<Either<Failure, void>> save(QuizCollection quiz);

  /// Deletes a quiz document by UUID.
  Future<Either<Failure, void>> delete(String uuid);

  /// Returns true if a quiz with the given UUID already exists.
  Future<bool> exists(String uuid);
}
