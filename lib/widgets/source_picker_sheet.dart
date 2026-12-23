import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/blocs/source_list/source_list_bloc.dart';
import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/themes/app_colors.dart';
import 'package:expense_manager_final/themes/app_theme.dart';
import 'package:expense_manager_final/screens/sources/widget/source_sheet.dart';
import 'package:expense_manager_final/utils/app_glyphs.dart';
import 'package:expense_manager_final/utils/app_icons.dart';
import 'package:expense_manager_final/utils/money.dart';
import 'package:expense_manager_final/widgets/app_card.dart';
import 'package:expense_manager_final/widgets/app_sheet.dart';
import 'package:expense_manager_final/widgets/choice_controls.dart';
import 'package:expense_manager_final/widgets/icon_tile.dart';
import 'package:expense_manager_final/widgets/list_row.dart';
import 'package:expense_manager_final/widgets/source_type_picker.dart';

/// Sheet listing active sources with balances; returns the picked id.
/// [exclude] hides one source (the other side of a transfer).
Future<int?> showSourcePicker(
  BuildContext context, {
  required String title,
  required String symbol,
  int? selectedId,
  int? exclude,
}) {
  final List<SourceWithBalance> sources = context
      .read<SourceListBloc>()
      .state
      .sources
      .where((SourceWithBalance s) => s.source.id != exclude)
      .toList();
  return showAppSheet<int>(
    context,
    builder: (BuildContext context) {
      final AppColors c = context.colors;
      return SheetScaffold(
        title: title,
        child: AppCard.flush(
          child: Column(
            children: <Widget>[
              for (final SourceWithBalance s in sources)
                Semantics(
                  inMutuallyExclusiveGroup: true,
                  checked: s.source.id == selectedId,
                  child: ListRow(
                    compact: true,
                    leading: IconTile(
                      icon: AppIcons.source(s.source.type),
                      tone: SourceTypePicker.toneOf(c, s.source.type),
                    ),
                    title: s.source.name,
                    subtitle: formatMoney(s.balance, symbol),
                    trailing: RadioDot(checked: s.source.id == selectedId),
                    onTap: () => Navigator.of(context).pop(s.source.id),
                  ),
                ),
              ListRow(
                compact: true,
                leading: IconTile(icon: AppGlyphs.add, tone: c.neutral),
                title: 'Add new source',
                onTap: () async {
                  final int? id = await showSourceSheet(context);
                  if (id != null && context.mounted) {
                    context.read<SourceListBloc>().add(
                      const SourceListEvent.fetched(),
                    );
                    Navigator.of(context).pop(id);
                  }
                },
              ),
            ],
          ),
        ),
      );
    },
  );
}
