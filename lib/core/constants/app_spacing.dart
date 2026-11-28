/// Spacing scale — all values are multiples of 4 dp (Material baseline).
/// Use these constants instead of raw SizedBox/padding values.
class AppSpacing {
  AppSpacing._();

  static const double space2  = 2;
  static const double space4  = 4;
  static const double space8  = 8;
  static const double space12 = 12;
  static const double space16 = 16;
  static const double space24 = 24;
  static const double space32 = 32;
  static const double space48 = 48;

  /// Minimum touch target size per Material guidelines.
  static const double minTouchTarget = 48;

  /// Minimum interactive element height in kiosk mode (extra buffer for finger imprecision).
  static const double kioskMinTouchTarget = 56;
}
