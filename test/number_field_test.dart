import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:serenity_ui/serenity_ui.dart';

Widget _host(Widget child) => SerenityApp(
  title: 'test',
  home: SerenityScaffold(
    title: 'Screen',
    body: Padding(padding: const EdgeInsets.all(16), child: child),
  ),
);

void main() {
  testWidgets('accepts numbers with either separator and reports changes', (
    tester,
  ) async {
    final controller = TextEditingController();
    addTearDown(controller.dispose);
    final changes = <String>[];
    await tester.pumpWidget(
      _host(
        SerenityNumberField(
          label: 'Value',
          controller: controller,
          onChanged: changes.add,
        ),
      ),
    );

    await tester.enterText(find.byType(EditableText), '-12,5');
    expect(controller.text, '-12,5');
    await tester.enterText(find.byType(EditableText), '3.75');
    expect(controller.text, '3.75');
    expect(changes, ['-12,5', '3.75']);
  });

  testWidgets('rejects letters and a second separator', (tester) async {
    final controller = TextEditingController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      _host(SerenityNumberField(label: 'Value', controller: controller)),
    );
    await tester.enterText(find.byType(EditableText), '12');
    await tester.enterText(find.byType(EditableText), '12a');
    expect(controller.text, '12');
    await tester.enterText(find.byType(EditableText), '1.2.3');
    expect(controller.text, '12');
  });

  testWidgets('no minus sign when negatives are off', (tester) async {
    final controller = TextEditingController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      _host(
        SerenityNumberField(
          label: 'Value',
          controller: controller,
          allowNegative: false,
        ),
      ),
    );
    await tester.enterText(find.byType(EditableText), '-4');
    expect(controller.text, isEmpty);
  });

  testWidgets('is a labeled text field and shows its error', (tester) async {
    final handle = tester.ensureSemantics();
    final controller = TextEditingController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      _host(
        SerenityNumberField(
          label: 'Value',
          controller: controller,
          errorText: 'Enter a number',
        ),
      ),
    );
    final node = tester.getSemantics(find.bySemanticsLabel('Value'));
    expect(node.flagsCollection.isTextField, isTrue);
    expect(find.text('Enter a number'), findsOneWidget);
    await expectLater(tester, meetsGuideline(textContrastGuideline));
    handle.dispose();
  });
}
