import 'package:isar_community/isar.dart';
import 'package:fpdart/fpdart.dart';
import '../../core/errors/failures.dart';
import '../../data/isar/collections/attempt_collection.dart';
import '../../domain/repositories/attempt_repository.dart';

/// Isar implementation of [AttemptRepository].
class IsarAttemptRepository implements AttemptRepository {
  const IsarAttemptRepository(this._isar);
  final Isar _isar;

  @override
  Future<Either<Failure, List<AttemptCollection>>> getAttemptsForQuiz(
      String quizUuid) async {
    try {
      final attempts = await _isar.attemptCollections
          .where()
          .quizUuidEqualTo(quizUuid)
          .sortByStartedAtDesc()
          .findAll();
      return Right(attempts);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, AttemptCollection?>> getByUuid(String uuid) async {
    try {
      final attempt = await _isar.attemptCollections
          .where()
          .uuidEqualTo(uuid)
          .findFirst();
      return Right(attempt);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, AttemptCollection?>> findInProgress({
    required String quizUuid,
    required String studentName,
  }) async {
    try {
      final attempt = await _isar.attemptCollections
          .where()
          .quizUuidEqualTo(quizUuid)
          .filter()
          .studentNameEqualTo(studentName)
          .statusEqualTo('in_progress')
          .findFirst();
      return Right(attempt);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> save(AttemptCollection attempt) async {
    try {
      await _isar.writeTxn(() async {
        await _isar.attemptCollections.put(attempt);
      });
      return const Right(null);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteAllForQuiz(String quizUuid) async {
    try {
      await _isar.writeTxn(() async {
        final ids = await _isar.attemptCollections
            .where()
            .quizUuidEqualTo(quizUuid)
            .idProperty()
            .findAll();
        await _isar.attemptCollections.deleteAll(ids);
      });
      return const Right(null);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }
}
