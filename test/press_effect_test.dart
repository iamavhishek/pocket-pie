import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/themes/app_colors.dart';
import 'package:expense_manager_final/themes/app_theme.dart';
import 'package:expense_manager_final/widgets/app_button.dart';
import 'package:expense_manager_final/widgets/choice_controls.dart';

void main() {
  for (final (String name, ThemeData theme) in <(String, ThemeData)>[
    ('light', AppTheme.light),
    ('dark', AppTheme.dark),
  ]) {
    final AppColors c = theme.extension<AppColors>()!;

    testWidgets(
      '$name: presses tint without a ripple, also on filled controls',
      (WidgetTester t) async {
        await t.pumpWidget(
          MaterialApp(
            theme: theme,
            home: Scaffold(
              body: Column(
                children: <Widget>[
                  AppButton(label: 'Save', onPressed: () {}),
                  PillChip(label: 'All', selected: true, onTap: () {}),
                ],
              ),
            ),
          ),
        );
        expect(theme.splashFactory, NoSplash.splashFactory);
        for (final (String label, Color fill) in <(String, Color)>[
          ('Save', c.textPrimary),
          ('All', c.inverse),
        ]) {
          final InkWell ink = t.widget<InkWell>(
            find.ancestor(of: find.text(label), matching: find.byType(InkWell)),
          );
          final Color pressed = Color.alphaBlend(ink.highlightColor!, fill);
          expect(pressed, isNot(fill), reason: '$label shows the press');
        }
      },
    );
  }

  test('dark mode has no shadows', () {
    expect(AppColors.dark.shadowSm, isEmpty);
    expect(AppColors.dark.shadowMd, isEmpty);
    expect(AppColors.dark.shadowLg, isEmpty);
  });
}
