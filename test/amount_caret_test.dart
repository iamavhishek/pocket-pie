import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/screens/add_transaction/widget/amount_display.dart';
import 'package:expense_manager_final/widgets/floating_nav_bar.dart';

import 'helpers/app_harness.dart';

void main() {
  testWidgets('caret is before the hint 0, then after the typed amount', (
    WidgetTester t,
  ) async {
    final TestApp app = await pumpApp(t, onboarded: true);
    await t.tap(find.byType(NavAddButton));
    await settle(t);
    Finder inAmount(Finder f) =>
        find.descendant(of: find.byType(AmountDisplay), matching: f);
    final Finder caret = inAmount(
      find.byWidgetPredicate((Widget w) => '${w.runtimeType}' == '_Caret'),
    );

    expect(
      t.getCenter(caret).dx,
      lessThan(t.getTopLeft(inAmount(find.text('0'))).dx),
    );
    expect(
      t.widget<InkWell>(inAmount(find.byType(InkWell))).focusColor,
      Colors.transparent,
    );

    await t.enterText(find.byType(TextField).first, '45');
    await settle(t);
    expect(inAmount(find.text('0')), findsNothing);
    expect(
      t.getCenter(caret).dx,
      greaterThan(t.getTopRight(inAmount(find.text(r'$45'))).dx),
    );
    await app.close(t);
  });
}
