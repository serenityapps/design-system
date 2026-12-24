import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:serenity_ui/serenity_ui.dart';

Widget _host(Widget child) => SerenityApp(
  title: 'test',
  home: SerenityScaffold(
    title: 'Screen',
    body: Center(child: child),
  ),
);

void main() {
  testWidgets('button meets a11y guidelines and fires', (tester) async {
    final handle = tester.ensureSemantics();
    var taps = 0;
    await tester.pumpWidget(
      _host(SerenityButton(label: 'Convert', onPressed: () => taps++)),
    );

    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    await expectLater(tester, meetsGuideline(textContrastGuideline));

    await tester.tap(find.text('Convert'));
    expect(taps, 1);
    expect(find.bySemanticsLabel('Convert'), findsOneWidget);
    handle.dispose();
  });

  testWidgets('disabled button ignores taps', (tester) async {
    await tester.pumpWidget(
      _host(const SerenityButton(label: 'Off', onPressed: null)),
    );
    await tester.tap(find.text('Off'));
    expect(tester.takeException(), isNull);
  });

  testWidgets('list tile meets a11y guidelines and reads both lines', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    var taps = 0;
    await tester.pumpWidget(
      _host(
        SerenityListTile(
          title: 'Length',
          subtitle: 'Metres, feet, miles',
          onTap: () => taps++,
        ),
      ),
    );

    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    await expectLater(tester, meetsGuideline(textContrastGuideline));
    expect(
      find.bySemanticsLabel('Length, Metres, feet, miles'),
      findsOneWidget,
    );

    await tester.tap(find.text('Length'));
    expect(taps, 1);
    handle.dispose();
  });

  testWidgets('scaffold title is a semantic header', (tester) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(_host(const SizedBox()));
    final node = tester.getSemantics(find.text('Screen'));
    expect(node.flagsCollection.isHeader, isTrue);
    handle.dispose();
  });

  testWidgets('layout survives 200% text', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 2.0;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpWidget(
      _host(
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SerenityButton(label: 'Convert', onPressed: () {}),
            const SerenityListTile(title: 'Length', subtitle: 'Metres'),
          ],
        ),
      ),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('follows dark and high-contrast settings', (tester) async {
    tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(highContrast: true);
    addTearDown(tester.platformDispatcher.clearAllTestValues);

    late SerenityThemeData data;
    await tester.pumpWidget(
      SerenityApp(
        title: 'test',
        home: Builder(
          builder: (context) {
            data = SerenityTheme.of(context);
            return const SizedBox();
          },
        ),
      ),
    );
    expect(data.colors, same(SerenityColors.highContrastDark));
  });

  testWidgets('pushes and pops pages with the shared route', (tester) async {
    await tester.pumpWidget(
      SerenityApp(
        title: 'test',
        home: Builder(
          builder: (context) => SerenityScaffold(
            title: 'First',
            body: SerenityButton(
              label: 'Open',
              onPressed: () => Navigator.of(context).push(
                SerenityPageRoute<void>(
                  builder: (_) =>
                      const SerenityScaffold(title: 'Second', body: SizedBox()),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    expect(find.text('Second'), findsOneWidget);

    Navigator.of(tester.element(find.text('Second'))).pop();
    await tester.pumpAndSettle();
    expect(find.text('First'), findsOneWidget);
  });
}
