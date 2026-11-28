import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:quiz_creator/core/errors/failures.dart';
import 'package:quiz_creator/core/theme/author_theme.dart';
import 'package:quiz_creator/data/isar/collections/attempt_collection.dart';
import 'package:quiz_creator/data/isar/collections/quiz_collection.dart';
import 'package:quiz_creator/domain/repositories/attempt_repository.dart';
import 'package:quiz_creator/domain/repositories/quiz_repository.dart';
import 'package:quiz_creator/presentation/providers/app_providers.dart';
import 'package:quiz_creator/presentation/screens/author/reports/reports_screen.dart';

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
          a.studentName == studentName &&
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

  setUp(() {
    fakeQuizRepo = FakeQuizRepository();
    fakeAttemptRepo = FakeAttemptRepository();

    testQuiz = QuizCollection.blank(uuid: 'quiz-math', title: 'Calculus Final')
      ..status = 'ready'
      ..passingScorePercent = 70;

    final q1 = QuestionEmbedded.blank(
      uuid: 'q-calc-1',
      orderIndex: 0,
      type: 'mcq',
    )
      ..bodyText = 'What is the derivative of x^2?'
      ..points = 10;
    testQuiz.questions.add(q1);
    fakeQuizRepo.seedQuiz(testQuiz);

    final a1 = AttemptCollection.start(
      uuid: 'att-1',
      quizUuid: 'quiz-math',
      studentName: 'Alice',
      maxPoints: 10,
    )
      ..status = 'submitted'
      ..scorePoints = 10
      ..durationSeconds = 60;

    final a2 = AttemptCollection.start(
      uuid: 'att-2',
      quizUuid: 'quiz-math',
      studentName: 'Bob',
      maxPoints: 10,
    )
      ..status = 'submitted'
      ..scorePoints = 5
      ..durationSeconds = 120;

    fakeAttemptRepo.seedAttempt(a1);
    fakeAttemptRepo.seedAttempt(a2);
  });

  Widget buildReportsSubject() {
    return ProviderScope(
      overrides: [
        quizRepositoryProvider.overrideWithValue(fakeQuizRepo),
        attemptRepositoryProvider.overrideWithValue(fakeAttemptRepo),
      ],
      child: MaterialApp(
        theme: authorTheme,
        home: const ReportsScreen(),
      ),
    );
  }

  testWidgets('ReportsScreen calculates KPI analytics and renders student attempts',
      (WidgetTester tester) async {
    await tester.pumpWidget(buildReportsSubject());
    await tester.pumpAndSettle();

    // Verify Quiz title in dropdown
    expect(find.textContaining('Calculus Final'), findsOneWidget);

    // Verify KPI cards: 2 attempts, average 75%, 50% pass rate
    expect(find.text('2'), findsOneWidget); // Total Attempts
    expect(find.text('75%'), findsOneWidget); // Average Score
    expect(find.text('50%'), findsOneWidget); // Pass Rate

    // Verify students rendered
    expect(find.text('Alice'), findsOneWidget);
    expect(find.text('Bob'), findsOneWidget);
    expect(find.text('10 / 10'), findsOneWidget);
    expect(find.text('5 / 10'), findsOneWidget);
  });

  testWidgets('ReportsScreen filters attempts by student name',
      (WidgetTester tester) async {
    await tester.pumpWidget(buildReportsSubject());
    await tester.pumpAndSettle();

    final searchField = find.byType(TextField);
    expect(searchField, findsOneWidget);

    // Filter for Alice
    await tester.enterText(searchField, 'Alice');
    await tester.pumpAndSettle();

    expect(find.widgetWithText(ListTile, 'Alice'), findsOneWidget);
    expect(find.widgetWithText(ListTile, 'Bob'), findsNothing);
  });
}
