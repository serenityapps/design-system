import 'package:flutter/widgets.dart';

import 'theme.dart';

/// Root widget for serenityapps apps.
///
/// Follows the system's light, dark and high-contrast settings and applies
/// the shared text style. Wraps [WidgetsApp], so apps don't depend on
/// Material or Cupertino.
class SerenityApp extends StatelessWidget {
  const SerenityApp({
    super.key,
    required this.title,
    required this.home,
    this.localizationsDelegates,
    this.supportedLocales = const [Locale('en')],
    this.locale,
  });

  final String title;
  final Widget home;
  final Iterable<LocalizationsDelegate<dynamic>>? localizationsDelegates;
  final Iterable<Locale> supportedLocales;
  final Locale? locale;

  @override
  Widget build(BuildContext context) {
    return WidgetsApp(
      title: title,
      color: const Color(0xFF2F5D7C),
      locale: locale,
      localizationsDelegates: localizationsDelegates,
      supportedLocales: supportedLocales,
      builder: (context, child) {
        final media = MediaQuery.of(context);
        final data = SerenityThemeData.resolve(
          brightness: media.platformBrightness,
          highContrast: media.highContrast,
        );
        return SerenityTheme(
          data: data,
          child: DefaultTextStyle(
            style: data.typography.body.copyWith(color: data.colors.onSurface),
            child: ColoredBox(color: data.colors.background, child: home),
          ),
        );
      },
    );
  }
}
