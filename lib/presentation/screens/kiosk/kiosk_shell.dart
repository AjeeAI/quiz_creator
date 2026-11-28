import 'package:flutter/material.dart';
import 'package:quiz_creator/core/theme/kiosk_theme.dart';

/// Shell wrapper for student / kiosk mode screens.
/// Enforces the kioskTheme (orange palette, larger typography)
/// and removes all author navigation chrome (NavigationRails, drawers, FABs).
class KioskShell extends StatelessWidget {
  const KioskShell({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: kioskTheme,
      child: child,
    );
  }
}
