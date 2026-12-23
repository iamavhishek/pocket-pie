import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/widgets/floating_nav_bar.dart';
import 'package:expense_manager_final/widgets/app_text_field.dart';

import 'helpers/app_harness.dart';

void main() {
  testWidgets('note has three lines, keeps line breaks and shows on one line '
      'in lists', (WidgetTester t) async {
    final TestApp app = await pumpApp(t, onboarded: true);
    await t.tap(find.byType(NavAddButton));
    await settle(t);
    await t.enterText(find.byType(TextField).first, '45');
    await settle(t);
    await tapVisible(t, find.text('Food'));

    final Finder note = find.widgetWithText(AppTextField, 'Add a note');
    expect(t.getSize(note).height, 88);
    expect(t.getSize(find.byType(PickerField).first).height, 48);
    final TextField field = t.widget<TextField>(
      find.descendant(of: note, matching: find.byType(TextField)),
    );
    expect(field.style!.fontSize, 14);
    expect(field.maxLines, 3);

    await t.enterText(
      find.descendant(of: note, matching: find.byType(TextField)),
      'Lunch\nwith team',
    );
    await settle(t);
    await tapVisible(t, find.text('Save expense'));
    await settle(t, frames: 20);
    expect(find.text('Lunch with team', findRichText: true), findsWidgets);
    await app.close(t);
  });
}
