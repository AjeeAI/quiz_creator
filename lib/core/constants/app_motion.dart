import 'package:flutter/material.dart';

/// M3 motion tokens. Use these instead of raw Duration values.
class AppMotion {
  AppMotion._();

  /// 500 ms — screen transitions, sidebar open/close.
  static const Duration emphasized = Duration(milliseconds: 500);

  /// 400 ms — sheets and dialogs entering.
  static const Duration emphasizedDecelerate = Duration(milliseconds: 400);

  /// 200 ms — sheets and dialogs exiting.
  static const Duration emphasizedAccelerate = Duration(milliseconds: 200);

  /// 300 ms — state changes, color transitions.
  static const Duration standard = Duration(milliseconds: 300);

  /// 250 ms — items appearing.
  static const Duration standardDecelerate = Duration(milliseconds: 250);

  /// 150 ms — drag lift shadow animation.
  static const Duration quick = Duration(milliseconds: 150);

  // ── Curves ────────────────────────────────────────────────────────────────
  static const Curve curveEmphasized = Curves.easeInOutCubicEmphasized;
  static const Curve curveStandard   = Curves.easeInOutCubic;
  static const Curve curveDecelerate = Curves.easeOutCubic;
  static const Curve curveAccelerate = Curves.easeInCubic;
}
