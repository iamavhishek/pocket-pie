import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/screens/settings/widget/profile_card.dart';
import 'package:expense_manager_final/services/router/router.dart';

import 'helpers/app_harness.dart';

void main() {
  testWidgets('Settings starts with the profile card', (WidgetTester t) async {
    final TestApp app = await pumpApp(t, onboarded: true);
    GoRouter.of(rootNavigatorKey.currentContext!).go('/settings');
    await settle(t);
    expect(find.text('John Doe'), findsOneWidget);
    expect(
      t.getRect(find.text('john.doe@example.com')).top,
      greaterThanOrEqualTo(t.getRect(find.text('John Doe')).bottom),
    );
    expect(
      t.getRect(find.byType(ProfileCard)).bottom,
      lessThan(t.getRect(find.text('MANAGE')).top),
    );
    await app.close(t);
  });

  testWidgets('tapping the card edits name and email', (WidgetTester t) async {
    final TestApp app = await pumpApp(t, onboarded: true);
    GoRouter.of(rootNavigatorKey.currentContext!).go('/settings');
    await settle(t);
    await t.tap(find.byType(ProfileCard));
    await settle(t);
    expect(find.text('Edit profile'), findsOneWidget);

    await t.enterText(find.byType(TextField).first, 'Ada Lovelace');
    await t.enterText(find.byType(TextField).last, 'ada');
    await t.tap(find.text('Save'));
    await settle(t);
    expect(find.textContaining('Enter a valid email'), findsOneWidget);

    await t.enterText(find.byType(TextField).last, 'ada@example.com');
    await t.tap(find.text('Save'));
    await settle(t, frames: 20);
    expect(find.text('Edit profile'), findsNothing);
    expect(find.text('Ada Lovelace'), findsOneWidget);
    expect(find.text('ada@example.com'), findsOneWidget);
    expect(find.text('John Doe'), findsNothing);
    await app.close(t);
  });
}
