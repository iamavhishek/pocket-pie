import 'package:flutter/semantics.dart' show CustomSemanticsAction;
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/utils/dates.dart';
import 'package:expense_manager_final/services/db/tables.dart';
import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/themes/app_colors.dart';
import 'package:expense_manager_final/themes/app_theme.dart';
import 'package:expense_manager_final/utils/app_icons.dart';
import 'package:expense_manager_final/utils/money.dart';
import 'package:expense_manager_final/widgets/icon_tile.dart';
import 'package:expense_manager_final/widgets/list_row.dart';
import 'package:expense_manager_final/widgets/source_type_picker.dart';

/// Source row with balance. Swipe left or long-press asks to remove.
class SourceTile extends StatelessWidget {
  const SourceTile({
    super.key,
    required this.source,
    required this.symbol,
    required this.onTap,
    required this.onRemove,
  });

  final SourceWithBalance source;
  final String symbol;
  final VoidCallback onTap;

  /// Runs the remove flow; the row stays (the list refetches).
  final VoidCallback onRemove;

  static String _kind(SourceType t) =>
      t == SourceType.wallet ? 'Digital' : AppIcons.sourceLabel(t);

  /// "used today" / "Dec 20" / "new".
  static String _used(DateTime? at) {
    if (at == null) return 'new';
    final DateTime now = DateTime.now();
    return isSameDay(at, now) ? 'used today' : formatShortDay(at, now);
  }

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    final SourceWithBalance s = source;
    return Dismissible(
      key: ValueKey<int>(s.source.id),
      direction: DismissDirection.endToStart,
      confirmDismiss: (_) async {
        onRemove();
        return false;
      },
      background: const SwipeAction(label: 'Remove'),
      child: GestureDetector(
        onLongPress: onRemove,
        child: Semantics(
          customSemanticsActions: <CustomSemanticsAction, VoidCallback>{
            const CustomSemanticsAction(label: 'Remove'): onRemove,
          },
          child: ListRow(
            leading: IconTile(
              icon: AppIcons.source(s.source.type),
              tone: SourceTypePicker.toneOf(c, s.source.type),
            ),
            title: s.source.name,
            subtitle: '${_kind(s.source.type)} · ${_used(s.lastUsedAt)}',
            trailing: Text(
              formatMoney(s.balance, symbol),
              style: context.text.h4.copyWith(
                color: s.balance < 0 ? c.danger : c.textPrimary,
              ),
            ),
            onTap: onTap,
          ),
        ),
      ),
    );
  }
}
