import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/widgets/screen_header.dart';

import 'helpers/app_harness.dart';

void main() {
  testWidgets('tab titles stay in place while the content scrolls', (
    WidgetTester t,
  ) async {
    final TestApp app = await pumpApp(t, onboarded: true);
    // Short screen, so every tab has something to scroll.
    t.view.physicalSize = const Size(390, 400);
    await settle(t);
    for (final String tab in <String>[
      'Home',
      'Activity',
      'Sources',
      'Settings',
    ]) {
      await t.tap(find.text(tab).last);
      await settle(t);
      final Finder header = find.byType(RootHeader);
      expect(header, findsOneWidget, reason: tab);
      final Offset before = t.getTopLeft(header);
      await t.dragFrom(const Offset(195, 250), const Offset(0, -120));
      await settle(t);
      expect(t.getTopLeft(header), before, reason: tab);
      expect(t.takeException(), isNull, reason: tab);
    }
    await app.close(t);
  });
}
