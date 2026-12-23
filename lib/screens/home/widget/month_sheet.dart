import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/themes/app_theme.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/utils/app_glyphs.dart';
import 'package:expense_manager_final/utils/dates.dart';
import 'package:expense_manager_final/widgets/app_button.dart';
import 'package:expense_manager_final/widgets/app_sheet.dart';
import 'package:expense_manager_final/widgets/choice_controls.dart';

/// Month picker sheet (Home and Activity): year switcher, a 4×3 month grid,
/// This month and Done. Future months are disabled. Returns the first day
/// of the picked month.
Future<DateTime?> pickMonth(BuildContext context, DateTime current) =>
    showAppSheet<DateTime>(
      context,
      builder: (BuildContext context) => _MonthSheet(initial: current),
    );

class _MonthSheet extends StatefulWidget {
  const _MonthSheet({required this.initial});

  final DateTime initial;

  @override
  State<_MonthSheet> createState() => _MonthSheetState();
}

class _MonthSheetState extends State<_MonthSheet> {
  late DateTime _picked = DateTime(widget.initial.year, widget.initial.month);
  late int _year = widget.initial.year;

  @override
  Widget build(BuildContext context) {
    final DateTime now = DateTime.now();
    final bool last = _year >= now.year;
    return SheetScaffold(
      title: 'Choose month',
      actions: <Widget>[
        AppButton(
          label: 'This month',
          variant: AppButtonVariant.tonal,
          onPressed: () =>
              Navigator.of(context).pop(DateTime(now.year, now.month)),
        ),
        AppButton(
          label: 'Done',
          onPressed: () => Navigator.of(context).pop(_picked),
        ),
      ],
      child: Column(
        children: <Widget>[
          Row(
            children: <Widget>[
              AppIconButton(
                icon: AppGlyphs.back,
                tooltip: 'Previous year',
                filled: true,
                onPressed: () => setState(() => _year--),
              ),
              Expanded(
                child: Text(
                  '$_year',
                  textAlign: TextAlign.center,
                  style: context.text.h4,
                ),
              ),
              Opacity(
                opacity: last ? 0.4 : 1,
                child: AppIconButton(
                  icon: AppGlyphs.chevron,
                  tooltip: 'Next year',
                  filled: true,
                  onPressed: last ? null : () => setState(() => _year++),
                ),
              ),
            ],
          ),
          // The pills add 4 above and below themselves.
          const SizedBox(height: AppSpace.s2 - AppSpace.half),
          for (int row = 0; row < 3; row++)
            Row(
              spacing: AppSpace.s1,
              children: <Widget>[
                for (int m = row * 4 + 1; m <= row * 4 + 4; m++)
                  Expanded(
                    child: PillChip(
                      label: monthShort[m - 1],
                      expand: true,
                      selected: _picked == DateTime(_year, m),
                      onTap: DateTime(_year, m).isAfter(now)
                          ? null
                          : () => setState(() => _picked = DateTime(_year, m)),
                    ),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}
