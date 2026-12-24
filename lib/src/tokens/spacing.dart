/// Spacing scale, in logical pixels.
abstract final class SerenitySpacing {
  static const double xs = 4;
  static const double s = 8;
  static const double m = 16;
  static const double l = 24;
  static const double xl = 32;
}

/// Corner radii, in logical pixels.
abstract final class SerenityRadius {
  static const double s = 8;
  static const double m = 12;
  static const double l = 20;
}

/// Minimum touch target. 48 covers Android; iOS asks for 44.
const double serenityMinTouchTarget = 48;
