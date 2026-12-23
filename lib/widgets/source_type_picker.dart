import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/services/db/tables.dart';
import 'package:expense_manager_final/themes/app_colors.dart';
import 'package:expense_manager_final/themes/app_theme.dart';
import 'package:expense_manager_final/utils/app_icons.dart';
import 'package:expense_manager_final/widgets/choice_controls.dart';

/// Four tiles: Cash, Bank, Wallet, Credit.
class SourceTypePicker extends StatelessWidget {
  const SourceTypePicker({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final SourceType selected;
  final ValueChanged<SourceType> onChanged;

  /// Tile tone per type, as in the design.
  static Tone toneOf(AppColors c, SourceType type) => switch (type) {
    SourceType.cash => (fg: c.success, bg: c.successSubtle),
    SourceType.bank => c.category(0),
    SourceType.wallet => c.category(1),
    SourceType.credit => c.category(2),
  };

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    return ChoiceGrid(
      columns: 4,
      children: <Widget>[
        for (final SourceType t in SourceType.values)
          ChoiceTile(
            selected: t == selected,
            onTap: () => onChanged(t),
            child: ChipBody(
              icon: AppIcons.source(t),
              tone: toneOf(c, t),
              label: AppIcons.sourceLabel(t),
              selected: t == selected,
            ),
          ),
      ],
    );
  }
}
