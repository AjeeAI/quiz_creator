import 'package:isar_community/isar.dart';
import 'package:fpdart/fpdart.dart';
import '../../core/errors/failures.dart';
import '../../data/isar/collections/quiz_collection.dart';
import '../../domain/repositories/quiz_repository.dart';

/// Isar implementation of [QuizRepository].
/// All queries use Isar's type-safe query builder — no raw SQL strings.
class IsarQuizRepository implements QuizRepository {
  const IsarQuizRepository(this._isar);

  final Isar _isar;

  @override
  Stream<List<QuizCollection>> watchAllQuizzes() {
    return _isar.quizCollections
        .where()
        .sortByUpdatedAtDesc()
        .watch(fireImmediately: true);
  }

  @override
  Future<Either<Failure, QuizCollection?>> getByUuid(String uuid) async {
    try {
      final quiz = await _isar.quizCollections
          .where()
          .uuidEqualTo(uuid)
          .findFirst();
      return Right(quiz);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> save(QuizCollection quiz) async {
    try {
      await _isar.writeTxn(() async {
        await _isar.quizCollections.put(quiz);
      });
      return const Right(null);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> delete(String uuid) async {
    try {
      await _isar.writeTxn(() async {
        final quiz = await _isar.quizCollections
            .where()
            .uuidEqualTo(uuid)
            .findFirst();
        if (quiz != null) {
          await _isar.quizCollections.delete(quiz.id);
        }
      });
      return const Right(null);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<bool> exists(String uuid) async {
    final quiz = await _isar.quizCollections
        .where()
        .uuidEqualTo(uuid)
        .findFirst();
    return quiz != null;
  }
}
