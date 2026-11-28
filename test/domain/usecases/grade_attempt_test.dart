import 'package:flutter_test/flutter_test.dart';
import 'package:quiz_creator/data/isar/collections/quiz_collection.dart';
import 'package:quiz_creator/data/isar/collections/attempt_collection.dart';
import 'package:quiz_creator/domain/usecases/attempt/grade_attempt.dart';

void main() {
  group('GradeAttempt Use Case', () {
    const grader = GradeAttempt();

    test('grades MCQ single-choice correctly', () {
      final quiz = QuizCollection.blank(uuid: 'quiz-1', title: 'Test')
        ..questions = [
          QuestionEmbedded.blank(uuid: 'q-1', orderIndex: 0, type: 'mcq')
            ..points = 2
            ..mcqOptions = [
              McqOptionEmbedded.create(
                uuid: 'opt-1',
                orderIndex: 0,
                text: 'Paris',
                isCorrect: true,
              ),
              McqOptionEmbedded.create(
                uuid: 'opt-2',
                orderIndex: 1,
                text: 'London',
                isCorrect: false,
              ),
            ],
        ];

      // Correct attempt
      final correctAttempt = AttemptCollection.start(
        uuid: 'att-1',
        quizUuid: 'quiz-1',
        studentName: 'Alice',
        maxPoints: 2,
      )..answers = [
          StudentAnswerEmbedded.empty('q-1')
            ..selectedOptionUuids = ['opt-1'],
        ];

      final gradedCorrect = grader.gradeAnswers(
        attempt: correctAttempt,
        quiz: quiz,
      );

      expect(gradedCorrect.first.isCorrect, isTrue);
      expect(gradedCorrect.first.pointsAwarded, equals(2));

      // Incorrect attempt
      final incorrectAttempt = AttemptCollection.start(
        uuid: 'att-2',
        quizUuid: 'quiz-1',
        studentName: 'Bob',
        maxPoints: 2,
      )..answers = [
          StudentAnswerEmbedded.empty('q-1')
            ..selectedOptionUuids = ['opt-2'],
        ];

      final gradedIncorrect = grader.gradeAnswers(
        attempt: incorrectAttempt,
        quiz: quiz,
      );

      expect(gradedIncorrect.first.isCorrect, isFalse);
      expect(gradedIncorrect.first.pointsAwarded, equals(0));
    });

    test('grades Sequence question correctly in exact order', () {
      final quiz = QuizCollection.blank(uuid: 'quiz-1', title: 'Sequence Test')
        ..questions = [
          QuestionEmbedded.blank(uuid: 'q-seq', orderIndex: 0, type: 'sequence')
            ..points = 3
            ..sequenceItems = [
              SequenceItemEmbedded.create(
                uuid: 's-1',
                correctOrderIndex: 0,
                text: 'Step 1',
              ),
              SequenceItemEmbedded.create(
                uuid: 's-2',
                correctOrderIndex: 1,
                text: 'Step 2',
              ),
              SequenceItemEmbedded.create(
                uuid: 's-3',
                correctOrderIndex: 2,
                text: 'Step 3',
              ),
            ],
        ];

      final attempt = AttemptCollection.start(
        uuid: 'att-3',
        quizUuid: 'quiz-1',
        studentName: 'Charlie',
        maxPoints: 3,
      )..answers = [
          StudentAnswerEmbedded.empty('q-seq')
            ..orderedItemUuids = ['s-1', 's-2', 's-3'],
        ];

      final graded = grader.gradeAnswers(attempt: attempt, quiz: quiz);
      expect(graded.first.isCorrect, isTrue);
      expect(graded.first.pointsAwarded, equals(3));
    });

    test('grades Hotspot zone tap bounds accurately', () {
      final quiz = QuizCollection.blank(uuid: 'quiz-1', title: 'Hotspot Test')
        ..questions = [
          QuestionEmbedded.blank(uuid: 'q-hot', orderIndex: 0, type: 'hotspot')
            ..points = 1
            ..hotspotZones = [
              HotspotZoneEmbedded.create(
                uuid: 'zone-1',
                label: 'Bullseye',
                xPercent: 0.4,
                yPercent: 0.4,
                widthPercent: 0.2,
                heightPercent: 0.2,
                isCorrect: true,
              ),
            ],
        ];

      // In-bounds tap
      final hitAttempt = AttemptCollection.start(
        uuid: 'att-4',
        quizUuid: 'quiz-1',
        studentName: 'Dan',
        maxPoints: 1,
      )..answers = [
          StudentAnswerEmbedded.empty('q-hot')
            ..tapXPercent = 0.45
            ..tapYPercent = 0.50,
        ];

      final gradedHit = grader.gradeAnswers(attempt: hitAttempt, quiz: quiz);
      expect(gradedHit.first.isCorrect, isTrue);
      expect(gradedHit.first.pointsAwarded, equals(1));

      // Out-of-bounds tap
      final missAttempt = AttemptCollection.start(
        uuid: 'att-5',
        quizUuid: 'quiz-1',
        studentName: 'Dan',
        maxPoints: 1,
      )..answers = [
          StudentAnswerEmbedded.empty('q-hot')
            ..tapXPercent = 0.1
            ..tapYPercent = 0.1,
        ];

      final gradedMiss = grader.gradeAnswers(attempt: missAttempt, quiz: quiz);
      expect(gradedMiss.first.isCorrect, isFalse);
      expect(gradedMiss.first.pointsAwarded, equals(0));
    });
  });
}
