import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/services/db/tables.dart';
import 'package:expense_manager_final/widgets/amount_keypad.dart';
import 'package:expense_manager_final/widgets/app_switch.dart';

import 'helpers/app_harness.dart';

void main() {
  Future<void> typePin(WidgetTester t, String pin) async {
    for (final String d in pin.split('')) {
      await t.tap(
        find.descendant(of: find.byType(AmountKeypad), matching: find.text(d)),
      );
      await settle(t, frames: 3);
    }
    await settle(t);
  }

  Future<void> openSettingsRow(WidgetTester t, String title) async {
    await t.tap(find.text('Settings'));
    await settle(t);
    await t.scrollUntilVisible(
      find.text(title),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    await t.tap(find.text(title));
    await settle(t);
  }

  testWidgets('locked app opens with the right PIN only', (
    WidgetTester t,
  ) async {
    final TestApp app = await pumpApp(
      t,
      onboarded: true,
      before: (TestApp app) async {
        app.pins.pin = '2580';
        await app.db.settingsDao.setAppLock(enabled: true);
      },
    );
    expect(find.text('Enter your PIN'), findsOneWidget);

    await typePin(t, '1111');
    expect(find.text('Wrong PIN. Try again.'), findsOneWidget);
    expect(find.text('Enter your PIN'), findsOneWidget);

    await typePin(t, '2580');
    expect(find.text('Enter your PIN'), findsNothing);
    expect(find.text('Overview'), findsOneWidget);
    await app.close(t);
  });

  testWidgets('turn on App lock from Settings with a new PIN', (
    WidgetTester t,
  ) async {
    final TestApp app = await pumpApp(t, onboarded: true);
    await openSettingsRow(t, 'App lock');
    expect(find.text('Require unlock'), findsOneWidget);
    expect(find.text('Change PIN'), findsNothing);

    await t.tap(find.byType(AppSwitch).last);
    await settle(t);
    expect(find.text('Choose a 4-digit PIN'), findsOneWidget);
    await typePin(t, '1234');
    expect(find.text('Enter it again'), findsOneWidget);
    await typePin(t, '1234');

    expect(find.text('Change PIN'), findsOneWidget);
    expect(find.text('Lock after'), findsOneWidget);
    expect(app.pins.pin, '1234');
    expect((await t.runAsync(app.db.settingsDao.get))!.appLockEnabled, isTrue);
    await app.close(t);
  });

  testWidgets('back up, then a bad restore file shows the error banner', (
    WidgetTester t,
  ) async {
    final TestApp app = await pumpApp(t, onboarded: true);
    await openSettingsRow(t, 'Backup & restore');
    expect(find.text('No backup yet'), findsOneWidget);

    await t.tap(find.text('Back up now'));
    await settle(t, frames: 20);
    expect(find.text('Last backup'), findsOneWidget);
    expect(find.text('Backup saved'), findsOneWidget);

    final File junk = File('${app.dir.path}/receipts.pdf')
      ..writeAsStringSync('%PDF-1.4');
    app.files.nextPick = (name: 'receipts.pdf', path: junk.path);
    await t.tap(find.text('Restore from file'));
    await settle(t);
    expect(find.text('Replace all data?'), findsOneWidget);
    await t.tap(find.text('Restore'));
    await settle(t, frames: 20);

    expect(find.text('Restore failed'), findsOneWidget);
    expect(find.textContaining('“receipts.pdf” isn\'t'), findsOneWidget);
    expect(find.text('Choose another file'), findsOneWidget);
    await app.close(t);
  });

  testWidgets('export sheet counts and shares a CSV', (WidgetTester t) async {
    final TestApp app = await pumpApp(
      t,
      onboarded: true,
      before: (TestApp app) async {
        final int cash = (await app.db.sourcesDao.getActive()).single.source.id;
        final int food = (await app.db.categoriesDao.getByKind(
          CategoryKind.expense,
        )).single.id;
        await app.db.transactionsDao.add(
          TransactionDraft(
            type: TransactionType.expense,
            amount: 1200,
            sourceId: cash,
            categoryId: food,
            occurredAt: DateTime.now(),
          ),
        );
      },
    );
    await openSettingsRow(t, 'Export to CSV');
    expect(find.text('Date range'), findsOneWidget);
    expect(
      find.textContaining('1 transaction · one .csv file'),
      findsOneWidget,
    );
    await t.tap(find.text('Export'));
    await settle(t, frames: 20);
    expect(app.files.shared, hasLength(1));
    expect(find.text('Date range'), findsNothing, reason: 'sheet closed');
    await app.close(t);
  });
}
