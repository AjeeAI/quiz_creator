import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:go_router/go_router.dart';
import 'package:quiz_creator/core/errors/failures.dart';
import 'package:quiz_creator/core/theme/kiosk_theme.dart';
import 'package:quiz_creator/data/isar/collections/attempt_collection.dart';
import 'package:quiz_creator/data/isar/collections/quiz_collection.dart';
import 'package:quiz_creator/domain/repositories/attempt_repository.dart';
import 'package:quiz_creator/domain/repositories/quiz_repository.dart';
import 'package:quiz_creator/presentation/providers/app_providers.dart';
import 'package:quiz_creator/presentation/screens/kiosk/entry/kiosk_entry_screen.dart';
import 'package:quiz_creator/presentation/screens/kiosk/player/kiosk_player_screen.dart';
import 'package:quiz_creator/presentation/screens/kiosk/results/kiosk_results_screen.dart';

class FakeQuizRepository implements QuizRepository {
  final Map<String, QuizCollection> _quizzes = {};
  final _controller = StreamController<List<QuizCollection>>.broadcast();

  void seedQuiz(QuizCollection quiz) {
    _quizzes[quiz.uuid] = quiz;
    _controller.add(_quizzes.values.toList());
  }

  @override
  Stream<List<QuizCollection>> watchAllQuizzes() async* {
    yield _quizzes.values.toList();
    yield* _controller.stream;
  }

  @override
  Future<Either<Failure, QuizCollection?>> getByUuid(String uuid) async {
    return Right(_quizzes[uuid]);
  }

  @override
  Future<Either<Failure, void>> save(QuizCollection quiz) async {
    _quizzes[quiz.uuid] = quiz;
    _controller.add(_quizzes.values.toList());
    return const Right(null);
  }

  @override
  Future<Either<Failure, void>> delete(String uuid) async {
    _quizzes.remove(uuid);
    _controller.add(_quizzes.values.toList());
    return const Right(null);
  }

  @override
  Future<bool> exists(String uuid) async {
    return _quizzes.containsKey(uuid);
  }
}

class FakeAttemptRepository implements AttemptRepository {
  final Map<String, AttemptCollection> _attempts = {};

  void seedAttempt(AttemptCollection attempt) {
    _attempts[attempt.uuid] = attempt;
  }

  @override
  Future<Either<Failure, List<AttemptCollection>>> getAttemptsForQuiz(
      String quizUuid) async {
    final list = _attempts.values.where((a) => a.quizUuid == quizUuid).toList();
    return Right(list);
  }

  @override
  Future<Either<Failure, AttemptCollection?>> getByUuid(String uuid) async {
    return Right(_attempts[uuid]);
  }

  @override
  Future<Either<Failure, AttemptCollection?>> findInProgress({
    required String quizUuid,
    required String studentName,
  }) async {
    final attempt = _attempts.values.firstWhere(
      (a) =>
          a.quizUuid == quizUuid &&
          a.studentName.toLowerCase() == studentName.toLowerCase() &&
          a.status == 'in_progress',
      orElse: () => AttemptCollection()..uuid = '',
    );
    return Right(attempt.uuid.isEmpty ? null : attempt);
  }

  @override
  Future<Either<Failure, void>> save(AttemptCollection attempt) async {
    _attempts[attempt.uuid] = attempt;
    return const Right(null);
  }

  @override
  Future<Either<Failure, void>> deleteAllForQuiz(String quizUuid) async {
    _attempts.removeWhere((k, v) => v.quizUuid == quizUuid);
    return const Right(null);
  }
}

