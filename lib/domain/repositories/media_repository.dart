import 'package:fpdart/fpdart.dart';
import '../../core/errors/failures.dart';
import '../../data/isar/collections/media_asset_collection.dart';

/// Abstract interface for media asset tracking operations.
abstract class MediaRepository {
  /// Returns all media assets for a given quiz UUID.
  Future<Either<Failure, List<MediaAssetCollection>>> getAssetsForQuiz(
      String quizUuid);

  /// Returns a single media asset by UUID.
  Future<Either<Failure, MediaAssetCollection?>> getByUuid(String uuid);

  /// Saves a media asset record.
  Future<Either<Failure, void>> save(MediaAssetCollection asset);

  /// Marks assets whose UUIDs are in [orphanedUuids] as orphaned.
  Future<Either<Failure, void>> markOrphaned(List<String> orphanedUuids);

  /// Returns all assets currently flagged as orphaned.
  Future<Either<Failure, List<MediaAssetCollection>>> getOrphaned();

  /// Permanently deletes an asset record (call after deleting the file from disk).
  Future<Either<Failure, void>> delete(String uuid);
}
