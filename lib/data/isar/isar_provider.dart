import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:isar_community/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'collections/quiz_collection.dart';
import 'collections/attempt_collection.dart';
import 'collections/media_asset_collection.dart';

/// Opens and returns the singleton Isar instance.
/// Called once at app startup before runApp.
Future<Isar> openIsar() async {
  final dir = await getApplicationDocumentsDirectory();
  return Isar.open(
    [
      QuizCollectionSchema,
      AttemptCollectionSchema,
      MediaAssetCollectionSchema,
    ],
    directory: dir.path,
    name: 'quiz_creator_db',
  );
}

/// Global Riverpod provider for the Isar instance.
/// Must be overridden at the ProviderScope root with the opened instance.
final isarProvider = Provider<Isar>((ref) {
  throw UnimplementedError(
    'isarProvider must be overridden at ProviderScope with an opened Isar instance.',
  );
});
