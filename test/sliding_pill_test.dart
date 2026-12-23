import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/widgets/sliding_pill.dart';

void main() {
  testWidgets('pill slides to the selected item and back', (
    WidgetTester t,
  ) async {
    Widget app(int index) => Directionality(
      textDirection: TextDirection.ltr,
      child: Align(
        alignment: Alignment.topLeft,
        child: SizedBox(
          width: 400,
          height: 40,
          child: SlidingPill(
            index: index,
            count: 4,
            color: const Color(0xFF000000),
            child: const SizedBox.expand(),
          ),
        ),
      ),
    );
    Rect pill() => t.getRect(find.byType(DecoratedBox));

    await t.pumpWidget(app(0));
    expect(pill(), const Rect.fromLTWH(0, 0, 100, 40));

    await t.pumpWidget(app(2));
    await t.pump(const Duration(milliseconds: 50));
    expect(pill().left, inExclusiveRange(0, 200));
    await t.pumpAndSettle();
    expect(pill(), const Rect.fromLTWH(200, 0, 100, 40));

    await t.pumpWidget(app(0));
    await t.pump(const Duration(milliseconds: 50));
    expect(pill().left, inExclusiveRange(0, 200));
    await t.pumpAndSettle();
    expect(pill(), const Rect.fromLTWH(0, 0, 100, 40));
  });
}
