import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/widgets/icon_tile.dart';
import 'package:expense_manager_final/utils/app_glyphs.dart';
import 'package:expense_manager_final/widgets/app_icon.dart';
import 'package:expense_manager_final/blocs/category_list/category_list_bloc.dart';
import 'package:expense_manager_final/blocs/category_mutation/category_mutation_bloc.dart';
import 'package:expense_manager_final/repositories/category/category_repo.dart';
import 'package:expense_manager_final/services/db/app_database.dart';
import 'package:expense_manager_final/services/db/categories_dao.dart';
import 'package:expense_manager_final/services/db/db_exceptions.dart';
import 'package:expense_manager_final/services/db/tables.dart';
import 'package:expense_manager_final/themes/app_colors.dart';
import 'package:expense_manager_final/themes/app_theme.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/utils/app_icons.dart';
import 'package:expense_manager_final/utils/error_messages.dart';
import 'package:expense_manager_final/widgets/app_button.dart';
import 'package:expense_manager_final/widgets/app_sheet.dart';
import 'package:expense_manager_final/widgets/app_text_field.dart';
import 'package:expense_manager_final/widgets/choice_controls.dart';

enum CategorySheetResult { added, edited, deleted }

/// New category of [kind], or edit [editing] (with Delete).
Future<CategorySheetResult?> showCategorySheet(
  BuildContext context, {
  required CategoryKind kind,
  CategoryEntry? editing,
}) {
  final int usage = editing == null
      ? 0
      : context.read<CategoryListBloc>().state.usageOf(editing.id);
  return showAppSheet<CategorySheetResult>(
    context,
    builder: (BuildContext context) => BlocProvider<CategoryMutationBloc>(
      create: (BuildContext context) =>
          CategoryMutationBloc(repo: context.read<CategoryRepo>()),
      child: _CategorySheet(kind: kind, editing: editing, usage: usage),
    ),
  );
}

/// Asks before deleting [e], which [usage] transactions use.
Future<bool> confirmDeleteCategory(
  BuildContext context,
  CategoryEntry e,
  int usage,
) => showConfirmDialog(
  context,
  title: 'Delete “${e.name}”?',
  message: usage == 0
      ? 'No transactions use it.'
      : '$usage ${usage == 1 ? 'transaction' : 'transactions'} in ${e.name} '
            'will move to Uncategorized. You can recategorize them later.',
  confirmLabel: 'Delete',
  destructive: true,
);

class _CategorySheet extends StatefulWidget {
  const _CategorySheet({
    required this.kind,
    required this.editing,
    required this.usage,
  });

  final CategoryKind kind;
  final CategoryEntry? editing;
  final int usage;

  @override
  State<_CategorySheet> createState() => _CategorySheetState();
}

class _CategorySheetState extends State<_CategorySheet> {
  late final TextEditingController _name = TextEditingController(
    text: widget.editing?.name ?? '',
  );
  late CategoryKind _kind = widget.editing?.kind ?? widget.kind;
  late String _icon = widget.editing?.icon ?? AppIcons.categoryKeys.first;
  late int _color = widget.editing?.color ?? 0;
  String? _nameError;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  CategoryMutationBloc get _bloc => context.read<CategoryMutationBloc>();

  void _save() {
    final String name = _name.text.trim();
    if (name.isEmpty) {
      setState(() => _nameError = 'Enter a name.');
      return;
    }
    final CategoryEntry? e = widget.editing;
    _bloc.add(
      e == null
          ? CategoryMutationEvent.added(
              name: name,
              kind: _kind,
              icon: _icon,
              color: _color,
            )
          : CategoryMutationEvent.edited(
              e.id,
              name: name,
              icon: _icon,
              color: _color,
            ),
    );
  }

  Future<void> _delete() async {
    final CategoryEntry e = widget.editing!;
    final bool ok = await confirmDeleteCategory(context, e, widget.usage);
    if (ok && mounted) _bloc.add(CategoryMutationEvent.deleted(e.id));
  }

