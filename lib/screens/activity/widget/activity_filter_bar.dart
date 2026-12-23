import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/screens/home/widget/month_sheet.dart';
import 'package:expense_manager_final/utils/app_glyphs.dart';
import 'package:expense_manager_final/widgets/app_icon.dart';
import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/services/db/tables.dart';
import 'package:expense_manager_final/themes/app_colors.dart';
import 'package:expense_manager_final/themes/app_theme.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/utils/date_ranges.dart';
import 'package:expense_manager_final/utils/dates.dart';
import 'package:expense_manager_final/widgets/app_text_field.dart';
import 'package:expense_manager_final/widgets/choice_controls.dart';

/// Month pill and quick type pills (All / Expense / Income / Transfer).
class ActivityFilterBar extends StatelessWidget {
  const ActivityFilterBar({
    super.key,
    required this.filter,
    required this.onChanged,
  });

  final TransactionFilter filter;
  final ValueChanged<TransactionFilter> onChanged;

  /// Active filter groups, search and sort excluded.
  static int countOf(TransactionFilter f) => <bool>[
    f.types.isNotEmpty,
    f.categoryIds.isNotEmpty,
    f.sourceIds.isNotEmpty,
    f.from != null || f.to != null,
    f.minAmount != null || f.maxAmount != null,
  ].where((bool b) => b).length;

  /// The month [f] covers exactly, or null.
  static DateTime? monthOf(TransactionFilter f) {
    final DateTime? from = f.from;
    if (from == null || from != DateTime(from.year, from.month)) return null;
    return f.to == DateTime(from.year, from.month + 1) ? from : null;
  }

  static String dateLabel(TransactionFilter f, DateTime now) {
    final DateTime? month = monthOf(f);
    if (month != null) return formatMonthYear(month);
    final DatePreset p = presetOf(f.from, f.to, now);
    if (p == DatePreset.thisYear) return '${now.year}';
    if (p != DatePreset.custom) return datePresetLabel(p);
    final String from = f.from == null ? '…' : formatDate(f.from!);
    final String to = f.to == null
        ? '…'
        : formatDate(f.to!.subtract(const Duration(days: 1)));
    return '$from – $to';
  }

  Future<void> _pickMonth(BuildContext context) async {
    final DateTime? m = await pickMonth(
      context,
      monthOf(filter) ?? DateTime.now(),
    );
    if (m == null) return;
    onChanged(filter.copyWith(from: m, to: DateTime(m.year, m.month + 1)));
  }

  @override
  Widget build(BuildContext context) {
    final TransactionType? type = filter.types.length == 1
        ? filter.types.single
        : null;
    return SizedBox(
      height: AppSize.control,
      child: ListView(
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        padding: const EdgeInsets.symmetric(horizontal: AppSpace.s2),
        children: <Widget>[
          PillChip(
            label: dateLabel(filter, DateTime.now()),
            icon: AppGlyphs.calendar,
            trailing: AppGlyphs.chevronDown,
            selected: false,
            onTap: () => _pickMonth(context),
          ),
          for (final TransactionType? t in <TransactionType?>[
            null,
            ...TransactionType.values,
          ]) ...<Widget>[
            const SizedBox(width: AppSpace.s1),
            PillChip(
              label: t == null ? 'All' : _label(t),
              selected: filter.types.isEmpty
                  ? t == null
                  : (type != null && t == type),
              onTap: () => onChanged(
                filter.copyWith(
                  types: t == null
                      ? const <TransactionType>{}
                      : <TransactionType>{t},
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  static String _label(TransactionType t) => switch (t) {
    TransactionType.expense => 'Expense',
    TransactionType.income => 'Income',
    TransactionType.transfer => 'Transfer',
  };
}

/// Square button that opens Filters, with a count badge on its corner.
class FilterButton extends StatelessWidget {
  const FilterButton({super.key, required this.count, required this.onTap});

  final int count;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    return Semantics(
      button: true,
      label: count == 0 ? 'Filters' : 'Filters, $count active',
      excludeSemantics: true,
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          FieldSurface(
            child: InkWell(
              onTap: onTap,
              child: SizedBox.square(
                dimension: AppSize.control,
                child: Center(
                  child: AppIcon(AppGlyphs.filter, color: c.textPrimary),
                ),
              ),
            ),
          ),
          if (count > 0)
            Positioned(
              top: -AppSpace.half,
              right: -AppSpace.half,
              child: Container(
                constraints: const BoxConstraints(minWidth: 16),
                height: 16,
                padding: const EdgeInsets.symmetric(horizontal: AppSpace.half),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: c.brand,
                  borderRadius: BorderRadius.circular(AppRadius.full),
                ),
                child: Text(
                  '$count',
                  style: context.text.captionStrong.copyWith(color: c.onBrand),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
