import 'package:fpdart/fpdart.dart';
import '../../core/errors/failures.dart';
import '../../data/isar/collections/attempt_collection.dart';

/// Abstract interface for student attempt data operations.
abstract class AttemptRepository {
  /// Returns all attempts for a given quiz UUID, newest first.
  Future<Either<Failure, List<AttemptCollection>>> getAttemptsForQuiz(
      String quizUuid);

  /// Returns a single attempt by its UUID.
  Future<Either<Failure, AttemptCollection?>> getByUuid(String uuid);

  /// Returns an in-progress attempt for the given student + quiz, if one exists.
  /// Used for resume detection on kiosk entry.
  Future<Either<Failure, AttemptCollection?>> findInProgress({
    required String quizUuid,
    required String studentName,
  });

  /// Inserts or updates an attempt document.
  Future<Either<Failure, void>> save(AttemptCollection attempt);

  /// Deletes all attempts for the given quiz UUID.
  Future<Either<Failure, void>> deleteAllForQuiz(String quizUuid);
}