  /// Applies an icon or color choice and closes the keyboard, so the rest
  /// of the choices come into view.
  void _pick(VoidCallback choose) {
    FocusScope.of(context).unfocus();
    setState(choose);
  }

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    final bool editing = widget.editing != null;
    return BlocConsumer<CategoryMutationBloc, CategoryMutationState>(
      listener: (BuildContext context, CategoryMutationState s) {
        if (s.status == CategoryMutationStatus.success) {
          Navigator.of(context).pop(switch (s.action) {
            CategoryMutationAction.deleted => CategorySheetResult.deleted,
            CategoryMutationAction.added => CategorySheetResult.added,
            _ => CategorySheetResult.edited,
          });
        } else if (s.status == CategoryMutationStatus.failure) {
          final DbException? err = s.error;
          setState(
            () => _nameError = err is DuplicateNameException
                ? '“${_name.text.trim()}” already exists. Pick another name.'
                : errorMessage(err),
          );
        }
      },
      builder: (BuildContext context, CategoryMutationState s) {
        return SheetScaffold(
          title: editing ? 'Edit category' : 'New category',
          leading: editing
              ? null
              : IconTile(icon: AppIcons.of(_icon), tone: c.category(_color)),
          trailing: editing
              ? AppIconButton(
                  icon: AppGlyphs.trash,
                  tooltip: 'Delete category',
                  color: c.danger,
                  onPressed: _delete,
                )
              : null,
          actions: <Widget>[
            AppButton(
              label: 'Cancel',
              variant: AppButtonVariant.tonal,
              onPressed: () => Navigator.of(context).pop(),
            ),
            AppButton(
              label: editing ? 'Save' : 'Save category',
              loading: s.status == CategoryMutationStatus.saving,
              onPressed: _save,
            ),
          ],
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              if (!editing) ...<Widget>[
                AppSegmented<CategoryKind>(
                  selected: _kind,
                  onChanged: (CategoryKind k) => setState(() => _kind = k),
                  segments: const <Segment<CategoryKind>>[
                    (
                      value: CategoryKind.expense,
                      label: 'Expense',
                      icon: AppGlyphs.up,
                      accent: SegmentAccent.danger,
                    ),
                    (
                      value: CategoryKind.income,
                      label: 'Income',
                      icon: AppGlyphs.down,
                      accent: SegmentAccent.success,
                    ),
                  ],
                ),
                const SizedBox(height: AppSpace.s2),
              ],
              FieldLabel(
                label: 'Name',
                error: _nameError,
                child: AppTextField(
                  controller: _name,
                  hint: 'e.g. Groceries',
                  autofocus: !editing,
                  hasError: _nameError != null,
                  maxLength: CategoriesDao.maxNameLength,
                  textCapitalization: TextCapitalization.sentences,
                  onChanged: (_) {
                    if (_nameError != null) setState(() => _nameError = null);
                  },
                ),
              ),
              const SizedBox(height: AppSpace.s2),
              FieldLabel(
                label: 'Icon',
                child: ChoiceGrid(
                  columns: 6,
                  children: <Widget>[
                    for (final String key in AppIcons.categoryKeys)
                      Semantics(
                        label: key,
                        child: ChoiceTile(
                          selected: key == _icon,
                          tone: c.category(_color),
                          minHeight: AppSize.control,
                          padding: const EdgeInsets.all(12),
                          onTap: () => _pick(() => _icon = key),
                          child: AppIcon(
                            AppIcons.of(key),
                            color: key == _icon
                                ? c.category(_color).fg
                                : c.textPrimary,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpace.s2),
              FieldLabel(
                label: 'Color',
                child: ChoiceGrid(
                  columns: 6,
                  gap: 0,
                  children: <Widget>[
                    for (int i = 0; i < c.categoryCount; i++)
                      _Swatch(
                        selected: i == _color,
                        label: 'Color ${i + 1}',
                        // The gray swatch is lighter than its icon color.
                        color: i == c.categoryCount - 1
                            ? c.borderStrong
                            : c.category(i).fg,
                        onTap: () => _pick(() => _color = i),
                      ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

/// 32px circle in a 48 hit area; selected gets a 2px ring, 2 away.
class _Swatch extends StatelessWidget {
  const _Swatch({
    required this.selected,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final bool selected;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final Color ink = context.colors.textPrimary;
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      excludeSemantics: true,
      onTap: onTap,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: SizedBox(
          height: AppSize.control,
          child: Center(
            child: AnimatedContainer(
              duration: AppDuration.fast,
              width: 40,
              height: 40,
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: ink.withValues(alpha: selected ? 1 : 0),
                  width: 2,
                ),
              ),
              child: DecoratedBox(
                decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
