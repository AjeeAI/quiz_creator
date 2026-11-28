import 'package:isar_community/isar.dart';
import 'package:fpdart/fpdart.dart';
import '../../core/errors/failures.dart';
import '../../data/isar/collections/media_asset_collection.dart';
import '../../domain/repositories/media_repository.dart';

/// Isar implementation of [MediaRepository].
class IsarMediaRepository implements MediaRepository {
  const IsarMediaRepository(this._isar);
  final Isar _isar;

  @override
  Future<Either<Failure, List<MediaAssetCollection>>> getAssetsForQuiz(
      String quizUuid) async {
    try {
      final assets = await _isar.mediaAssetCollections
          .where()
          .quizUuidEqualTo(quizUuid)
          .findAll();
      return Right(assets);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, MediaAssetCollection?>> getByUuid(String uuid) async {
    try {
      final asset = await _isar.mediaAssetCollections
          .where()
          .uuidEqualTo(uuid)
          .findFirst();
      return Right(asset);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> save(MediaAssetCollection asset) async {
    try {
      await _isar.writeTxn(() async {
        await _isar.mediaAssetCollections.put(asset);
      });
      return const Right(null);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> markOrphaned(
      List<String> orphanedUuids) async {
    try {
      await _isar.writeTxn(() async {
        for (final uuid in orphanedUuids) {
          final asset = await _isar.mediaAssetCollections
              .where()
              .uuidEqualTo(uuid)
              .findFirst();
          if (asset != null) {
            asset.isOrphaned = true;
            await _isar.mediaAssetCollections.put(asset);
          }
        }
      });
      return const Right(null);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<MediaAssetCollection>>> getOrphaned() async {
    try {
      final assets = await _isar.mediaAssetCollections
          .where()
          .isOrphanedEqualTo(true)
          .findAll();
      return Right(assets);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> delete(String uuid) async {
    try {
      await _isar.writeTxn(() async {
        final asset = await _isar.mediaAssetCollections
            .where()
            .uuidEqualTo(uuid)
            .findFirst();
        if (asset != null) {
          await _isar.mediaAssetCollections.delete(asset.id);
        }
      });
      return const Right(null);
    } catch (e) {
      return Left(DatabaseFailure(e.toString()));
    }
  }
}
