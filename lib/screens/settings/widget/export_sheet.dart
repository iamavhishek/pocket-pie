import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/widgets/app_text_field.dart';
import 'package:expense_manager_final/screens/filters/widget/filter_section.dart';
import 'package:expense_manager_final/utils/app_glyphs.dart';
import 'package:expense_manager_final/blocs/export/export_bloc.dart';
import 'package:expense_manager_final/blocs/source_list/source_list_bloc.dart';
import 'package:expense_manager_final/repositories/export/export_repo.dart';
import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/themes/app_colors.dart';
import 'package:expense_manager_final/themes/app_theme.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/utils/date_ranges.dart';
import 'package:expense_manager_final/utils/dates.dart';
import 'package:expense_manager_final/widgets/app_button.dart';
import 'package:expense_manager_final/widgets/app_card.dart';
import 'package:expense_manager_final/widgets/app_sheet.dart';
import 'package:expense_manager_final/widgets/choice_controls.dart';
import 'package:expense_manager_final/widgets/list_row.dart';

/// Export to CSV: date range, sources, count, then the share sheet.
Future<void> showExportSheet(BuildContext context) => showAppSheet<void>(
  context,
  builder: (BuildContext context) => BlocProvider<ExportBloc>(
    create: (BuildContext context) =>
        ExportBloc(repo: context.read<ExportRepo>())
          ..add(const ExportEvent.started()),
    child: const _ExportSheet(),
  ),
);

class _ExportSheet extends StatelessWidget {
  const _ExportSheet();

  static const List<DatePreset> presets = <DatePreset>[
    DatePreset.thisMonth,
    DatePreset.lastMonth,
    DatePreset.thisYear,
    DatePreset.allTime,
    DatePreset.custom,
  ];

