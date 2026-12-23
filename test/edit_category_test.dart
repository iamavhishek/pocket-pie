import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/services/router/router.dart';
import 'package:expense_manager_final/services/router/router_path.dart';
import 'package:expense_manager_final/themes/app_colors.dart';
import 'package:expense_manager_final/widgets/app_icon.dart';
import 'package:expense_manager_final/widgets/choice_controls.dart';

import 'helpers/app_harness.dart';

void main() {
  testWidgets('delete is beside the title; the selected icon takes the color', (
    WidgetTester t,
  ) async {
    final TestApp app = await pumpApp(t, onboarded: true);
    GoRouter.of(rootNavigatorKey.currentContext!)
        .push<void>(RoutePath.categories);
    await settle(t);
    await t.tap(find.byTooltip('Edit Food'));
    await settle(t);

    final Finder delete = find.byTooltip('Delete category');
    final Rect title = t.getRect(find.text('Edit category'));
    expect(t.getCenter(delete).dy, closeTo(title.center.dy, 1));
    expect(t.getRect(delete).left, greaterThan(title.left));

    Color? selectedColor() => t
        .widget<AppIcon>(
          find.descendant(
            of: find.byWidgetPredicate(
              (Widget w) => w is ChoiceTile && w.selected,
            ),
            matching: find.byType(AppIcon),
          ),
        )
        .color;
    await t.tap(find.bySemanticsLabel('Color 5'));
    await settle(t);
    expect(selectedColor(), AppColors.light.category(4).fg);
    await t.tap(find.bySemanticsLabel('Color 4'));
    await settle(t);
    expect(selectedColor(), AppColors.light.category(3).fg);

    await t.tap(delete);
    await settle(t);
    expect(find.textContaining('Delete'), findsWidgets);
    await app.close(t);
  });
}
