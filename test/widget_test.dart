import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:quiz_creator/core/theme/author_theme.dart';
import 'package:quiz_creator/presentation/screens/mode_selection/mode_selection_screen.dart';

void main() {
  testWidgets('ModeSelectionScreen renders author and student entry buttons',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: authorTheme,
        home: const ModeSelectionScreen(),
      ),
    );

    expect(find.text('QuizCreator'), findsOneWidget);
    expect(find.text('Teacher / Author Mode'), findsOneWidget);
    expect(find.text('Student / Kiosk Mode'), findsOneWidget);
  });
}
