import 'package:flutter/widgets.dart';

import 'tokens/colors.dart';
import 'tokens/typography.dart';

/// The full set of design tokens in effect for a subtree.
@immutable
class SerenityThemeData {
  const SerenityThemeData({
    required this.colors,
    this.typography = SerenityTypography.standard,
  });

  final SerenityColors colors;
  final SerenityTypography typography;

  /// Picks the palette for the platform's brightness and contrast settings.
  factory SerenityThemeData.resolve({
    required Brightness brightness,
    required bool highContrast,
  }) {
    final dark = brightness == Brightness.dark;
    final colors = highContrast
        ? (dark
              ? SerenityColors.highContrastDark
              : SerenityColors.highContrastLight)
        : (dark ? SerenityColors.dark : SerenityColors.light);
    return SerenityThemeData(colors: colors);
  }
}

/// Provides [SerenityThemeData] to descendants.
class SerenityTheme extends InheritedWidget {
  const SerenityTheme({super.key, required this.data, required super.child});

  final SerenityThemeData data;

  static SerenityThemeData of(BuildContext context) {
    final theme = context.dependOnInheritedWidgetOfExactType<SerenityTheme>();
    assert(theme != null, 'No SerenityTheme above this context');
    return theme!.data;
  }

  @override
  bool updateShouldNotify(SerenityTheme oldWidget) => data != oldWidget.data;
}
