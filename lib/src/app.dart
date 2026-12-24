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
      home: home,
      pageRouteBuilder: <T>(RouteSettings settings, WidgetBuilder builder) =>
          SerenityPageRoute<T>(settings: settings, builder: builder),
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
            child: ColoredBox(
              color: data.colors.background,
              child: child ?? const SizedBox.shrink(),
            ),
          ),
        );
      },
    );
  }
}

/// Page transition used by serenityapps: a short fade, or none when the
/// user asked the system to reduce motion.
class SerenityPageRoute<T> extends PageRouteBuilder<T> {
  SerenityPageRoute({required WidgetBuilder builder, super.settings})
    : super(
        pageBuilder: (context, _, _) => builder(context),
        transitionDuration: const Duration(milliseconds: 200),
        reverseTransitionDuration: const Duration(milliseconds: 150),
        transitionsBuilder: (context, animation, _, child) {
          if (MediaQuery.of(context).disableAnimations) return child;
          return FadeTransition(opacity: animation, child: child);
        },
      );
}