  Future<void> _pickCustom(BuildContext context, ExportState s) async {
    final ExportBloc bloc = context.read<ExportBloc>();
    final DateTime now = DateTime.now();
    final DateTimeRange? picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2000),
      lastDate: DateTime(now.year + 1, 12, 31),
      initialDateRange: s.customFrom != null && s.customTo != null
          ? DateTimeRange(
              start: s.customFrom!,
              end: s.customTo!.subtract(const Duration(days: 1)),
            )
          : null,
    );
    if (picked == null) return;
    bloc.add(
      ExportEvent.customRangeChanged(
        from: picked.start,
        to: DateTime(picked.end.year, picked.end.month, picked.end.day + 1),
      ),
    );
  }

  Future<void> _pickSources(BuildContext context, ExportState s) async {
    final ExportBloc bloc = context.read<ExportBloc>();
    final List<SourceWithBalance> sources = context
        .read<SourceListBloc>()
        .state
        .sources;
    final Set<int>? picked = await showAppSheet<Set<int>>(
      context,
      builder: (BuildContext context) =>
          _SourcesSheet(sources: sources, initial: s.sourceIds),
    );
    if (picked != null) bloc.add(ExportEvent.sourcesChanged(picked));
  }

  static String _sourcesLabel(ExportState s, List<SourceWithBalance> all) {
    if (s.sourceIds.isEmpty) return 'All sources';
    final List<String> names = <String>[
      for (final SourceWithBalance w in all)
        if (s.sourceIds.contains(w.source.id)) w.source.name,
    ];
    return names.length <= 2 ? names.join(', ') : '${names.length} sources';
  }

  static String _rangeLabel(ExportState s) {
    if (s.preset != DatePreset.custom || s.customFrom == null) {
      return datePresetLabel(s.preset);
    }
    final DateTime last = s.customTo!.subtract(const Duration(days: 1));
    return '${formatDate(s.customFrom!)} – ${formatDate(last)}';
  }

  @override
  Widget build(BuildContext context) {
    final ExportBloc bloc = context.read<ExportBloc>();
    final List<SourceWithBalance> sources = context.select(
      (SourceListBloc b) => b.state.sources,
    );
    return BlocConsumer<ExportBloc, ExportState>(
      listenWhen: (ExportState a, ExportState b) => a.status != b.status,
      listener: (BuildContext context, ExportState s) {
        if (s.status == ExportStatus.done) {
          Navigator.of(context).pop();
        } else if (s.status == ExportStatus.failure) {
          showAppSnackBar(context, 'Could not export. Try again.', error: true);
        }
      },
      builder: (BuildContext context, ExportState s) {
        final bool none = s.status == ExportStatus.ready && s.count == 0;
        return SheetScaffold(
          title: 'Export to CSV',
          actions: <Widget>[
            AppButton(
              label: 'Cancel',
              variant: AppButtonVariant.tonal,
              onPressed: () => Navigator.of(context).pop(),
            ),
            AppButton(
              label: 'Export',
              icon: AppGlyphs.export,
              loading: s.status == ExportStatus.exporting,
              onPressed: s.count == 0 || s.status == ExportStatus.loading
                  ? null
                  : () => bloc.add(const ExportEvent.exportRequested()),
            ),
          ],
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              FilterSection(
                title: 'Date range',
                child: Wrap(
                  spacing: AppSpace.s1,
                  children: <Widget>[
                    for (final DatePreset p in presets)
                      PillChip(
                        label: p == DatePreset.custom && s.preset == p
                            ? _rangeLabel(s)
                            : p == DatePreset.thisYear
                            ? 'This year'
                            : datePresetLabel(p),
                        selected: s.preset == p,
                        onTap: p == DatePreset.custom
                            ? () => _pickCustom(context, s)
                            : () => bloc.add(ExportEvent.presetChanged(p)),
                      ),
                  ],
                ),
              ),
              FilterSection(
                title: 'Sources',
                child: PickerField(
                  icon: AppGlyphs.wallet,
                  label: _sourcesLabel(s, sources),
                  onTap: () => _pickSources(context, s),
                ),
              ),
              FieldMessage(
                s.status == ExportStatus.loading
                    ? 'Counting…'
                    : none
                    ? 'No transactions in this range.'
                    : '${s.count == 1 ? '1 transaction' : '${s.count} transactions'}'
                          ' · one .csv file, opens in Excel or Sheets',
                icon: AppGlyphs.info,
              ),
            ],
          ),
        );
      },
    );
  }
}

/// Checklist of sources; none checked means all.
class _SourcesSheet extends StatefulWidget {
  const _SourcesSheet({required this.sources, required this.initial});

  final List<SourceWithBalance> sources;
  final Set<int> initial;

  @override
  State<_SourcesSheet> createState() => _SourcesSheetState();
}

class _SourcesSheetState extends State<_SourcesSheet> {
  late Set<int> _ids = <int>{...widget.initial};

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    return SheetScaffold(
      title: 'Sources',
      actions: <Widget>[
        AppButton(
          label: 'Done',
          onPressed: () => Navigator.of(context).pop<Set<int>>(_ids),
        ),
      ],
      child: AppCard.flush(
        child: Column(
          children: <Widget>[
            ListRow(
              compact: true,
              title: 'All sources',
              trailing: Checkbox(
                value: _ids.isEmpty,
                activeColor: c.textPrimary,
                onChanged: (_) => setState(() => _ids = <int>{}),
              ),
              onTap: () => setState(() => _ids = <int>{}),
            ),
            for (final SourceWithBalance w in widget.sources)
              ListRow(
                compact: true,
                title: w.source.name,
                trailing: Checkbox(
                  value: _ids.contains(w.source.id),
                  activeColor: c.textPrimary,
                  onChanged: (_) => setState(() => _toggle(w.source.id)),
                ),
                onTap: () => setState(() => _toggle(w.source.id)),
              ),
          ],
        ),
      ),
    );
  }

  void _toggle(int id) {
    _ids = _ids.contains(id)
        ? (<int>{..._ids}..remove(id))
        : <int>{..._ids, id};
  }
}
