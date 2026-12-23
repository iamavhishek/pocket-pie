import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/services/router/router.dart';
import 'package:expense_manager_final/services/router/router_path.dart';
import 'package:expense_manager_final/widgets/app_sheet.dart';

import 'helpers/app_harness.dart';

void main() {
  testWidgets('New category content stays between title and buttons with the '
      'keyboard open', (WidgetTester t) async {
    final TestApp app = await pumpApp(t, onboarded: true);
    GoRouter.of(rootNavigatorKey.currentContext!)
        .push<void>(RoutePath.categories);
    await settle(t);
    await t.tap(find.byTooltip('New category'));
    await settle(t);
    t.view.viewInsets = const FakeViewPadding(bottom: 320);
    await settle(t);

    final Finder scroll = find.descendant(
      of: find.byType(SheetScaffold),
      matching: find.byType(SingleChildScrollView),
    );
    expect(t.widget<SingleChildScrollView>(scroll).clipBehavior, Clip.hardEdge);
    final Rect area = t.getRect(scroll);
    final Rect save = t.getRect(find.text('Save category'));
    expect(area.top, greaterThan(t.getRect(find.text('New category')).bottom));
    expect(area.bottom, lessThan(save.top));
    expect(save.bottom, lessThan(844 - 320), reason: 'above the keyboard');

    // Every choice can be reached, and picking one closes the keyboard.
    await t.ensureVisible(find.bySemanticsLabel('Color 6'));
    await settle(t);
    await t.tap(find.bySemanticsLabel('Color 6'));
    await settle(t);
    expect(t.testTextInput.isVisible, isFalse);
    expect(t.takeException(), isNull);
    await app.close(t);
  });
}
