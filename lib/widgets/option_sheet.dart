import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/widgets/app_card.dart';
import 'package:expense_manager_final/widgets/app_sheet.dart';
import 'package:expense_manager_final/widgets/choice_controls.dart';
import 'package:expense_manager_final/widgets/list_row.dart';

/// One choice in [showOptionSheet].
typedef SheetOption<T> = ({T value, String label});

/// Radio list in a sheet. Returns the picked value, or null when closed.
Future<T?> showOptionSheet<T>(
  BuildContext context, {
  required String title,
  required List<SheetOption<T>> options,
  required T current,
  String? note,
}) => showAppSheet<T>(
  context,
  builder: (BuildContext context) {
    return SheetScaffold(
      title: title,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          AppCard.flush(
            child: Column(
              children: <Widget>[
                for (final SheetOption<T> o in options)
                  Semantics(
                    inMutuallyExclusiveGroup: true,
                    checked: o.value == current,
                    child: ListRow(
                      compact: true,
                      title: o.label,
                      trailing: RadioDot(checked: o.value == current),
                      onTap: () => Navigator.of(context).pop<T>(o.value),
                    ),
                  ),
              ],
            ),
          ),
          if (note != null) ...<Widget>[
            const SizedBox(height: AppSpace.s2),
            CardNote(note),
          ],
        ],
      ),
    );
  },
);
