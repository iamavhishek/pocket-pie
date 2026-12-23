import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/blocs/settings/settings_bloc.dart';
import 'package:expense_manager_final/blocs/source_mutation/source_mutation_bloc.dart';
import 'package:expense_manager_final/repositories/source/source_repo.dart';
import 'package:expense_manager_final/services/db/db_exceptions.dart';
import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/services/db/sources_dao.dart';
import 'package:expense_manager_final/services/db/tables.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/utils/amount_input.dart';
import 'package:expense_manager_final/utils/error_messages.dart';
import 'package:expense_manager_final/utils/money.dart';
import 'package:expense_manager_final/widgets/app_button.dart';
import 'package:expense_manager_final/widgets/app_sheet.dart';
import 'package:expense_manager_final/widgets/app_text_field.dart';
import 'package:expense_manager_final/widgets/source_type_picker.dart';

/// Add a source, or edit [editing]. Returns the source id when saved.
Future<int?> showSourceSheet(
  BuildContext context, {
  SourceWithBalance? editing,
}) => showAppSheet<int>(
  context,
  builder: (BuildContext context) => BlocProvider<SourceMutationBloc>(
    create: (BuildContext context) =>
        SourceMutationBloc(repo: context.read<SourceRepo>()),
    child: _SourceSheet(editing: editing),
  ),
);

class _SourceSheet extends StatefulWidget {
  const _SourceSheet({required this.editing});

  final SourceWithBalance? editing;

  @override
  State<_SourceSheet> createState() => _SourceSheetState();
}

class _SourceSheetState extends State<_SourceSheet> {
  late final TextEditingController _name = TextEditingController(
    text: widget.editing?.source.name ?? '',
  );
  late final TextEditingController _balance = TextEditingController(
    text: widget.editing == null || widget.editing!.source.openingBalance == 0
        ? ''
        : minorToAmountInput(widget.editing!.source.openingBalance.abs()),
  );
  late SourceType _type = widget.editing?.source.type ?? SourceType.bank;

  /// Shown after a failed save; cleared on input.
  DbException? _error;
  bool _nameMissing = false;

  @override
  void dispose() {
    _name.dispose();
    _balance.dispose();
    super.dispose();
  }

  void _save() {
    final String name = _name.text.trim();
    if (name.isEmpty) {
      setState(() => _nameMissing = true);
      return;
    }
    final int opening = parseAmountMinor(_balance.text);
    final SourceWithBalance? e = widget.editing;
    context.read<SourceMutationBloc>().add(
      e == null
          ? SourceMutationEvent.added(
              name: name,
              type: _type,
              openingBalance: opening,
            )
          : SourceMutationEvent.edited(
              e.source.id,
              name: name,
              type: _type,
              openingBalance: opening,
            ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final String symbol = context.select(
      (SettingsBloc b) => b.state.currencySymbol,
    );
    final bool editing = widget.editing != null;
    return BlocConsumer<SourceMutationBloc, SourceMutationState>(
      listener: (BuildContext context, SourceMutationState s) {
        if (s.status == SourceMutationStatus.success) {
          Navigator.of(context).pop(s.sourceId);
        } else if (s.status == SourceMutationStatus.failure) {
          setState(() => _error = s.error);
        }
      },
      builder: (BuildContext context, SourceMutationState s) {
        final DbException? err = _error;
        final String? nameError = _nameMissing
            ? 'Enter a name.'
            : (err is DuplicateNameException || err is InvalidNameException
                  ? errorMessage(err, symbol: symbol)
                  : null);
        final String? otherError =
            err != null &&
                err is! DuplicateNameException &&
                err is! InvalidNameException
            ? errorMessage(err, symbol: symbol)
            : (s.status == SourceMutationStatus.failure && err == null
                  ? errorMessage(null)
                  : null);
        return SheetScaffold(
          title: editing ? 'Edit source' : 'Add source',
          actions: <Widget>[
            AppButton(
              label: 'Cancel',
              variant: AppButtonVariant.tonal,
              onPressed: () => Navigator.of(context).pop(),
            ),
            AppButton(
              label: editing ? 'Save' : 'Add source',
              loading: s.status == SourceMutationStatus.saving,
              onPressed: _save,
            ),
          ],
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              FieldLabel(
                label: 'Name',
                error: nameError,
                child: AppTextField(
                  controller: _name,
                  hint: 'e.g. Savings',
                  autofocus: !editing,
                  hasError: nameError != null,
                  maxLength: SourcesDao.maxNameLength,
                  textCapitalization: TextCapitalization.sentences,
                  onChanged: (_) => setState(() {
                    _nameMissing = false;
                    _error = null;
                  }),
                ),
              ),
              const SizedBox(height: AppSpace.s2),
              FieldLabel(
                label: 'Type',
                child: SourceTypePicker(
                  selected: _type,
                  onChanged: (SourceType t) => setState(() => _type = t),
                ),
              ),
              const SizedBox(height: AppSpace.s2),
              FieldLabel(
                label: 'Opening balance',
                helper: 'Leave empty to start at ${formatMoney(0, symbol)}',
                error: otherError,
                child: AppTextField(
                  controller: _balance,
                  hint: '0.00',
                  prefix: symbol,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  inputFormatters: <TextInputFormatter>[AmountInputFormatter()],
                  onChanged: (_) => setState(() => _error = null),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
