import 'dart:convert';
import 'package:fpdart/fpdart.dart';
import '../../core/errors/failures.dart';
import '../../core/utils/uuid_generator.dart';
import '../isar/collections/quiz_collection.dart';
import '../../domain/repositories/quiz_repository.dart';

/// Result object for a bulk JSON import operation.
class JsonImportResult {
  const JsonImportResult({
    required this.quiz,
    required this.totalParsed,
    required this.errors,
  });

  final QuizCollection quiz;
  final int totalParsed;
  final List<String> errors;

  bool get hasErrors => errors.isNotEmpty;
}

/// Service that parses structured JSON (from Google Docs / text files)
/// into a validated QuizCollection document and writes it to Isar.
class JsonImportService {
  const JsonImportService(this._quizRepository);

  final QuizRepository _quizRepository;

  /// Parses raw JSON content into questions, runs validation, and saves the quiz.
  Future<Either<Failure, JsonImportResult>> importFromJsonString(
      String jsonString) async {
    try {
      final dynamic decoded = jsonDecode(jsonString);
      if (decoded is! Map<String, dynamic>) {
        return const Left(
          JsonImportFailure('Root JSON must be an object with "quiz" and "questions"'),
        );
      }

      final quizMeta = decoded['quiz'] as Map<String, dynamic>? ?? {};
      final rawQuestions = decoded['questions'] as List<dynamic>? ?? [];

      final quizUuid = UuidGenerator.generate();
      final title = quizMeta['title'] as String? ?? 'Imported Quiz';

      final quiz = QuizCollection.blank(
        uuid: quizUuid,
        title: title,
      )
        ..description = quizMeta['description'] as String?
        ..categoryTag = quizMeta['categoryTag'] as String?
        ..timeLimitSeconds = quizMeta['timeLimitSeconds'] as int?
        ..passingScorePercent =
            quizMeta['passingScorePercent'] as int? ?? 70
        ..shuffleQuestions =
            quizMeta['shuffleQuestions'] as bool? ?? false
        ..allowReview = quizMeta['allowReview'] as bool? ?? true;

      final parsedQuestions = <QuestionEmbedded>[];
      final errors = <String>[];

      for (int i = 0; i < rawQuestions.length; i++) {
        final item = rawQuestions[i];
        if (item is! Map<String, dynamic>) {
          errors.add('Question #$i: Must be a JSON object');
          continue;
        }

        final type = item['type'] as String?;
        final bodyText = item['bodyText'] as String? ?? item['body'] as String?;

        if (type == null || !['mcq', 'matching', 'sequence'].contains(type)) {
          errors.add('Question #$i: Invalid or unsupported type "$type" (must be mcq, matching, or sequence)');
          continue;
        }

        if (bodyText == null || bodyText.trim().isEmpty) {
          errors.add('Question #$i: Missing required "bodyText"');
          continue;
        }

        final points = (item['points'] as num?)?.toInt() ?? 1;
        final shuffleOptions = item['shuffleOptions'] as bool? ?? false;
        final feedbackCorrect = item['feedbackCorrect'] as String?;
        final feedbackIncorrect = item['feedbackIncorrect'] as String?;

        final question = QuestionEmbedded.blank(
          uuid: UuidGenerator.generate(),
          orderIndex: parsedQuestions.length,
          type: type,
        )
          ..bodyText = bodyText
          ..points = points
          ..shuffleOptions = shuffleOptions
          ..feedbackCorrect = feedbackCorrect
          ..feedbackIncorrect = feedbackIncorrect;

        // Type specific validation & parsing
        if (type == 'mcq') {
          final rawOptions = item['mcqOptions'] ?? item['options'];
          if (rawOptions is! List || rawOptions.length < 2) {
            errors.add('Question #$i (MCQ): Requires at least 2 options');
            continue;
          }

          bool hasCorrect = false;
          final options = <McqOptionEmbedded>[];
          for (int optIdx = 0; optIdx < rawOptions.length; optIdx++) {
            final opt = rawOptions[optIdx];
            if (opt is! Map<String, dynamic>) continue;
            final optText = opt['text'] as String? ?? '';
            final isCorrect = opt['isCorrect'] as bool? ?? opt['is_correct'] as bool? ?? false;
            if (isCorrect) hasCorrect = true;

            options.add(
              McqOptionEmbedded.create(
                uuid: UuidGenerator.generate(),
                orderIndex: optIdx,
                text: optText,
                isCorrect: isCorrect,
              ),
            );
          }

          if (!hasCorrect) {
            errors.add('Question #$i (MCQ): At least one option must have isCorrect: true');
            continue;
          }
          question.mcqOptions = options;
        } else if (type == 'matching') {
          final rawPairs = item['matchingPairs'] ?? item['pairs'];
          if (rawPairs is! List || rawPairs.isEmpty) {
            errors.add('Question #$i (Matching): Requires at least 1 prompt-response pair');
            continue;
          }

          final pairs = <MatchingPairEmbedded>[];
          for (int pIdx = 0; pIdx < rawPairs.length; pIdx++) {
            final p = rawPairs[pIdx];
            if (p is! Map<String, dynamic>) continue;
            pairs.add(
              MatchingPairEmbedded.create(
                uuid: UuidGenerator.generate(),
                orderIndex: pIdx,
                promptText: p['promptText'] as String? ?? p['prompt'] as String? ?? '',
                responseText: p['responseText'] as String? ?? p['response'] as String? ?? '',
              ),
            );
          }
          question.matchingPairs = pairs;

          final rawDistractors = item['matchingDistractors'] ?? item['distractors'];
          if (rawDistractors is List) {
            final distractors = <MatchingDistractorEmbedded>[];
            for (final d in rawDistractors) {
              final dText = d is Map ? (d['text'] as String? ?? '') : d.toString();
              distractors.add(
                MatchingDistractorEmbedded.create(
                  uuid: UuidGenerator.generate(),
                  text: dText,
                ),
              );
            }
            question.matchingDistractors = distractors;
          }
        } else if (type == 'sequence') {
          final rawItems = item['sequenceItems'] ?? item['items'];
          if (rawItems is! List || rawItems.length < 2) {
            errors.add('Question #$i (Sequence): Requires at least 2 items in correct order');
            continue;
          }

          final items = <SequenceItemEmbedded>[];
          for (int sIdx = 0; sIdx < rawItems.length; sIdx++) {
            final s = rawItems[sIdx];
            final sText = s is Map ? (s['text'] as String? ?? '') : s.toString();
            items.add(
              SequenceItemEmbedded.create(
                uuid: UuidGenerator.generate(),
                correctOrderIndex: sIdx,
                text: sText,
              ),
            );
          }
          question.sequenceItems = items;
        }

        parsedQuestions.add(question);
      }

      quiz.questions = parsedQuestions;

      // Save to repository if any valid questions were created
      if (parsedQuestions.isNotEmpty) {
        final saveResult = await _quizRepository.save(quiz);
        return saveResult.fold(
          (failure) => Left(failure),
          (_) => Right(
            JsonImportResult(
              quiz: quiz,
              totalParsed: parsedQuestions.length,
              errors: errors,
            ),
          ),
        );
      } else {
        return Left(
          JsonImportFailure(
            errors.isNotEmpty ? errors.first : 'No valid questions found to import',
          ),
        );
      }
    } catch (e) {
      return Left(JsonImportFailure(e.toString()));
    }
  }
}