void main() {
  late FakeQuizRepository fakeQuizRepo;
  late FakeAttemptRepository fakeAttemptRepo;
  late QuizCollection testQuiz;
  late AttemptCollection testAttempt;

  setUp(() {
    fakeQuizRepo = FakeQuizRepository();
    fakeAttemptRepo = FakeAttemptRepository();

    testQuiz = QuizCollection.blank(uuid: 'quiz-101', title: 'World Geography')
      ..status = 'ready'
      ..passingScorePercent = 60
      ..timeLimitSeconds = null;

    final q1 = QuestionEmbedded.blank(
      uuid: 'geo-1',
      orderIndex: 0,
      type: 'mcq',
    )
      ..bodyText = 'What is the capital of France?'
      ..points = 5
      ..feedbackCorrect = 'Well done! Paris is the capital.'
      ..feedbackIncorrect = 'Incorrect. The capital is Paris.'
      ..mcqOptions = [
        McqOptionEmbedded.create(
          uuid: 'opt-paris',
          orderIndex: 0,
          text: 'Paris',
          isCorrect: true,
        ),
        McqOptionEmbedded.create(
          uuid: 'opt-rome',
          orderIndex: 1,
          text: 'Rome',
          isCorrect: false,
        ),
      ];

    final q2 = QuestionEmbedded.blank(
      uuid: 'geo-2',
      orderIndex: 1,
      type: 'sequence',
    )
      ..bodyText = 'Order oceans from largest to smallest.'
      ..points = 5
      ..sequenceItems = [
        SequenceItemEmbedded.create(
          uuid: 'ocean-1',
          correctOrderIndex: 0,
          text: 'Pacific Ocean',
        ),
        SequenceItemEmbedded.create(
          uuid: 'ocean-2',
          correctOrderIndex: 1,
          text: 'Atlantic Ocean',
        ),
      ];

    testQuiz.questions.addAll([q1, q2]);
    fakeQuizRepo.seedQuiz(testQuiz);

    testAttempt = AttemptCollection.start(
      uuid: 'attempt-99',
      quizUuid: 'quiz-101',
      studentName: 'Alice Smith',
      maxPoints: 10,
    );
    fakeAttemptRepo.seedAttempt(testAttempt);
  });

  Widget buildKioskSubject({required Widget child}) {
    final router = GoRouter(
      initialLocation: '/test',
      routes: [
        GoRoute(
          path: '/test',
          builder: (context, state) => child,
        ),
        GoRoute(
          path: '/kiosk/entry',
          builder: (context, state) => const SizedBox(),
        ),
        GoRoute(
          path: '/kiosk/player/:attemptUuid',
          builder: (context, state) => const SizedBox(),
        ),
        GoRoute(
          path: '/kiosk/results/:attemptUuid',
          builder: (context, state) => const SizedBox(),
        ),
      ],
    );

    return ProviderScope(
      overrides: [
        quizRepositoryProvider.overrideWithValue(fakeQuizRepo),
        attemptRepositoryProvider.overrideWithValue(fakeAttemptRepo),
      ],
      child: MaterialApp.router(
        theme: kioskTheme,
        routerConfig: router,
      ),
    );
  }

  testWidgets('KioskEntryScreen displays published quiz and validates student name',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      buildKioskSubject(child: const KioskEntryScreen()),
    );
    await tester.pumpAndSettle();

    // Verify ready quiz appears
    expect(find.text('World Geography'), findsOneWidget);
    expect(find.text('2 questions'), findsOneWidget);

    // Tap on the quiz to select it
    await tester.tap(find.text('World Geography'));
    await tester.pumpAndSettle();

    // Enter Student Name
    final nameField = find.byType(TextFormField);
    expect(nameField, findsOneWidget);
    await tester.enterText(nameField, 'Alice Smith');
    await tester.pumpAndSettle();

    // In-progress attempt banner appears since Alice has an ongoing attempt
    expect(find.text('In-Progress Attempt Found'), findsOneWidget);
    expect(find.text('Resume Quiz'), findsOneWidget);
  });

  testWidgets('KioskPlayerScreen renders question, persists answer, and submits',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      buildKioskSubject(
        child: const KioskPlayerScreen(attemptUuid: 'attempt-99'),
      ),
    );
    await tester.pumpAndSettle();

    // Verify question header and body
    expect(find.text('Question 1 of 2'), findsOneWidget);
    expect(find.text('What is the capital of France?'), findsOneWidget);
    expect(find.text('Paris'), findsOneWidget);
    expect(find.text('Rome'), findsOneWidget);

    // Tap the correct answer (Paris)
    await tester.tap(find.text('Paris'));
    await tester.pumpAndSettle();

    // Check immediate persistence
    final currentAttempt =
        (await fakeAttemptRepo.getByUuid('attempt-99')).fold((_) => null, (a) => a);
    expect(currentAttempt?.answers.length, 1);
    expect(currentAttempt?.answers.first.selectedOptionUuids, ['opt-paris']);

    // Advance to next question
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();

    expect(find.text('Question 2 of 2'), findsOneWidget);
    expect(find.text('Order oceans from largest to smallest.'), findsOneWidget);
    expect(find.text('Submit'), findsOneWidget);

    // Tap Submit button
    await tester.tap(find.text('Submit'));
    await tester.pumpAndSettle();

    // Confirmation dialog
    expect(find.text('Submit Assessment?'), findsOneWidget);
    expect(find.text('Confirm Submit'), findsOneWidget);

    await tester.tap(find.text('Confirm Submit'));
    await tester.pumpAndSettle();

    // Verify status updated to submitted
    final submittedAttempt =
        (await fakeAttemptRepo.getByUuid('attempt-99')).fold((_) => null, (a) => a);
    expect(submittedAttempt?.status, 'submitted');
    expect(submittedAttempt?.scorePoints, greaterThanOrEqualTo(5));
  });

  testWidgets('KioskResultsScreen displays score, pass status, and review',
      (WidgetTester tester) async {
    // Set up a submitted attempt
    testAttempt.status = 'submitted';
    testAttempt.scorePoints = 10;
    testAttempt.maxPoints = 10;
    testAttempt.durationSeconds = 125;
    final a1 = StudentAnswerEmbedded.empty('geo-1')
      ..isCorrect = true
      ..pointsAwarded = 5
      ..selectedOptionUuids = ['opt-paris'];
    final a2 = StudentAnswerEmbedded.empty('geo-2')
      ..isCorrect = true
      ..pointsAwarded = 5
      ..orderedItemUuids = ['ocean-1', 'ocean-2'];
    testAttempt.answers = [a1, a2];
    fakeAttemptRepo.seedAttempt(testAttempt);

    await tester.pumpWidget(
      buildKioskSubject(
        child: const KioskResultsScreen(attemptUuid: 'attempt-99'),
      ),
    );
    await tester.pumpAndSettle();

    // Verify pass status and score
    expect(find.text('Congratulations!'), findsOneWidget);
    expect(find.text('100%'), findsOneWidget);
    expect(find.text('10 of 10 points'), findsOneWidget);
    expect(find.text('Alice Smith'), findsOneWidget);

    // Review button
    final reviewBtn = find.text('Review Your Answers');
    expect(reviewBtn, findsOneWidget);
    await tester.tap(reviewBtn);
    await tester.pumpAndSettle();

    // Review items and feedback
    expect(find.text('Q1'), findsOneWidget);
    expect(find.text('Feedback: Well done! Paris is the capital.'), findsOneWidget);
  });
}
