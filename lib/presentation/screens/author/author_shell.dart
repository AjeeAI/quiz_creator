import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/layout_breakpoints.dart';

/// The responsive adaptive scaffold for Author Mode.
/// - On compact screens (<600dp, e.g. Redmi 15C): uses AppBar with Drawer.
/// - On medium/expanded screens (>=600dp): uses NavigationRail on the left.
class AuthorShell extends StatelessWidget {
  const AuthorShell({
    super.key,
    required this.child,
    required this.currentLocation,
  });

  final Widget child;
  final String currentLocation;

  int _calculateSelectedIndex() {
    if (currentLocation.startsWith('/author/library') ||
        currentLocation.startsWith('/author/editor')) {
      return 0;
    }
    if (currentLocation.startsWith('/author/reports')) {
      return 1;
    }
    if (currentLocation.startsWith('/author/settings')) {
      return 2;
    }
    return 0;
  }

  void _onDestinationSelected(BuildContext context, int index) {
    switch (index) {
      case 0:
        context.go('/author/library');
        break;
      case 1:
        context.go('/author/reports');
        break;
      case 2:
        context.go('/author/settings');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isCompact = width < Breakpoints.medium;
    final selectedIndex = _calculateSelectedIndex();

    if (isCompact) {
      // ── Phone Layout (< 600 dp) ──────────────────────────────────────────
      return Scaffold(
        appBar: AppBar(
          title: const Text('QuizCreator'),
          actions: [
            IconButton(
              icon: const Icon(Icons.exit_to_app),
              tooltip: 'Exit to Mode Selection',
              onPressed: () => context.go('/'),
            ),
          ],
        ),
        drawer: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              DrawerHeader(
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primaryContainer,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Icon(
                      Icons.school,
                      size: 40,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Teacher Portal',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: Theme.of(context)
                                .colorScheme
                                .onPrimaryContainer,
                          ),
                    ),
                    Text(
                      'Author Mode',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              ListTile(
                leading: const Icon(Icons.library_books_outlined),
                title: const Text('Quiz Library'),
                selected: selectedIndex == 0,
                onTap: () {
                  Navigator.of(context).pop();
                  _onDestinationSelected(context, 0);
                },
              ),
              ListTile(
                leading: const Icon(Icons.bar_chart_outlined),
                title: const Text('Reports & Grading'),
                selected: selectedIndex == 1,
                onTap: () {
                  Navigator.of(context).pop();
                  _onDestinationSelected(context, 1);
                },
              ),
              ListTile(
                leading: const Icon(Icons.settings_outlined),
                title: const Text('Settings'),
                selected: selectedIndex == 2,
                onTap: () {
                  Navigator.of(context).pop();
                  _onDestinationSelected(context, 2);
                },
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.logout),
                title: const Text('Switch Mode'),
                onTap: () {
                  Navigator.of(context).pop();
                  context.go('/');
                },
              ),
            ],
          ),
        ),
        body: child,
      );
    }

    // ── Tablet / Large Screen Layout (>= 600 dp) ───────────────────────────
    final isExpanded = width >= Breakpoints.expanded;

    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: selectedIndex,
            extended: isExpanded,
            onDestinationSelected: (index) =>
                _onDestinationSelected(context, index),
            leading: Padding(
              padding: const EdgeInsets.symmetric(vertical: 16.0),
              child: Icon(
                Icons.school,
                color: Theme.of(context).colorScheme.primary,
                size: 32,
              ),
            ),
            trailing: Expanded(
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 16.0),
                  child: IconButton(
                    icon: const Icon(Icons.exit_to_app),
                    tooltip: 'Switch Mode',
                    onPressed: () => context.go('/'),
                  ),
                ),
              ),
            ),
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.library_books_outlined),
                selectedIcon: Icon(Icons.library_books),
                label: Text('Library'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.bar_chart_outlined),
                selectedIcon: Icon(Icons.bar_chart),
                label: Text('Reports'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.settings_outlined),
                selectedIcon: Icon(Icons.settings),
                label: Text('Settings'),
              ),
            ],
          ),
          const VerticalDivider(thickness: 1, width: 1),
          Expanded(child: child),
        ],
      ),
    );
  }
}
