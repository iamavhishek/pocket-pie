import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/services/router/router.dart';
import 'package:expense_manager_final/widgets/app_card.dart';
import 'package:expense_manager_final/widgets/empty_state.dart';
import 'package:expense_manager_final/widgets/floating_nav_bar.dart';

import 'helpers/app_harness.dart';

void main() {
  testWidgets('empty Activity shows a card; FAB tooltip is above the button', (
    WidgetTester t,
  ) async {
    final TestApp app = await pumpApp(t, onboarded: true);
    GoRouter.of(rootNavigatorKey.currentContext!).go('/activity');
    await settle(t);

    final Finder card = find.ancestor(
      of: find.byType(EmptyState),
      matching: find.byType(AppCard),
    );
    final Rect r = t.getRect(card);
    expect(r.left, 16);
    expect(r.right, t.view.physicalSize.width / t.view.devicePixelRatio - 16);
    expect(r.bottom, lessThan(t.getRect(find.byType(FloatingNavBar)).top));

    await t.longPress(find.byType(NavAddButton));
    await t.pump(const Duration(milliseconds: 300));
    expect(
      t.getRect(find.text('Add transaction')).bottom,
      lessThan(t.getRect(find.byType(NavAddButton)).top),
    );
    await t.pump(const Duration(seconds: 3));
    await settle(t);

    // A short screen scrolls instead of overflowing.
    t.view.physicalSize = const Size(320, 320);
    await settle(t);
    expect(t.takeException(), isNull);
    await app.close(t);
  });
}
