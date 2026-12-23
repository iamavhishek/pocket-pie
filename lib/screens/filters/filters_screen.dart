import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/widgets/option_sheet.dart';
import 'package:expense_manager_final/utils/app_glyphs.dart';
import 'package:expense_manager_final/repositories/transaction/transaction_repo.dart';
import 'package:expense_manager_final/blocs/filter_count/filter_count_bloc.dart';
import 'package:expense_manager_final/blocs/category_list/category_list_bloc.dart';
import 'package:expense_manager_final/blocs/settings/settings_bloc.dart';
import 'package:expense_manager_final/blocs/source_list/source_list_bloc.dart';
import 'package:expense_manager_final/screens/filters/widget/filter_section.dart';
import 'package:expense_manager_final/services/db/app_database.dart';
import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/services/db/tables.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/utils/amount_input.dart';
import 'package:expense_manager_final/utils/date_ranges.dart';
import 'package:expense_manager_final/utils/dates.dart';
import 'package:expense_manager_final/widgets/app_button.dart';
import 'package:expense_manager_final/widgets/app_text_field.dart';
import 'package:expense_manager_final/widgets/choice_controls.dart';
import 'package:expense_manager_final/widgets/screen_header.dart';

/// Activity filters: type, date range, categories, sources, amount, sort.
/// Pops the new [TransactionFilter] (search text is kept).
class FiltersScreen extends StatelessWidget {
  const FiltersScreen({super.key, required this.initial});

  final TransactionFilter initial;

  @override
  Widget build(BuildContext context) => BlocProvider<FilterCountBloc>(
    create: (BuildContext context) =>
        FilterCountBloc(repo: context.read<TransactionRepo>())
          ..add(FilterCountEvent.requested(initial)),
    child: _FiltersView(initial: initial),
  );
}

class _FiltersView extends StatefulWidget {
  const _FiltersView({required this.initial});

  final TransactionFilter initial;

  @override
  State<_FiltersView> createState() => _FiltersViewState();
}

class _FiltersViewState extends State<_FiltersView> {
  late TransactionFilter _f = widget.initial;
  late final TextEditingController _min = TextEditingController(
    text: _f.minAmount == null ? '' : minorToAmountInput(_f.minAmount!),
  );
  late final TextEditingController _max = TextEditingController(
    text: _f.maxAmount == null ? '' : minorToAmountInput(_f.maxAmount!),
  );
  final DateTime _now = DateTime.now();

  @override
  void dispose() {
    _min.dispose();
    _max.dispose();
    super.dispose();
  }

  void _set(TransactionFilter f) {
    setState(() => _f = f);
    _count();
  }

  void _count() =>
      context.read<FilterCountBloc>().add(FilterCountEvent.requested(_result));

  /// The choices with the typed amounts.
  TransactionFilter get _result {
    final int min = parseAmountMinor(_min.text);
    final int max = parseAmountMinor(_max.text);
    return _f.copyWith(
      minAmount: min > 0 ? min : null,
      maxAmount: max > 0 ? max : null,
    );
  }

  static const List<DatePreset> _presets = <DatePreset>[
    DatePreset.thisMonth,
    DatePreset.lastMonth,
    DatePreset.threeMonths,
    DatePreset.thisYear,
    DatePreset.custom,
  ];

  static const List<SheetOption<TransactionSort>> _sorts =
      <SheetOption<TransactionSort>>[
        (value: TransactionSort.newest, label: 'Newest first'),
        (value: TransactionSort.oldest, label: 'Oldest first'),
        (value: TransactionSort.largest, label: 'Largest amount'),
        (value: TransactionSort.smallest, label: 'Smallest amount'),
      ];

  Future<void> _pickSort() async {
    final TransactionSort? sort = await showOptionSheet<TransactionSort>(
      context,
      title: 'Sort by',
      current: _f.sort,
      options: _sorts,
    );
    if (sort != null && mounted) _set(_f.copyWith(sort: sort));
  }

  /// Picks one end of the range; the other end moves if they would cross.
  Future<void> _pickDay({required bool from}) async {
    final DateTime? last = _f.to?.subtract(const Duration(days: 1));
    final DateTime? day = await showDatePicker(
      context: context,
      initialDate: (from ? _f.from : last) ?? _now,
      firstDate: DateTime(2000),
      lastDate: DateTime(_now.year + 1, 12, 31),
    );
    if (day == null || !mounted) return;
    final DateTime next = DateTime(day.year, day.month, day.day + 1);
    if (from) {
      final bool crossed = _f.to != null && !_f.to!.isAfter(day);
      _set(_f.copyWith(from: day, to: crossed ? next : _f.to));
    } else {
      final bool crossed = _f.from != null && _f.from!.isAfter(day);
      _set(_f.copyWith(from: crossed ? day : _f.from, to: next));
    }
  }

  Widget _dayField(String label, DateTime? day, {required bool from}) =>
      Expanded(
        child: PickerField(
          prefix: label,
          chevron: false,
          label: day == null ? 'Any' : formatDate(day),
          placeholder: day == null,
          onTap: () => _pickDay(from: from),
        ),
      );

  void _reset() {
    _min.clear();
    _max.clear();
    _set(TransactionFilter(query: _f.query));
  }

