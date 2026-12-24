import 'dart:ui' show Color;

/// Semantic color roles shared by every serenityapps app.
///
/// Apps never use raw colors: they read roles from [SerenityTheme].
class SerenityColors {
  const SerenityColors({
    required this.background,
    required this.surface,
    required this.surfaceVariant,
    required this.onBackground,
    required this.onSurface,
    required this.onSurfaceMuted,
    required this.primary,
    required this.onPrimary,
    required this.outline,
    required this.focus,
    required this.danger,
  });

  final Color background;
  final Color surface;
  final Color surfaceVariant;
  final Color onBackground;
  final Color onSurface;
  final Color onSurfaceMuted;
  final Color primary;
  final Color onPrimary;
  final Color outline;
  final Color focus;
  final Color danger;

  static const light = SerenityColors(
    background: Color(0xFFF7F8FA),
    surface: Color(0xFFFFFFFF),
    surfaceVariant: Color(0xFFEEF1F4),
    onBackground: Color(0xFF1B1F23),
    onSurface: Color(0xFF1B1F23),
    onSurfaceMuted: Color(0xFF55606B),
    primary: Color(0xFF2F5D7C),
    onPrimary: Color(0xFFFFFFFF),
    outline: Color(0xFF8A96A3),
    focus: Color(0xFF1D4ED8),
    danger: Color(0xFFB3261E),
  );

  static const dark = SerenityColors(
    background: Color(0xFF121417),
    surface: Color(0xFF1C1F24),
    surfaceVariant: Color(0xFF262A30),
    onBackground: Color(0xFFE8EAED),
    onSurface: Color(0xFFE8EAED),
    onSurfaceMuted: Color(0xFFA9B1BA),
    primary: Color(0xFF8EC1E3),
    onPrimary: Color(0xFF0B1A24),
    outline: Color(0xFF6B7682),
    focus: Color(0xFF93C5FD),
    danger: Color(0xFFF2B8B5),
  );

  static const highContrastLight = SerenityColors(
    background: Color(0xFFFFFFFF),
    surface: Color(0xFFFFFFFF),
    surfaceVariant: Color(0xFFF0F0F0),
    onBackground: Color(0xFF000000),
    onSurface: Color(0xFF000000),
    onSurfaceMuted: Color(0xFF2B2B2B),
    primary: Color(0xFF0B3A57),
    onPrimary: Color(0xFFFFFFFF),
    outline: Color(0xFF000000),
    focus: Color(0xFF0033CC),
    danger: Color(0xFF7A0000),
  );

  static const highContrastDark = SerenityColors(
    background: Color(0xFF000000),
    surface: Color(0xFF000000),
    surfaceVariant: Color(0xFF141414),
    onBackground: Color(0xFFFFFFFF),
    onSurface: Color(0xFFFFFFFF),
    onSurfaceMuted: Color(0xFFE0E0E0),
    primary: Color(0xFFBFE3FF),
    onPrimary: Color(0xFF000000),
    outline: Color(0xFFFFFFFF),
    focus: Color(0xFFFFD60A),
    danger: Color(0xFFFFB4AB),
  );
}
