/// Responsive layout breakpoints in logical pixels (dp).
/// These are the ONLY values used for layout decisions.
/// Never hardcode a pixel number for layout in a widget — always reference Breakpoints.*
class Breakpoints {
  Breakpoints._();

  /// < 600 dp — phone (e.g. Redmi 15C ~450 dp)
  static const double compact = 0;

  /// 600–840 dp — small tablet / foldable
  static const double medium = 600;

  /// > 840 dp — large tablet / Windows desktop
  static const double expanded = 840;
}