  Future<void> _pickPreset(DatePreset p) async {
    if (p != DatePreset.custom) {
      final DateRange r = rangeOf(p, _now);
      _set(_f.copyWith(from: r.from, to: r.to));
      return;
    }
    final DateTimeRange? picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2000),
      lastDate: DateTime(_now.year + 1, 12, 31),
      initialDateRange: _f.from != null && _f.to != null
          ? DateTimeRange(
              start: _f.from!,
              end: _f.to!.subtract(const Duration(days: 1)),
            )
          : null,
    );
    if (picked == null) return;
    _set(
      _f.copyWith(
        from: picked.start,
        to: DateTime(picked.end.year, picked.end.month, picked.end.day + 1),
      ),
    );
  }

  Set<T> _toggle<T>(Set<T> set, T value) =>
      set.contains(value) ? (<T>{...set}..remove(value)) : <T>{...set, value};

  void _apply() => context.pop(_result);

  @override
  Widget build(BuildContext context) {
    final String symbol = context.select(
      (SettingsBloc b) => b.state.currencySymbol,
    );
    final CategoryListState categories = context
        .watch<CategoryListBloc>()
        .state;
    final SourceListState sources = context.watch<SourceListBloc>().state;
    final DatePreset preset = presetOf(_f.from, _f.to, _now);
    final TransactionType? type = _f.types.length == 1 ? _f.types.single : null;
    final List<CategoryEntry> visible = <CategoryEntry>[
      if (type != TransactionType.income) ...categories.expense,
      if (type != TransactionType.expense) ...categories.income,
    ];
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: <Widget>[
            PushHeader(
              title: 'Filters',
              close: true,
              action: AppLink(label: 'Reset', onPressed: _reset),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpace.s2,
                  AppSpace.s1,
                  AppSpace.s2,
                  0,
                ),
                children: <Widget>[
                  FilterSection(
                    title: 'Type',
                    child: AppSegmented<TransactionType?>(
                      selected: type,
                      onChanged: (TransactionType? t) => _set(
                        _f.copyWith(
                          types: t == null
                              ? const <TransactionType>{}
                              : <TransactionType>{t},
                          categoryIds: const <int>{},
                        ),
                      ),
                      segments: <Segment<TransactionType?>>[
                        (
                          value: null,
                          label: 'All',
                          icon: null,
                          accent: SegmentAccent.brand,
                        ),
                        (
                          value: TransactionType.expense,
                          label: 'Expense',
                          icon: type == TransactionType.expense
                              ? AppGlyphs.up
                              : null,
                          accent: SegmentAccent.danger,
                        ),
                        (
                          value: TransactionType.income,
                          label: 'Income',
                          icon: type == TransactionType.income
                              ? AppGlyphs.down
                              : null,
                          accent: SegmentAccent.success,
                        ),
                      ],
                    ),
                  ),
                  FilterSection(
                    title: 'Date range',
                    footer: Row(
                      spacing: AppSpace.s1,
                      children: <Widget>[
                        _dayField('From', _f.from, from: true),
                        _dayField(
                          'To',
                          _f.to?.subtract(const Duration(days: 1)),
                          from: false,
                        ),
                      ],
                    ),
                    child: Wrap(
                      spacing: AppSpace.s1,
                      children: <Widget>[
                        for (final DatePreset p in _presets)
                          PillChip(
                            label: datePresetLabel(p),
                            selected: p == preset,
                            onTap: () => _pickPreset(p),
                          ),
                      ],
                    ),
                  ),
                  if (type != TransactionType.transfer && visible.isNotEmpty)
                    FilterSection(
                      title: 'Categories',
                      child: Wrap(
                        spacing: AppSpace.s1,
                        children: <Widget>[
                          for (final CategoryEntry cat in visible)
                            PillChip(
                              label: cat.name,
                              selected: _f.categoryIds.contains(cat.id),
                              showCheck: true,
                              onTap: () => _set(
                                _f.copyWith(
                                  categoryIds: _toggle(_f.categoryIds, cat.id),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  FilterSection(
                    title: 'Sources',
                    child: Wrap(
                      spacing: AppSpace.s1,
                      children: <Widget>[
                        for (final SourceWithBalance s in sources.sources)
                          PillChip(
                            label: s.source.name,
                            selected: _f.sourceIds.contains(s.source.id),
                            showCheck: true,
                            onTap: () => _set(
                              _f.copyWith(
                                sourceIds: _toggle(_f.sourceIds, s.source.id),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  FilterSection(
                    title: 'Amount',
                    child: Row(
                      spacing: AppSpace.s1,
                      children: <Widget>[
                        for (final (TextEditingController field, String hint)
                            in <(TextEditingController, String)>[
                              (_min, 'Min'),
                              (_max, 'Max'),
                            ])
                          Expanded(
                            child: AppTextField(
                              controller: field,
                              prefix: symbol,
                              hint: hint,
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                    decimal: true,
                                  ),
                              inputFormatters: <TextInputFormatter>[
                                AmountInputFormatter(),
                              ],
                              onChanged: (_) => _count(),
                            ),
                          ),
                      ],
                    ),
                  ),
                  FilterSection(
                    title: 'Sort by',
                    child: PickerField(
                      label: _sorts
                          .firstWhere(
                            (SheetOption<TransactionSort> o) =>
                                o.value == _f.sort,
                          )
                          .label,
                      onTap: _pickSort,
                    ),
                  ),
                ],
              ),
            ),
            StickyFoot(
              child: BlocBuilder<FilterCountBloc, int?>(
                builder: (BuildContext context, int? n) => AppButton(
                  label: switch (n) {
                    null => 'Show transactions',
                    1 => 'Show 1 transaction',
                    _ => 'Show $n transactions',
                  },
                  onPressed: _apply,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
