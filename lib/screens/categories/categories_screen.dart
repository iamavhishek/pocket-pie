import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/utils/app_glyphs.dart';
import 'package:expense_manager_final/blocs/category_list/category_list_bloc.dart';
import 'package:expense_manager_final/blocs/category_mutation/category_mutation_bloc.dart';
import 'package:expense_manager_final/blocs/helper/refresh.dart';
import 'package:expense_manager_final/repositories/category/category_repo.dart';
import 'package:expense_manager_final/screens/categories/widget/category_sheet.dart';
import 'package:expense_manager_final/services/db/app_database.dart';
import 'package:expense_manager_final/services/db/tables.dart';
import 'package:expense_manager_final/themes/app_colors.dart';
import 'package:expense_manager_final/themes/app_theme.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/utils/app_icons.dart';
import 'package:expense_manager_final/widgets/app_button.dart';
import 'package:expense_manager_final/widgets/app_card.dart';
import 'package:expense_manager_final/widgets/app_sheet.dart';
import 'package:expense_manager_final/widgets/choice_controls.dart';
import 'package:expense_manager_final/widgets/empty_state.dart';
import 'package:expense_manager_final/widgets/icon_tile.dart';
import 'package:expense_manager_final/widgets/list_row.dart';
import 'package:expense_manager_final/widgets/screen_header.dart';

/// Expense and income categories: add, edit, delete. Long-press and drag a
/// row to reorder.
class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<CategoryMutationBloc>(
      create: (BuildContext context) =>
          CategoryMutationBloc(repo: context.read<CategoryRepo>()),
      child: const _CategoriesView(),
    );
  }
}

class _CategoriesView extends StatelessWidget {
  const _CategoriesView();

  Future<void> _open(BuildContext context, {CategoryEntry? editing}) async {
    final CategoryKind kind = context.read<CategoryListBloc>().state.kind;
    final CategorySheetResult? r = await showCategorySheet(
      context,
      kind: kind,
      editing: editing,
    );
    if (r == null || !context.mounted) return;
    refreshAfterWrite(context);
    showAppSnackBar(context, switch (r) {
      CategorySheetResult.added => 'Category added',
      CategorySheetResult.edited => 'Category saved',
      CategorySheetResult.deleted => 'Category deleted',
    });
  }

  Future<void> _delete(
    BuildContext context,
    CategoryEntry category,
    int usage,
  ) async {
    final CategoryMutationBloc bloc = context.read<CategoryMutationBloc>();
    if (await confirmDeleteCategory(context, category, usage)) {
      bloc.add(CategoryMutationEvent.deleted(category.id));
    }
  }

  /// [b] is the final index (already adjusted for the removed item).
  void _reorder(BuildContext context, List<CategoryEntry> list, int a, int b) {
    final List<int> ids = list.map((CategoryEntry c) => c.id).toList();
    final int id = ids.removeAt(a);
    ids.insert(b, id);
    context.read<CategoryMutationBloc>().add(
      CategoryMutationEvent.reordered(ids),
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    return BlocListener<CategoryMutationBloc, CategoryMutationState>(
      listener: (BuildContext context, CategoryMutationState s) {
        if (s.status == CategoryMutationStatus.saving) return;
        context.read<CategoryListBloc>().add(const CategoryListEvent.fetched());
        if (s.status == CategoryMutationStatus.failure) {
          showAppSnackBar(context, 'Could not save. Try again.', error: true);
        } else if (s.status == CategoryMutationStatus.success &&
            s.action == CategoryMutationAction.deleted) {
          refreshAfterWrite(context);
          showAppSnackBar(context, 'Category deleted');
        }
      },
      child: Scaffold(
        body: SafeArea(
          child: BlocBuilder<CategoryListBloc, CategoryListState>(
            builder: (BuildContext context, CategoryListState state) {
              final List<CategoryEntry> list = state.visible;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  PushHeader(
                    title: 'Categories',
                    action: AppIconButton(
                      icon: AppGlyphs.add,
                      tooltip: 'New category',
                      filled: true,
                      onPressed: () => _open(context),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(AppSpace.s2)
                        .copyWith(top: AppSpace.s1, bottom: AppSpace.s2),
                    child: AppSegmented<CategoryKind>(
                      selected: state.kind,
                      onChanged: (CategoryKind k) => context
                          .read<CategoryListBloc>()
                          .add(CategoryListEvent.kindChanged(k)),
                      segments: <Segment<CategoryKind>>[
                        (
                          value: CategoryKind.expense,
                          label: 'Expense · ${state.expense.length}',
                          icon: AppGlyphs.up,
                          accent: SegmentAccent.danger,
                        ),
                        (
                          value: CategoryKind.income,
                          label: 'Income · ${state.income.length}',
                          icon: AppGlyphs.down,
                          accent: SegmentAccent.success,
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: list.isEmpty
                        ? SingleChildScrollView(
                            padding: const EdgeInsets.fromLTRB(
                              AppSpace.s2,
                              0,
                              AppSpace.s2,
                              AppSpace.s2,
                            ),
                            child: AppCard(
                              child: EmptyState(
                                icon: AppGlyphs.tag,
                                tone: c.successTone,
                                title: state.kind == CategoryKind.income
                                    ? 'No income categories'
                                    : 'No expense categories',
                                message: state.kind == CategoryKind.income
                                    ? 'Add one so you can tell salary, side work '
                                          'and refunds apart.'
                                    : 'Add one so you can see where your money '
                                          'goes.',
                                action: AppButton(
                                  label: 'New category',
                                  variant: AppButtonVariant.tonal,
                                  expand: false,
                                  onPressed: () => _open(context),
                                ),
                              ),
                            ),
                          )
                        : ListView(
                            padding: const EdgeInsets.fromLTRB(
                              AppSpace.s2,
                              0,
                              AppSpace.s2,
                              AppSpace.s3,
                            ),
                            children: <Widget>[
                              AppCard.flush(
                                child: ReorderableListView(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  buildDefaultDragHandles: false,
                                  onReorderItem: (int a, int b) =>
                                      _reorder(context, list, a, b),
                                  children: <Widget>[
                                    for (int i = 0; i < list.length; i++)
                                      _CategoryTile(
                                        key: ValueKey<int>(list[i].id),
                                        index: i,
                                        category: list[i],
                                        onEdit: () =>
                                            _open(context, editing: list[i]),
                                        onDelete: () => _delete(
                                          context,
                                          list[i],
                                          state.usageOf(list[i].id),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: AppSpace.s2),
                              const CardNote(
                                'Deleting a category keeps past transactions '
                                'and marks them “Uncategorized”.',
                              ),
                            ],
                          ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({
    super.key,
    required this.index,
    required this.category,
    required this.onEdit,
    required this.onDelete,
  });

  final int index;
  final CategoryEntry category;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    return ReorderableDelayedDragStartListener(
      index: index,
      child: Material(
        type: MaterialType.transparency,
        child: ListRow(
          leading: IconTile(
            icon: AppIcons.of(category.icon),
            tone: c.category(category.color),
            size: 36,
          ),
          title: category.name,
          tightEnd: true,
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: AppSpace.s2,
            children: <Widget>[
              AppIconButton(
                icon: AppGlyphs.edit,
                tooltip: 'Edit ${category.name}',
                color: c.textSecondary,
                onPressed: onEdit,
              ),
              AppIconButton(
                icon: AppGlyphs.trash,
                tooltip: 'Delete ${category.name}',
                color: c.textSecondary,
                onPressed: onDelete,
              ),
            ],
          ),
          onTap: onEdit,
        ),
      ),
    );
  }
}
