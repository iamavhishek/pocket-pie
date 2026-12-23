import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/blocs/helper/bloc_widget.dart';
import 'package:expense_manager_final/main.dart';
import 'package:expense_manager_final/services/db/app_database.dart';
import 'package:expense_manager_final/services/db/tables.dart';
import 'package:expense_manager_final/services/instance/instance.dart';

import 'fakes.dart';

/// Lets drift's real async work finish between frames. Avoids
/// pumpAndSettle where a caret keeps animating.
Future<void> settle(WidgetTester tester, {int frames = 10}) async {
  for (int i = 0; i < frames; i++) {
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pump(const Duration(milliseconds: 50));
  }
}

/// The running app's database and fake device services.
class TestApp {
  TestApp(this.db, this.dir) : files = FakeFileService(dir);

  final AppDatabase db;
  final Directory dir;
  final FakePinStore pins = FakePinStore();
  final FakeBiometrics biometrics = FakeBiometrics();
  final FakeFileService files;
  final FakeReminderService reminders = FakeReminderService();

  Instance get instance => Instance(
    db: db,
    pinStore: pins,
    biometrics: biometrics,
    files: files,
    reminders: reminders,
  );

  Future<void> close(WidgetTester tester) => tester.runAsync(() async {
    await db.close();
    if (dir.existsSync()) await dir.delete(recursive: true);
  });
}

/// Pumps the whole app on a phone-sized screen. [onboarded] seeds Cash
/// ($50) and Food. [before] runs on the app (DB, fakes) before the first
/// frame.
Future<TestApp> pumpApp(
  WidgetTester tester, {
  bool onboarded = false,
  Future<void> Function(TestApp app)? before,
}) async {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final TestApp app = (await tester.runAsync(() async {
    final AppDatabase db = await AppDatabase.makeInstance(
      NativeDatabase.memory(),
    );
    final TestApp app = TestApp(
      db,
      await Directory.systemTemp.createTemp('app_test'),
    );
    if (onboarded) {
      await db.settingsDao.completeOnboarding();
      await db.sourcesDao.add(
        name: 'Cash',
        type: SourceType.cash,
        openingBalance: 5000,
      );
      await db.categoriesDao.add(
        name: 'Food',
        kind: CategoryKind.expense,
        icon: 'food',
      );
    }
    await before?.call(app);
    return app;
  }))!;
  await tester.pumpWidget(
    BlocInjector(instance: app.instance, child: const MyApp()),
  );
  await settle(tester);
  return app;
}

/// Scrolls [finder] into view, then taps it.
Future<void> tapVisible(WidgetTester t, Finder finder) async {
  await t.ensureVisible(finder);
  await settle(t);
  await t.tap(finder);
}
