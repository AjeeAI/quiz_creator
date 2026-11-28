import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'data/isar/isar_provider.dart';
import 'core/theme/author_theme.dart';
import 'presentation/routing/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize offline Isar NoSQL database singleton
  final isar = await openIsar();

  runApp(
    ProviderScope(
      overrides: [
        isarProvider.overrideWithValue(isar),
      ],
      child: const QuizCreatorApp(),
    ),
  );
}

class QuizCreatorApp extends StatelessWidget {
  const QuizCreatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'QuizCreator',
      debugShowCheckedModeBanner: false,
      theme: authorTheme, // Default base theme; KioskShell overrides dynamically
      routerConfig: appRouter,
    );
  }
}
