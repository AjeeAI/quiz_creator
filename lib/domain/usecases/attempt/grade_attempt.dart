import '../../../data/isar/collections/attempt_collection.dart';
import '../../../data/isar/collections/quiz_collection.dart';

/// Pure grading engine. No side effects, no database writes.
/// Grades every answer in an attempt against a quiz's correct answers.
class GradeAttempt {
  const GradeAttempt();

  /// Grades all answers in [attempt] against [quiz] and returns scored answer list.
  List<StudentAnswerEmbedded> gradeAnswers({
    required AttemptCollection attempt,
    required QuizCollection quiz,
  }) {
    return attempt.answers.map((answer) {
      final question = quiz.questions.cast<QuestionEmbedded?>().firstWhere(
            (q) => q?.uuid == answer.questionUuid,
            orElse: () => null,
          );

      if (question == null) return answer;

      final isCorrect = _grade(question, answer);
      return StudentAnswerEmbedded.empty(answer.questionUuid)
        ..isCorrect = isCorrect
        ..pointsAwarded = isCorrect ? question.points : 0
        ..answeredAt = answer.answeredAt
        ..selectedOptionUuids = answer.selectedOptionUuids
        ..matchedPairJson = answer.matchedPairJson
        ..tapXPercent = answer.tapXPercent
        ..tapYPercent = answer.tapYPercent
        ..orderedItemUuids = answer.orderedItemUuids;
    }).toList();
  }

  bool _grade(QuestionEmbedded question, StudentAnswerEmbedded answer) {
    return switch (question.type) {
      'mcq'      => _gradeMcq(question, answer),
      'matching' => _gradeMatching(question, answer),
      'hotspot'  => _gradeHotspot(question, answer),
      'sequence' => _gradeSequence(question, answer),
      _          => false,
    };
  }

  /// All-or-nothing: selected set must exactly equal the correct set.
  bool _gradeMcq(QuestionEmbedded q, StudentAnswerEmbedded a) {
    final correctUuids =
        q.mcqOptions.where((o) => o.isCorrect).map((o) => o.uuid).toSet();
    final selectedUuids = a.selectedOptionUuids.toSet();
    return correctUuids.isNotEmpty &&
        correctUuids.difference(selectedUuids).isEmpty &&
        selectedUuids.difference(correctUuids).isEmpty;
  }

  /// Each entry in matchedPairJson is 'promptUuid:correctResponseUuid'.
  /// All-or-nothing: every pair must be correctly assigned.
  bool _gradeMatching(QuestionEmbedded q, StudentAnswerEmbedded a) {
    if (a.matchedPairJson.length != q.matchingPairs.length) return false;
    final correctMap = {for (final p in q.matchingPairs) p.uuid: p.uuid};
    for (final entry in a.matchedPairJson) {
      final parts = entry.split(':');
      if (parts.length != 2) return false;
      final promptUuid   = parts[0];
      final responseUuid = parts[1];
      // Correct: the responseUuid should be the uuid of the pair that has this prompt
      if (correctMap[promptUuid] != promptUuid) return false;
      // Both sides must be the same pair uuid (prompt maps to its own pair's response)
      final pair = q.matchingPairs.cast<MatchingPairEmbedded?>()
          .firstWhere((p) => p?.uuid == promptUuid, orElse: () => null);
      if (pair == null) return false;
      // responseUuid in the answer must refer to the correct pair's response uuid
      final responsePair = q.matchingPairs.cast<MatchingPairEmbedded?>()
          .firstWhere((p) => p?.uuid == responseUuid, orElse: () => null);
      if (responsePair?.uuid != pair.uuid) return false;
    }
    return true;
  }

  /// Tap point must fall inside at least one correct zone.
  bool _gradeHotspot(QuestionEmbedded q, StudentAnswerEmbedded a) {
    if (a.tapXPercent == null || a.tapYPercent == null) return false;
    return q.hotspotZones
        .where((z) => z.isCorrect)
        .any((z) => z.containsPoint(a.tapXPercent!, a.tapYPercent!));
  }

  /// All items must be in the exact correct order.
  bool _gradeSequence(QuestionEmbedded q, StudentAnswerEmbedded a) {
    final correctOrder = (List.of(q.sequenceItems)
          ..sort((x, y) => x.correctOrderIndex.compareTo(y.correctOrderIndex)))
        .map((i) => i.uuid)
        .toList();
    if (a.orderedItemUuids.length != correctOrder.length) return false;
    for (int i = 0; i < correctOrder.length; i++) {
      if (a.orderedItemUuids[i] != correctOrder[i]) return false;
    }
    return true;
  }
}
