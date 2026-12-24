import 'dart:math' as math;
import 'dart:ui' show Color;

import 'package:flutter_test/flutter_test.dart';
import 'package:serenity_ui/serenity_ui.dart';

double _channel(double c) =>
    c <= 0.03928 ? c / 12.92 : math.pow((c + 0.055) / 1.055, 2.4).toDouble();

double _luminance(Color color) =>
    0.2126 * _channel(color.r) +
    0.7152 * _channel(color.g) +
    0.0722 * _channel(color.b);

/// WCAG 2 contrast ratio between two opaque colors.
double contrast(Color a, Color b) {
  final la = _luminance(a);
  final lb = _luminance(b);
  final hi = math.max(la, lb);
  final lo = math.min(la, lb);
  return (hi + 0.05) / (lo + 0.05);
}

void main() {
  final palettes = {
    'light': (SerenityColors.light, 4.5),
    'dark': (SerenityColors.dark, 4.5),
    'highContrastLight': (SerenityColors.highContrastLight, 7.0),
    'highContrastDark': (SerenityColors.highContrastDark, 7.0),
  };

  for (final entry in palettes.entries) {
    final (c, minimum) = entry.value;
    test('${entry.key}: text roles meet ${minimum}:1', () {
      final pairs = {
        'onBackground/background': (c.onBackground, c.background),
        'onSurface/surface': (c.onSurface, c.surface),
        'onSurfaceMuted/surface': (c.onSurfaceMuted, c.surface),
        'onSurfaceMuted/background': (c.onSurfaceMuted, c.background),
        'onPrimary/primary': (c.onPrimary, c.primary),
        'primary/surface': (c.primary, c.surface),
        'danger/surface': (c.danger, c.surface),
      };
      for (final pair in pairs.entries) {
        final ratio = contrast(pair.value.$1, pair.value.$2);
        expect(
          ratio,
          greaterThanOrEqualTo(minimum),
          reason: '${pair.key} is ${ratio.toStringAsFixed(2)}:1',
        );
      }
    });

    test('${entry.key}: focus ring and outline meet 3:1', () {
      expect(contrast(c.focus, c.surface), greaterThanOrEqualTo(3));
      expect(contrast(c.outline, c.surface), greaterThanOrEqualTo(3));
    });
  }
}
