// End-to-end run of the real app (real database, keystore, Face ID,
// files) on a simulator or device. System sheets (notification
// permission, share sheet, file picker) are outside Flutter and not
// driven here.
//
// Face ID on the iOS simulator: enroll it, and answer prompts with
//   xcrun simctl spawn <udid> notifyutil -p com.apple.BiometricKit_Sim.pearl.match
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/blocs/helper/bloc_widget.dart';
import 'package:expense_manager_final/main.dart';
import 'package:expense_manager_final/services/instance/instance.dart';
import 'package:expense_manager_final/services/instance/instances.dart';
import 'package:expense_manager_final/widgets/amount_keypad.dart';
import 'package:expense_manager_final/widgets/app_switch.dart';
import 'package:expense_manager_final/widgets/floating_nav_bar.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  /// Pumps frames for [ms] (the caret blinks, so never settles).
  Future<void> wait(WidgetTester t, [int ms = 800]) async {
    for (int i = 0; i < ms ~/ 50; i++) {
      await t.pump(const Duration(milliseconds: 50));
    }
  }

  Future<void> tapText(WidgetTester t, String text) async {
    await t.tap(find.text(text).last);
    await wait(t);
  }

  Future<void> pin(WidgetTester t, String digits) async {
    for (final String d in digits.split('')) {
      await t.tap(
        find.descendant(of: find.byType(AmountKeypad), matching: find.text(d)),
      );
      await wait(t, 200);
    }
    await wait(t);
  }

  testWidgets('full app on device', (WidgetTester t) async {
    final Instance instance = await makeInstance();
    // Start clean: earlier runs share the app's data folder.
    // ignore: avoid_print
    print("STEP 1: Start clean: earlier runs share the app's data folder");
    await instance.db.eraseAll();
    await instance.pinStore.clear();
    await t.pumpWidget(BlocInjector(instance: instance, child: const MyApp()));
    await wait(t, 1500);

    // Onboarding.
    // ignore: avoid_print
    print("STEP 2: Onboarding");
    await tapText(t, 'Get started');
    await tapText(t, 'Continue');
    await t.enterText(find.byType(TextField).first, 'Wallet');
    await t.enterText(find.byType(TextField).last, '100');
    await wait(t);
    await tapText(t, 'Continue');
    await tapText(t, 'Continue');
    await tapText(t, 'Not now');
    await wait(t, 1500);
    expect(find.text('Overview'), findsOneWidget);

    // Add an expense.
    // ignore: avoid_print
    print("STEP 3: Add an expense");
    await t.tap(find.byType(NavAddButton));
    await wait(t);
    await t.enterText(find.byType(TextField).first, '25');
    await wait(t);
    await tapText(t, 'Next');
    await tapText(t, 'Food');
    await tapText(t, 'Save expense');
    await wait(t, 1500);
    expect(find.text('\u2212\$25.00'), findsWidgets);

    // Turn on App lock with a PIN.
    // ignore: avoid_print
    print("STEP 4: Turn on App lock with a PIN");
    await tapText(t, 'Settings');
    await t.scrollUntilVisible(
      find.text('App lock'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    await tapText(t, 'App lock');
    await t.tap(find.byType(AppSwitch).last);
    await wait(t);
    await pin(t, '2580');
    await pin(t, '2580');
    expect(find.text('Change PIN'), findsOneWidget);
    expect(find.text('Face ID'), findsOneWidget, reason: 'Unlock with');
    expect(await instance.pinStore.verify('2580'), isTrue);

    // Lock immediately, background the app, come back: locked; the Face
    // ID prompt opens it (the host answers with a matching face).
    // ignore: avoid_print
    print("STEP 5: Lock on resume, unlock with Face ID");
    await tapText(t, 'Lock after');
    await tapText(t, 'Immediately');
    await wait(t);
    t.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    t.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    // No frames while hidden: wait on real time, not pumps.
    await Future<void>.delayed(const Duration(milliseconds: 300));
    t.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    t.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await wait(t, 300);
    expect(find.text('Enter your PIN'), findsOneWidget);
    for (
      int i = 0;
      i < 100 && find.text('Enter your PIN').evaluate().isNotEmpty;
      i++
    ) {
      await wait(t, 200);
    }
    expect(find.text('Enter your PIN'), findsNothing, reason: 'Face ID');

    // Backup to the real Backups folder.
    // ignore: avoid_print
    print("STEP 6: Backup to the real Backups folder");
    await t.tap(find.byTooltip('Back'));
    await wait(t);
    await t.scrollUntilVisible(
      find.text('Backup & restore'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    await tapText(t, 'Backup & restore');
    expect(find.text('No backup yet'), findsOneWidget);
    await tapText(t, 'Back up now');
    await wait(t, 2000);
    expect(find.text('Last backup'), findsOneWidget);
    final Directory dir = await instance.files.backupDir();
    final List<FileSystemEntity> files = dir.listSync();
    expect(
      files.whereType<File>().any((File f) => f.path.endsWith('.sqlite')),
      isTrue,
    );
    for (final FileSystemEntity f in files) {
      await f.delete();
    }

    // Erase: back to onboarding, PIN gone, lock off.
    // ignore: avoid_print
    print("STEP 7: Erase: back to onboarding, PIN gone, lock off");
    await t.tap(find.byTooltip('Back'));
    await wait(t);
    await t.scrollUntilVisible(
      find.text('Erase all data'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    await tapText(t, 'Erase all data');
    await t.enterText(find.byType(TextField).last, 'ERASE');
    await wait(t);
    await tapText(t, 'Erase');
    await wait(t, 1500);
    expect(find.text('Get started'), findsOneWidget);
    expect(await instance.pinStore.hasPin(), isFalse);
    expect((await instance.db.settingsDao.get()).appLockEnabled, isFalse);
  });
}
