import 'package:flutter/rendering.dart' show OverflowBoxFit;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/widgets/app_text_field.dart';
import 'package:expense_manager_final/widgets/choice_controls.dart';
import 'package:expense_manager_final/utils/app_glyphs.dart';
import 'package:expense_manager_final/blocs/category_list/category_list_bloc.dart';
import 'package:expense_manager_final/services/db/app_database.dart';
import 'package:expense_manager_final/services/db/tables.dart';
import 'package:expense_manager_final/themes/app_colors.dart';
import 'package:expense_manager_final/themes/app_theme.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/utils/app_icons.dart';
import 'package:expense_manager_final/widgets/app_button.dart';

/// Category grid, four across, ending with New.
class CategoryChips extends StatelessWidget {
  const CategoryChips({
    super.key,
    required this.kind,
    required this.selectedId,
    required this.onSelected,
    required this.onManage,
    required this.onNew,
    this.error,
  });

  final CategoryKind kind;
  final int? selectedId;
  final ValueChanged<int> onSelected;
  final VoidCallback onManage;
  final VoidCallback onNew;
  final String? error;

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    final List<CategoryEntry> categories = context.select(
      (CategoryListBloc b) => b.state.ofKind(kind),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.only(left: AppSpace.s1),
          child: SizedBox(
            height: AppSpace.s3,
            child: Row(
              children: <Widget>[
                Expanded(child: Text('Category', style: context.text.label)),
                // 48-high hit area overflowing the 24-high label row.
                OverflowBox(
                  maxHeight: AppSize.control,
                  fit: OverflowBoxFit.deferToChild,
                  child: AppLink(label: 'Manage', onPressed: onManage),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpace.s1),
        ChoiceGrid(
          columns: 4,
          children: <Widget>[
            for (final CategoryEntry cat in categories)
              ChoiceTile(
                selected: cat.id == selectedId,
                onTap: () => onSelected(cat.id),
                child: ChipBody(
                  icon: AppIcons.of(cat.icon),
                  tone: c.category(cat.color),
                  label: cat.name,
                  selected: cat.id == selectedId,
                ),
              ),
            _AddChip(onTap: onNew),
          ],
        ),
        if (error != null) ...<Widget>[
          const SizedBox(height: AppSpace.s1),
          FieldMessage(error!, error: true),
        ],
      ],
    );
  }
}

class _AddChip extends StatelessWidget {
  const _AddChip({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'New category',
      excludeSemantics: true,
      onTap: onTap,
      child: ChoiceTile(
        selected: false,
        onTap: onTap,
        child: ChipBody(
          icon: AppGlyphs.add,
          tone: context.colors.neutral,
          label: 'New',
          selected: false,
        ),
      ),
    );
  }
}
