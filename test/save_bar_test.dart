import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/widgets/floating_nav_bar.dart';
import 'package:expense_manager_final/widgets/screen_header.dart';

import 'helpers/app_harness.dart';

void main() {
  testWidgets('save button stays in the bottom bar for every type', (
    WidgetTester t,
  ) async {
    final TestApp app = await pumpApp(t, onboarded: true);
    t.view.physicalSize = const Size(390, 560);
    await settle(t);
    await t.tap(find.byType(NavAddButton));
    await settle(t);
    Finder inBar(String label) => find.descendant(
      of: find.byType(StickyFoot),
      matching: find.text(label),
    );

    // One button at a time: Next while typing the amount, then save.
    expect(inBar('Next'), findsOneWidget);
    expect(find.text('Save expense'), findsNothing);
    await t.tap(inBar('Next'));
    await settle(t);
    final Offset at = t.getCenter(inBar('Save expense'));

    await t.drag(find.byType(ListView).last, const Offset(0, -300));
    await settle(t);
    expect(t.getCenter(inBar('Save expense')), at);

    // Saving an incomplete form scrolls back to what is missing.
    await t.tap(inBar('Save expense'));
    await settle(t, frames: 20);
    expect(find.textContaining('Enter an amount').hitTestable(), findsWidgets);

    await t.tap(find.text('Income'));
    await settle(t);
    expect(t.getCenter(inBar('Save income')), at);
    await t.tap(find.text('Transfer').first);
    await settle(t);
    expect(inBar('Transfer'), findsOneWidget);
    await app.close(t);
  });
}
