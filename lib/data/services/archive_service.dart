import 'dart:convert';
import 'dart:io';
import 'package:archive/archive.dart';
import 'package:fpdart/fpdart.dart';
import 'package:path_provider/path_provider.dart';
import '../../core/errors/failures.dart';
import '../isar/collections/quiz_collection.dart';
import '../isar/collections/media_asset_collection.dart';
import '../../domain/repositories/quiz_repository.dart';
import '../../domain/repositories/media_repository.dart';

/// Handles creation and extraction of .quiz archive ZIP files.
/// A .quiz archive contains:
/// - meta.json (format version & metadata)
/// - manifest.json (QuizCollection serialized directly)
/// - media/ (bundled images/audio)
class ArchiveService {
  const ArchiveService({
    required QuizRepository quizRepository,
    required MediaRepository mediaRepository,
  })  : _quizRepository = quizRepository,
        _mediaRepository = mediaRepository;

  final QuizRepository _quizRepository;
  final MediaRepository _mediaRepository;

  static const int currentFormatVersion = 1;

  /// Bundles a quiz into a .quiz file and returns its path in temporary storage.
  Future<Either<Failure, File>> exportQuiz(String quizUuid) async {
    try {
      final quizResult = await _quizRepository.getByUuid(quizUuid);
      return quizResult.fold(
        (failure) => Left(failure),
        (quiz) async {
          if (quiz == null) {
            return Left(NotFoundFailure('Quiz not found: $quizUuid'));
          }

          final archive = Archive();

          // 1. meta.json
          final meta = {
            'formatVersion': currentFormatVersion,
            'appVersion': '1.0.0',
            'exportedAt': DateTime.now().toIso8601String(),
          };
          final metaBytes = utf8.encode(jsonEncode(meta));
          archive.addFile(ArchiveFile('meta.json', metaBytes.length, metaBytes));

          // 2. manifest.json (direct JSON isomorphism)
          final manifestBytes = utf8.encode(jsonEncode(quiz.toJson()));
          archive.addFile(
            ArchiveFile('manifest.json', manifestBytes.length, manifestBytes),
          );

          // 3. media files
          final mediaResult =
              await _mediaRepository.getAssetsForQuiz(quizUuid);
          final mediaAssets = mediaResult.getOrElse((_) => []);

          for (final asset in mediaAssets) {
            final file = File(asset.localPath);
            if (await file.exists()) {
              final bytes = await file.readAsBytes();
              final ext = asset.localPath.split('.').last;
              archive.addFile(
                ArchiveFile('media/${asset.uuid}.$ext', bytes.length, bytes),
              );
            }
          }

          // Encode ZIP
          final zipData = ZipEncoder().encode(archive);
          if (zipData == null) {
            return const Left(ArchiveFormatFailure('Failed to encode ZIP archive'));
          }

          final tempDir = await getTemporaryDirectory();
          final cleanTitle = quiz.title.replaceAll(RegExp(r'[^\w\s-]'), '_');
          final targetFile = File('${tempDir.path}/$cleanTitle.quiz');
          await targetFile.writeAsBytes(zipData);

          return Right(targetFile);
        },
      );
    } catch (e) {
      return Left(ArchiveFormatFailure(e.toString()));
    }
  }

  /// Imports a .quiz archive from a local file path.
  Future<Either<Failure, QuizCollection>> importQuiz(File quizFile) async {
    try {
      final bytes = await quizFile.readAsBytes();
      final archive = ZipDecoder().decodeBytes(bytes);

      // Verify meta.json
      final metaFile = archive.findFile('meta.json');
      if (metaFile == null) {
        return const Left(ArchiveFormatFailure('Missing meta.json in archive'));
      }
      final metaJson = jsonDecode(utf8.decode(metaFile.content as List<int>))
          as Map<String, dynamic>;
      final version = metaJson['formatVersion'] as int? ?? 1;
      if (version > currentFormatVersion) {
        return Left(ArchiveFormatFailure(
            'Unsupported format version $version (max: $currentFormatVersion)'));
      }

      // Read manifest.json
      final manifestFile = archive.findFile('manifest.json');
      if (manifestFile == null) {
        return const Left(ArchiveFormatFailure('Missing manifest.json in archive'));
      }
      final manifestJson = jsonDecode(
        utf8.decode(manifestFile.content as List<int>),
      ) as Map<String, dynamic>;

      final quiz = QuizCollection.fromJson(manifestJson);

      // Extract media to app documents directory
      final docsDir = await getApplicationDocumentsDirectory();
      final mediaDir = Directory('${docsDir.path}/media/${quiz.uuid}');
      if (!await mediaDir.exists()) {
        await mediaDir.create(recursive: true);
      }

      for (final file in archive.files) {
        if (file.name.startsWith('media/') && file.isFile) {
          final filename = file.name.substring('media/'.length);
          if (filename.isEmpty) continue;
          final localPath = '${mediaDir.path}/$filename';
          final localMediaFile = File(localPath);
          await localMediaFile.writeAsBytes(file.content as List<int>);

          // Save asset record
          final uuid = filename.split('.').first;
          final ext = filename.split('.').last;
          final mime = ext == 'mp3' ? 'audio/mpeg' : 'image/jpeg';
          final asset = MediaAssetCollection.create(
            uuid: uuid,
            quizUuid: quiz.uuid,
            localPath: localPath,
            mimeType: mime,
            fileSizeBytes: file.size,
          );
          await _mediaRepository.save(asset);
        }
      }

      // Save quiz to repository
      final saveResult = await _quizRepository.save(quiz);
      return saveResult.fold(
        (failure) => Left(failure),
        (_) => Right(quiz),
      );
    } catch (e) {
      return Left(ArchiveFormatFailure(e.toString()));
    }
  }
}
