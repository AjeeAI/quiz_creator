import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:quiz_creator/core/errors/failures.dart';
import 'package:quiz_creator/core/theme/author_theme.dart';
import 'package:quiz_creator/data/isar/collections/quiz_collection.dart';
import 'package:quiz_creator/domain/repositories/quiz_repository.dart';
import 'package:quiz_creator/presentation/providers/app_providers.dart';
import 'package:quiz_creator/presentation/screens/author/editor/quiz_editor_screen.dart';

class FakeQuizRepository implements QuizRepository {
  final Map<String, QuizCollection> _quizzes = {};
  final _controller = StreamController<List<QuizCollection>>.broadcast();

  void seedQuiz(QuizCollection quiz) {
    _quizzes[quiz.uuid] = quiz;
    _controller.add(_quizzes.values.toList());
  }

  @override
  Stream<List<QuizCollection>> watchAllQuizzes() => _controller.stream;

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

void main() {
  late FakeQuizRepository fakeRepo;
  late QuizCollection testQuiz;

  setUp(() {
    fakeRepo = FakeQuizRepository();
    testQuiz = QuizCollection.blank(uuid: 'test-quiz-1', title: 'Biology 101');
    final q1 = QuestionEmbedded.blank(
      uuid: 'q-1',
      orderIndex: 0,
      type: 'mcq',
    )
      ..bodyText = 'What is the powerhouse of the cell?'
      ..points = 2
      ..mcqOptions = [
        McqOptionEmbedded.create(
          uuid: 'opt-1',
          orderIndex: 0,
          text: 'Mitochondria',
          isCorrect: true,
        ),
        McqOptionEmbedded.create(
          uuid: 'opt-2',
          orderIndex: 1,
          text: 'Ribosome',
          isCorrect: false,
        ),
      ];
    testQuiz.questions.add(q1);
    fakeRepo.seedQuiz(testQuiz);
  });

  Widget buildSubject({double width = 800, double height = 1200}) {
    return ProviderScope(
      overrides: [
        quizRepositoryProvider.overrideWithValue(fakeRepo),
      ],
      child: MaterialApp(
        theme: authorTheme,
        home: MediaQuery(
          data: MediaQueryData(size: Size(width, height)),
          child: const Scaffold(
            body: QuizEditorScreen(quizUuid: 'test-quiz-1'),
          ),
        ),
      ),
    );
  }

  testWidgets('QuizEditorScreen loads quiz and renders MCQ question canvas',
      (WidgetTester tester) async {
    await tester.pumpWidget(buildSubject());
    await tester.pumpAndSettle();

    // Verify quiz title in app bar and question body text
    expect(find.textContaining('Biology 101'), findsOneWidget);
    expect(find.text('What is the powerhouse of the cell?'), findsWidgets);
    expect(find.text('Mitochondria'), findsOneWidget);
    expect(find.text('Ribosome'), findsOneWidget);
  });

  testWidgets('QuizEditorScreen allows adding new questions',
      (WidgetTester tester) async {
    await tester.pumpWidget(buildSubject());
    await tester.pumpAndSettle();

    // Find and tap the Add Question tooltip button
    final addBtn = find.byTooltip('Add Question');
    expect(addBtn, findsWidgets);
    await tester.tap(addBtn.first);
    await tester.pumpAndSettle();

    // Select Multiple Choice from dialog
    final mcqOption = find.text('Multiple Choice (MCQ)');
    expect(mcqOption, findsOneWidget);
    await tester.tap(mcqOption);
    await tester.pumpAndSettle();

    // Quiz now has 2 questions
    expect(testQuiz.questions.length, 2);
    expect(find.text('Questions (2)'), findsOneWidget);
  });

  testWidgets('QuizEditorScreen switches question type dynamically',
      (WidgetTester tester) async {
    await tester.pumpWidget(buildSubject());
    await tester.pumpAndSettle();

    // Tap dropdown to change type to Sequencing
    final dropdown = find.byType(DropdownButtonFormField<String>);
    expect(dropdown, findsOneWidget);
    await tester.tap(dropdown);
    await tester.pumpAndSettle();

    // Select Sequencing
    final seqItem = find.text('Sequencing').last;
    await tester.tap(seqItem);
    await tester.pumpAndSettle();

    // Verify that the Sequence editor canvas is now rendered
    expect(testQuiz.questions.first.type, 'sequence');
    expect(find.text('Add Step / Item'), findsOneWidget);
  });
}
