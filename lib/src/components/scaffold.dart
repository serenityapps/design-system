import 'package:flutter/widgets.dart';

import '../theme.dart';
import '../tokens/spacing.dart';

/// Screen frame: a title header and a body, inside the safe area.
class SerenityScaffold extends StatelessWidget {
  const SerenityScaffold({
    super.key,
    required this.title,
    required this.body,
    this.actions = const [],
  });

  final String title;
  final Widget body;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final theme = SerenityTheme.of(context);
    return ColoredBox(
      color: theme.colors.background,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                SerenitySpacing.m,
                SerenitySpacing.m,
                SerenitySpacing.m,
                SerenitySpacing.s,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Semantics(
                      container: true,
                      header: true,
                      child: Text(
                        title,
                        style: theme.typography.title.copyWith(
                          color: theme.colors.onBackground,
                        ),
                      ),
                    ),
                  ),
                  ...actions,
                ],
              ),
            ),
            Expanded(child: body),
          ],
        ),
      ),
    );
  }
}
