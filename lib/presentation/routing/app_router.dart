import 'package:go_router/go_router.dart';
import '../screens/mode_selection/mode_selection_screen.dart';
import '../screens/author/author_shell.dart';
import '../screens/author/library/quiz_library_screen.dart';
import '../screens/author/editor/quiz_editor_screen.dart';
import '../screens/author/reports/reports_screen.dart';
import '../screens/author/settings/settings_screen.dart';
import '../screens/kiosk/kiosk_shell.dart';
import '../screens/kiosk/entry/kiosk_entry_screen.dart';
import '../screens/kiosk/player/kiosk_player_screen.dart';
import '../screens/kiosk/results/kiosk_results_screen.dart';

/// Centralized declarative routing via GoRouter.
/// Supports clean deep linking, route separation, and shell wrappers.
final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    // Mode selection screen (unlocked root)
    GoRoute(
      path: '/',
      builder: (context, state) => const ModeSelectionScreen(),
    ),

    // ── Author Mode Shell ──────────────────────────────────────────────────
    ShellRoute(
      builder: (context, state, child) {
        return AuthorShell(
          currentLocation: state.uri.path,
          child: child,
        );
      },
      routes: [
        GoRoute(
          path: '/author/library',
          builder: (context, state) => const QuizLibraryScreen(),
        ),
        GoRoute(
          path: '/author/editor/:quizUuid',
          builder: (context, state) {
            final quizUuid = state.pathParameters['quizUuid']!;
            return QuizEditorScreen(quizUuid: quizUuid);
          },
        ),
        GoRoute(
          path: '/author/reports',
          builder: (context, state) => const ReportsScreen(),
        ),
        GoRoute(
          path: '/author/settings',
          builder: (context, state) => const SettingsScreen(),
        ),
      ],
    ),

    // ── Kiosk / Student Shell ──────────────────────────────────────────────
    ShellRoute(
      builder: (context, state, child) {
        return KioskShell(child: child);
      },
      routes: [
        GoRoute(
          path: '/kiosk/entry',
          builder: (context, state) => const KioskEntryScreen(),
        ),
        GoRoute(
          path: '/kiosk/player/:attemptUuid',
          builder: (context, state) {
            final attemptUuid = state.pathParameters['attemptUuid']!;
            return KioskPlayerScreen(attemptUuid: attemptUuid);
          },
        ),
        GoRoute(
          path: '/kiosk/results/:attemptUuid',
          builder: (context, state) {
            final attemptUuid = state.pathParameters['attemptUuid']!;
            return KioskResultsScreen(attemptUuid: attemptUuid);
          },
        ),
      ],
    ),
  ],
);
