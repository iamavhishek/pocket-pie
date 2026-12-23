import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/themes/app_theme.dart';
import 'package:expense_manager_final/widgets/app_text_field.dart';

void main() {
  testWidgets('fields and pickers have no shadow', (WidgetTester t) async {
    await t.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: Scaffold(
          body: Column(
            children: <Widget>[
              const AppTextField(hint: 'Name'),
              const AppTextField(hint: 'Note', lines: 3),
              PickerField(label: 'Cash', onTap: () {}),
            ],
          ),
        ),
      ),
    );
    expect(find.byType(TextFormField), findsNWidgets(2));
    for (final Type type in <Type>[AppTextField, PickerField]) {
      final Finder boxes = find.descendant(
        of: find.byType(type),
        matching: find.byWidgetPredicate(
          (Widget w) =>
              (w is DecoratedBox &&
                  w.decoration is BoxDecoration &&
                  ((w.decoration as BoxDecoration).boxShadow?.isNotEmpty ??
                      false)) ||
              (w is Material && w.elevation > 0),
        ),
      );
      expect(boxes, findsNothing);
    }
  });
}
