import 'dart:io';
import 'package:fpdart/fpdart.dart';
import 'package:path_provider/path_provider.dart';
import '../../core/errors/failures.dart';
import '../../core/utils/uuid_generator.dart';
import '../isar/collections/media_asset_collection.dart';
import '../../domain/repositories/quiz_repository.dart';
import '../../domain/repositories/media_repository.dart';

/// Manages media files in the app's local private sandbox.
/// Ensures all media references are absolute local file paths — never URLs.
class MediaService {
  const MediaService({
    required QuizRepository quizRepository,
    required MediaRepository mediaRepository,
  })  : _quizRepository = quizRepository,
        _mediaRepository = mediaRepository;

  final QuizRepository _quizRepository;
  final MediaRepository _mediaRepository;

  /// Copies an external media file (from camera, file picker, or audio recorder)
  /// into the app's private sandbox directory: `/media/<quizUuid>/<assetUuid>.<ext>`.
  Future<Either<Failure, MediaAssetCollection>> ingestMedia({
    required String sourcePath,
    required String quizUuid,
    required String mimeType,
  }) async {
    try {
      final sourceFile = File(sourcePath);
      if (!await sourceFile.exists()) {
        return Left(FileSystemFailure('Source file does not exist: $sourcePath'));
      }

      final docsDir = await getApplicationDocumentsDirectory();
      final quizMediaDir = Directory('${docsDir.path}/media/$quizUuid');
      if (!await quizMediaDir.exists()) {
        await quizMediaDir.create(recursive: true);
      }

      final ext = sourcePath.contains('.') ? sourcePath.split('.').last : 'dat';
      final assetUuid = UuidGenerator.generate();
      final destinationPath = '${quizMediaDir.path}/$assetUuid.$ext';

      // Copy to private storage
      await sourceFile.copy(destinationPath);
      final fileSize = await sourceFile.length();

      final asset = MediaAssetCollection.create(
        uuid: assetUuid,
        quizUuid: quizUuid,
        localPath: destinationPath,
        mimeType: mimeType,
        fileSizeBytes: fileSize,
      );

      final saveResult = await _mediaRepository.save(asset);
      return saveResult.fold(
        (failure) => Left(failure),
        (_) => Right(asset),
      );
    } catch (e) {
      return Left(FileSystemFailure(e.toString()));
    }
  }

  /// Runs an orphan detection sweep.
  /// Identifies MediaAsset rows and files not referenced by any question/option/zone in a quiz.
  Future<Either<Failure, int>> runGarbageCollection() async {
    try {
      // 1. Get all quizzes
      final quizzesStream = _quizRepository.watchAllQuizzes();
      final quizzes = await quizzesStream.first;

      // 2. Collect all referenced media UUIDs across all quizzes
      final referencedUuids = <String>{};
      for (final quiz in quizzes) {
        for (final q in quiz.questions) {
          if (q.bodyMediaUuid != null) referencedUuids.add(q.bodyMediaUuid!);
          for (final opt in q.mcqOptions) {
            if (opt.mediaUuid != null) referencedUuids.add(opt.mediaUuid!);
          }
          for (final pair in q.matchingPairs) {
            if (pair.promptMediaUuid != null) {
              referencedUuids.add(pair.promptMediaUuid!);
            }
            if (pair.responseMediaUuid != null) {
              referencedUuids.add(pair.responseMediaUuid!);
            }
          }
          for (final dist in q.matchingDistractors) {
            if (dist.mediaUuid != null) referencedUuids.add(dist.mediaUuid!);
          }
          for (final item in q.sequenceItems) {
            if (item.mediaUuid != null) referencedUuids.add(item.mediaUuid!);
          }
        }
      }

      // 3. Get all media assets in DB
      final orphanedResult = await _mediaRepository.getOrphaned();
      final flaggedOrphans = orphanedResult.getOrElse((_) => []);

      int cleanedCount = 0;
      for (final orphan in flaggedOrphans) {
        if (!referencedUuids.contains(orphan.uuid)) {
          final file = File(orphan.localPath);
          if (await file.exists()) {
            await file.delete();
          }
          await _mediaRepository.delete(orphan.uuid);
          cleanedCount++;
        }
      }

      return Right(cleanedCount);
    } catch (e) {
      return Left(FileSystemFailure(e.toString()));
    }
  }
}
