import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/services/db/tables.dart';
import 'package:expense_manager_final/widgets/amount_keypad.dart';
import 'package:expense_manager_final/widgets/floating_nav_bar.dart';

import 'helpers/app_harness.dart';

void main() {
  testWidgets('first launch shows onboarding welcome', (WidgetTester t) async {
    final TestApp app = await pumpApp(t);
    expect(find.text('Get started'), findsOneWidget);

    await t.tap(find.text('Get started'));
    await settle(t);
    expect(find.text('Choose your currency'), findsOneWidget);
    await app.close(t);
  });

  testWidgets('returning user lands on Home with the tab bar', (
    WidgetTester t,
  ) async {
    final TestApp app = await pumpApp(t, onboarded: true);
    expect(find.text('Overview'), findsOneWidget);
    expect(find.text('Activity'), findsOneWidget);

    await t.tap(find.text('Settings'));
    await settle(t);
    expect(find.text('Settings'), findsWidgets);
    await app.close(t);
  });

  testWidgets('adding an expense updates Home', (WidgetTester t) async {
    final TestApp app = await pumpApp(t, onboarded: true);
    expect(find.text('No spending yet'), findsOneWidget);

    await t.tap(find.byType(NavAddButton));
    await settle(t);
    expect(find.text('New transaction'), findsOneWidget);

    expect(find.byType(AmountKeypad), findsNothing);
    expect(t.testTextInput.isVisible, isTrue, reason: 'system keyboard');
    await t.enterText(find.byType(TextField).first, '12');
    await settle(t);
    await t.tap(find.text('Next'));
    await settle(t);
    expect(t.testTextInput.isVisible, isFalse);
    await t.tap(find.text('Food'));
    await settle(t);
    expect(find.text('Cash'), findsOneWidget);
    await tapVisible(t, find.text('Save expense'));
    await settle(t);

    expect(find.text('Overview'), findsOneWidget);
    expect(find.text('Recent'), findsOneWidget);
    expect(find.text('\u2212\$12.00'), findsWidgets);
    expect(find.text('No spending yet'), findsNothing);
    await app.close(t);
  });

  testWidgets('delete from detail, then Undo restores it', (
    WidgetTester t,
  ) async {
    final TestApp app = await pumpApp(t, onboarded: true);
    await t.runAsync(() async {
      final int cash = (await app.db.sourcesDao.getActive()).single.source.id;
      final int food = (await app.db.categoriesDao.getByKind(
        CategoryKind.expense,
      )).single.id;
      await app.db.transactionsDao.add(
        TransactionDraft(
          type: TransactionType.expense,
          amount: 1240,
          sourceId: cash,
          categoryId: food,
          occurredAt: DateTime.now(),
          note: 'Lunch',
        ),
      );
    });
    await t.tap(find.text('Activity'));
    await settle(t);
    expect(find.text('Lunch'), findsOneWidget);

    await t.tap(find.text('Lunch'));
    await settle(t);
    await t.tap(find.text('Delete'));
    await settle(t);
    // Let the detail page finish its pop transition.
    await t.pump(const Duration(milliseconds: 600));
    expect(find.text('Transaction deleted'), findsOneWidget);
    expect(find.text('No transactions yet'), findsOneWidget);

    await t.tap(find.text('Undo'));
    await settle(t);
    expect(find.text('Lunch'), findsOneWidget);
    await app.close(t);
  });

  testWidgets('erase, then onboarding again shows fresh Home and Activity', (
    WidgetTester t,
  ) async {
    final TestApp app = await pumpApp(t, onboarded: true);
    await t.tap(find.text('Settings'));
    await settle(t);
    await t.drag(find.byType(ListView).last, const Offset(0, -600));
    await settle(t);
    await t.tap(find.text('Erase all data'));
    await settle(t);
    await t.enterText(find.byType(TextField).last, 'ERASE');
    await settle(t);
    await t.tap(find.text('Erase'));
    await settle(t);
    expect(find.text('Get started'), findsOneWidget);

    await t.tap(find.text('Get started'));
    await settle(t);
    await t.tap(find.text('Continue'));
    await settle(t);
    await t.enterText(find.byType(TextField).first, 'Wallet');
    await t.enterText(find.byType(TextField).last, '25');
    await settle(t);
    await t.tap(find.text('Continue'));
    await settle(t);
    await t.tap(find.text('Continue'));
    await settle(t);
    await t.tap(find.text('Not now'));
    await settle(t);

    expect(find.text('Overview'), findsOneWidget);
    expect(find.textContaining(r'$25', findRichText: true), findsWidgets);
    await t.tap(find.text('Activity'));
    await settle(t);
    expect(find.text('No transactions yet'), findsOneWidget);
    await app.close(t);
  });

  testWidgets('New chip adds a category and selects it', (
    WidgetTester t,
  ) async {
    final TestApp app = await pumpApp(t, onboarded: true);
    await t.tap(find.byType(NavAddButton));
    await settle(t);
    await t.enterText(find.byType(TextField).first, '1');
    await settle(t);
    await t.tap(find.text('Next'));
    await settle(t);
    await t.tap(find.text('New'));
    await settle(t);
    await t.enterText(find.byType(TextField).last, 'Coffee');
    await settle(t);
    await t.tap(find.text('Save category'));
    await settle(t, frames: 20);
    expect(find.text('Coffee'), findsOneWidget);
    await tapVisible(t, find.text('Save expense'));
    await settle(t, frames: 20);
    expect(find.text('Overview'), findsOneWidget);
    final List<String> names = (await t.runAsync(
      () async => (await app.db.transactionsDao.getFiltered())
          .map((TransactionDetail d) => d.category?.name ?? '')
          .toList(),
    ))!;
    expect(names, <String>['Coffee']);
    await app.close(t);
  });
}
