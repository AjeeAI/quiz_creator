import 'package:isar_community/isar.dart';

part 'media_asset_collection.g.dart';

/// Tracks every media file on disk.
/// Kept as a separate collection so orphan detection can query across all quizzes
/// without loading every quiz document.
@Collection()
class MediaAssetCollection {
  Id id = Isar.autoIncrement;

  @Index(unique: true)
  late String uuid;

  /// References QuizCollection.uuid.
  @Index()
  late String quizUuid;

  /// Absolute local file path. NEVER a network URL.
  late String localPath;

  late String mimeType;
  late int fileSizeBytes;

  /// true when no question/option/zone references this uuid.
  @Index()
  late bool isOrphaned;

  late int createdAt;

  MediaAssetCollection();

  factory MediaAssetCollection.create({
    required String uuid,
    required String quizUuid,
    required String localPath,
    required String mimeType,
    required int fileSizeBytes,
  }) {
    return MediaAssetCollection()
      ..uuid = uuid
      ..quizUuid = quizUuid
      ..localPath = localPath
      ..mimeType = mimeType
      ..fileSizeBytes = fileSizeBytes
      ..isOrphaned = false
      ..createdAt = DateTime.now().millisecondsSinceEpoch;
  }

  Map<String, dynamic> toJson() => {
        'uuid': uuid,
        'quizUuid': quizUuid,
        'localPath': localPath,
        'mimeType': mimeType,
        'fileSizeBytes': fileSizeBytes,
        'isOrphaned': isOrphaned,
        'createdAt': createdAt,
      };
}
