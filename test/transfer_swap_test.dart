import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/services/db/tables.dart';
import 'package:expense_manager_final/widgets/floating_nav_bar.dart';

import 'helpers/app_harness.dart';

void main() {
  testWidgets('swap button does not cover the balances', (
    WidgetTester t,
  ) async {
    final TestApp app = await pumpApp(
      t,
      onboarded: true,
      before: (TestApp a) => a.db.sourcesDao.add(
        name: 'Bank account',
        type: SourceType.bank,
        openingBalance: 2170050,
      ),
    );
    await t.tap(find.byType(NavAddButton));
    await settle(t);
    await t.enterText(find.byType(TextField).first, '45');
    await settle(t);
    await t.tap(find.text('Transfer').last);
    await settle(t, frames: 20);

    final Rect swap = t.getRect(
      find.bySemanticsLabel('Swap from and to').first,
    );
    final Finder balances = find.textContaining(' → ', findRichText: true);
    expect(balances, findsWidgets);
    for (final Element e in balances.evaluate()) {
      final Rect r = t.getRect(find.byElementPredicate((Element x) => x == e));
      expect(r.overlaps(swap), isFalse, reason: '$r under $swap');
    }
    await app.close(t);
  });
}
