import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/widgets/floating_nav_bar.dart';

import 'helpers/app_harness.dart';

void main() {
  testWidgets('Add sits in the nav row on every tab, also on small screens', (
    WidgetTester t,
  ) async {
    final TestApp app = await pumpApp(t, onboarded: true);
    t.view.devicePixelRatio = 1;
    t.view.physicalSize = const Size(320, 640);
    await settle(t);
    Finder tab(String label) => find.descendant(
      of: find.byType(FloatingNavBar),
      matching: find.text(label),
    );
    for (final String name in <String>[
      'Home',
      'Activity',
      'Sources',
      'Settings',
    ]) {
      await t.tap(tab(name));
      await settle(t);
      final Rect add = t.getRect(find.byType(NavAddButton));
      expect(add.size, const Size(59, 59));
      expect(add.right, 320 - 12);
      expect(t.getRect(tab('Settings')).right, lessThan(add.left));
      expect(t.takeException(), isNull);
    }
    await t.tap(find.byType(NavAddButton));
    await settle(t);
    expect(find.text('New transaction'), findsOneWidget);
    await app.close(t);
  });
}
