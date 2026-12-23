import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/widgets/skeleton.dart';
import 'package:expense_manager_final/services/router/router_path.dart';
import 'package:expense_manager_final/widgets/screen_header.dart';
import 'package:expense_manager_final/utils/app_glyphs.dart';
import 'package:expense_manager_final/blocs/category_list/category_list_bloc.dart';
import 'package:expense_manager_final/blocs/settings/settings_bloc.dart';
import 'package:expense_manager_final/blocs/source_list/source_list_bloc.dart';
import 'package:expense_manager_final/blocs/transaction_form/transaction_form_bloc.dart';
import 'package:expense_manager_final/repositories/transaction/transaction_repo.dart';
import 'package:expense_manager_final/screens/categories/widget/category_sheet.dart';
import 'package:expense_manager_final/screens/add_transaction/widget/amount_display.dart';
import 'package:expense_manager_final/screens/add_transaction/widget/category_chips.dart';
import 'package:expense_manager_final/screens/add_transaction/widget/transfer_accounts.dart';
import 'package:expense_manager_final/services/db/app_database.dart';
import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/services/db/db_exceptions.dart';
import 'package:expense_manager_final/services/db/tables.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/utils/app_icons.dart';
import 'package:expense_manager_final/utils/dates.dart';
import 'package:expense_manager_final/utils/error_messages.dart';
import 'package:expense_manager_final/utils/money.dart';
import 'package:expense_manager_final/widgets/app_button.dart';
import 'package:expense_manager_final/widgets/app_text_field.dart';
import 'package:expense_manager_final/widgets/choice_controls.dart';
import 'package:expense_manager_final/widgets/empty_state.dart';
import 'package:expense_manager_final/widgets/source_picker_sheet.dart';

/// Add or edit an expense, income or transfer. Pops `true` after saving.
class AddTransactionScreen extends StatelessWidget {
  const AddTransactionScreen({
    super.key,
    this.type = TransactionType.expense,
    this.sourceId,
    this.editId,
    this.copyOfId,
  });

  final TransactionType type;
  final int? sourceId;
  final int? editId;

  /// Duplicate: prefill from this transaction.
  final int? copyOfId;

  /// Reads `type` and `source` query parameters.
  static TransactionType typeFrom(String? value) =>
      TransactionType.values.firstWhere(
        (TransactionType t) => t.name == value,
        orElse: () => TransactionType.expense,
      );

  @override
  Widget build(BuildContext context) {
    final List<SourceWithBalance> sources = context
        .read<SourceListBloc>()
        .state
        .sources;
    return BlocProvider<TransactionFormBloc>(
      create: (BuildContext context) =>
          TransactionFormBloc(repo: context.read<TransactionRepo>())..add(
            TransactionFormEvent.started(
              type: type,
              editId: editId,
              copyOfId: copyOfId,
              sourceId:
                  sourceId ??
                  (sources.isEmpty ? null : sources.first.source.id),
            ),
          ),
      child: _AddView(amountFirst: editId == null && copyOfId == null),
    );
  }
}

class _AddView extends StatefulWidget {
  const _AddView({required this.amountFirst});

  final bool amountFirst;

  @override
  State<_AddView> createState() => _AddViewState();
}

class _AddViewState extends State<_AddView> {
  final TextEditingController _amount = TextEditingController();
  final FocusNode _amountFocus = FocusNode();
  final TextEditingController _note = TextEditingController();
  final ScrollController _scroll = ScrollController();
  bool _inputsLoaded = false;

  /// Save was pressed; scroll to the first error if the form has any.
  bool _revealErrors = false;

  @override
  void initState() {
    super.initState();
    _amountFocus.addListener(_onAmountFocus);
  }

  void _onAmountFocus() => setState(() {});

  /// Android's back button hides the keyboard but keeps the focus, so ask
  /// for the keyboard again in that case.
  void _editAmount() {
    if (_amountFocus.hasFocus) {
      SystemChannels.textInput.invokeMethod<void>('TextInput.show');
    } else {
      _amountFocus.requestFocus();
    }
  }

  @override
  void dispose() {
    _amountFocus
      ..removeListener(_onAmountFocus)
      ..dispose();
    _scroll.dispose();
    _amount.dispose();
    _note.dispose();
    super.dispose();
  }

  TransactionFormBloc get _bloc => context.read<TransactionFormBloc>();

  void _save(TransactionFormState s) {
    FocusScope.of(context).unfocus();
    // The same errors again emit no new state.
    if (s.missing.isNotEmpty) _scrollToTop();
    _revealErrors = true;
    _bloc.add(const TransactionFormEvent.submitted());
  }

  /// Required fields are at the top; the save button is always visible, so
  /// they can be scrolled away when it is pressed.
  void _scrollToTop() {
    if (!_scroll.hasClients) return;
    _scroll.animateTo(0, duration: AppDuration.base, curve: Curves.easeOut);
  }

  Future<void> _pickDate(DateTime current) async {
    // Done with the amount: bring the save button back.
    _amountFocus.unfocus();
    final DateTime now = DateTime.now();
    final DateTime? day = await showDatePicker(
      context: context,
      initialDate: current,
      firstDate: DateTime(2000),
      lastDate: DateTime(now.year + 1, 12, 31),
    );
    if (day == null) return;
    _bloc.add(
      TransactionFormEvent.dateChanged(
        DateTime(day.year, day.month, day.day, current.hour, current.minute),
      ),
    );
  }

  Future<void> _pickSource(
    TransactionFormState s,
    String symbol, {
    required bool destination,
  }) async {
    _amountFocus.unfocus();
    final String title = destination
        ? 'Send to'
        : (s.type == TransactionType.income ? 'Deposit to' : 'Pay from');
    final int? id = await showSourcePicker(
      context,
      title: title,
      symbol: symbol,
      selectedId: destination ? s.toSourceId : s.sourceId,
      exclude: s.isTransfer ? (destination ? s.sourceId : s.toSourceId) : null,
    );
    if (id == null) return;
    _bloc.add(
      destination
          ? TransactionFormEvent.toSourceSelected(id)
          : TransactionFormEvent.sourceSelected(id),
    );
  }

  /// Picks defaults the user has not chosen yet: the first source, and for
  /// a transfer, another source as the destination. Runs when the form or
  /// the source list changes.
  void _fillDefaults(TransactionFormState s, List<SourceWithBalance> sources) {
    if (s.loadStatus != TransactionFormLoadStatus.loaded || s.isEditing) {
      return;
    }
    if (s.sourceId == null && sources.isNotEmpty) {
      _bloc.add(TransactionFormEvent.sourceSelected(sources.first.source.id));
      return;
    }
    if (s.isTransfer && s.toSourceId == null) {
      for (final SourceWithBalance o in sources) {
        if (o.source.id != s.sourceId) {
          _bloc.add(TransactionFormEvent.toSourceSelected(o.source.id));
          return;
        }
      }
    }
  }

  void _onState(BuildContext context, TransactionFormState s) {
    _fillDefaults(s, context.read<SourceListBloc>().state.sources);
    if (s.status == TransactionFormStatus.success) {
      context.pop(true);
    }
    if (_revealErrors) {
      _revealErrors = false;
      if (s.missing.isNotEmpty) _scrollToTop();
    }
    if (!_inputsLoaded && s.loadStatus == TransactionFormLoadStatus.loaded) {
      _inputsLoaded = true;
      _note.text = s.note;
      _amount.text = s.amountText;
      if (widget.amountFirst) _amountFocus.requestFocus();
    }
  }

  /// "New" chip: the new-category sheet, then selects what was added.
  Future<void> _newCategory(CategoryKind kind) async {
    _amountFocus.unfocus();
    final CategoryListBloc list = context.read<CategoryListBloc>();
    final Set<int> before = <int>{
      for (final CategoryEntry c in list.state.ofKind(kind)) c.id,
    };
    final CategorySheetResult? r = await showCategorySheet(context, kind: kind);
    if (r != CategorySheetResult.added || !mounted) return;
    list.add(const CategoryListEvent.fetched());
    final CategoryListState loaded = await list.stream.firstWhere(
      (CategoryListState st) =>
          st.status == CategoryListStatus.loaded &&
          st.ofKind(kind).any((CategoryEntry c) => !before.contains(c.id)),
    );
    if (!mounted) return;
    final CategoryEntry added = loaded
        .ofKind(kind)
        .firstWhere((CategoryEntry c) => !before.contains(c.id));
    _bloc.add(TransactionFormEvent.categorySelected(added.id));
  }

  @override
  Widget build(BuildContext context) {
    final String symbol = context.select(
      (SettingsBloc b) => b.state.currencySymbol,
    );
    return BlocListener<SourceListBloc, SourceListState>(
      listener: (BuildContext context, SourceListState list) =>
          _fillDefaults(_bloc.state, list.sources),
      child: BlocConsumer<TransactionFormBloc, TransactionFormState>(
        listener: _onState,
        builder: (BuildContext context, TransactionFormState s) {
          if (s.loadStatus == TransactionFormLoadStatus.failure) {
            return Scaffold(
              body: SafeArea(
                child: EmptyState(
                  icon: AppGlyphs.search,
                  title: 'Transaction not found',
                  message: 'It may have been deleted.',
                  action: AppButton(
                    label: 'Close',
                    expand: false,
                    onPressed: () => context.pop(),
                  ),
                ),
              ),
            );
          }
          if (s.loadStatus != TransactionFormLoadStatus.loaded) {
            return const Scaffold(
              body: SafeArea(
                child: Column(
                  children: <Widget>[
                    PushHeader(title: '', close: true),
                    Expanded(
                      child: SkeletonBody(
                        label: 'Loading transaction',
                        children: <Widget>[
                          SkeletonBar(
                            height: AppSize.control,
                            radius: AppRadius.full,
                          ),
                          SizedBox(height: AppSpace.s3),
                          Center(child: SkeletonBar(height: 48, width: 144)),
                          SizedBox(height: AppSpace.s3),
                          SkeletonBar(height: 152, radius: AppRadius.md),
                          SizedBox(height: AppSpace.s3),
                          SkeletonBar(
                            height: AppSize.control,
                            radius: AppRadius.md,
                          ),
                          SizedBox(height: AppSpace.s3),
                          SkeletonBar(
                            height: AppSize.control,
                            radius: AppRadius.md,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          }
          final bool missingAmount = s.missing.contains(
            TransactionFormField.amount,
          );
          final DbException? dbError = s.error;
          final bool overdraft = dbError is InsufficientBalanceException;
          final DbException? tooMuch = _transferTooMuch(
            s,
            context.watch<SourceListBloc>().state,
          );
          return Scaffold(
            body: SafeArea(
              child: Column(
                children: <Widget>[
                  PushHeader(
                    title: s.isEditing ? 'Edit transaction' : 'New transaction',
                    close: true,
                  ),
                  Expanded(
                    child: ListView(
                      controller: _scroll,
                      keyboardDismissBehavior:
                          ScrollViewKeyboardDismissBehavior.onDrag,
                      padding: const EdgeInsets.fromLTRB(
                        AppSpace.s2,
                        AppSpace.s1,
                        AppSpace.s2,
                        AppSpace.s2,
                      ),
                      children: <Widget>[
                        AppSegmented<TransactionType>(
                          selected: s.type,
                          onChanged: (TransactionType t) =>
                              _bloc.add(TransactionFormEvent.typeChanged(t)),
                          segments: const <Segment<TransactionType>>[
                            (
                              value: TransactionType.expense,
                              label: 'Expense',
                              icon: AppGlyphs.up,
                              accent: SegmentAccent.danger,
                            ),
                            (
                              value: TransactionType.income,
                              label: 'Income',
                              icon: AppGlyphs.down,
                              accent: SegmentAccent.success,
                            ),
                            (
                              value: TransactionType.transfer,
                              label: 'Transfer',
                              icon: AppGlyphs.swap,
                              accent: SegmentAccent.brand,
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpace.s2),
                        AmountDisplay(
                          text: s.amountText,
                          symbol: symbol,
                          editing: _amountFocus.hasFocus,
                          controller: _amount,
                          focusNode: _amountFocus,
                          onChanged: (String v) =>
                              _bloc.add(TransactionFormEvent.amountChanged(v)),
                          error: missingAmount
                              ? 'Enter an amount above ${formatMoney(0, symbol)}'
                              : null,
                          onTap: _editAmount,
                        ),
                        const SizedBox(height: AppSpace.s2),
                        if (s.isTransfer)
                          TransferAccounts(
                            state: s,
                            symbol: symbol,
                            error: tooMuch != null
                                ? errorMessage(tooMuch, symbol: symbol)
                                : (overdraft ||
                                          dbError is SameSourceTransferException
                                      ? errorMessage(dbError, symbol: symbol)
                                      : null),
                            onPickFrom: () =>
                                _pickSource(s, symbol, destination: false),
                            onPickTo: () =>
                                _pickSource(s, symbol, destination: true),
                            onSwap: () => _bloc.add(
                              const TransactionFormEvent.sourcesSwapped(),
                            ),
                          )
                        else ...<Widget>[
                          CategoryChips(
                            kind: s.type == TransactionType.income
                                ? CategoryKind.income
                                : CategoryKind.expense,
                            selectedId: s.categoryId,
                            error:
                                s.missing.contains(
                                  TransactionFormField.category,
                                )
                                ? 'Pick a category'
                                : null,
                            onSelected: (int id) {
                              _amountFocus.unfocus();
                              _bloc.add(
                                TransactionFormEvent.categorySelected(id),
                              );
                            },
                            onManage: () =>
                                context.push<void>(RoutePath.categories),
                            onNew: () => _newCategory(
                              s.type == TransactionType.income
                                  ? CategoryKind.income
                                  : CategoryKind.expense,
                            ),
                          ),
                          const SizedBox(height: AppSpace.s2),
                          _SourceField(
                            state: s,
                            error: overdraft
                                ? errorMessage(dbError, symbol: symbol)
                                : (s.missing.contains(
                                        TransactionFormField.source,
                                      )
                                      ? 'Pick a source'
                                      : null),
                            onTap: () =>
                                _pickSource(s, symbol, destination: false),
                          ),
                        ],
                        const SizedBox(height: AppSpace.s2),
                        FieldLabel(
                          label: 'Date',
                          child: PickerField(
                            icon: AppGlyphs.calendar,
                            label: _dateLabel(s.occurredAt ?? DateTime.now()),
                            onTap: () =>
                                _pickDate(s.occurredAt ?? DateTime.now()),
                          ),
                        ),
                        const SizedBox(height: AppSpace.s2),
                        FieldLabel(
                          label: 'Note',
                          optional: true,
                          child: AppTextField(
                            controller: _note,
                            hint: 'Add a note',
                            prefixIcon: AppGlyphs.note,
                            lines: 3,
                            maxLength: 200,
                            textCapitalization: TextCapitalization.sentences,
                            onChanged: (String v) =>
                                _bloc.add(TransactionFormEvent.noteChanged(v)),
                          ),
                        ),
                        if (tooMuch != null) ...<Widget>[
                          const SizedBox(height: AppSpace.s2),
                          FieldMessage(
                            'From and To must be different. Only credit '
                            'cards can go below ${symbol}0.',
                            icon: AppGlyphs.info,
                          ),
                        ],
                      ],
                    ),
                  ),
                  StickyFoot(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: <Widget>[
                        if (dbError != null &&
                            !overdraft &&
                            dbError
                                is! SameSourceTransferException) ...<Widget>[
                          FieldMessage(
                            errorMessage(dbError, symbol: symbol),
                            error: true,
                          ),
                          const SizedBox(height: AppSpace.s1),
                        ],
                        // The iOS number keyboard has no Done key; Next
                        // closes it.
                        if (_amountFocus.hasFocus)
                          AppButton(
                            label: 'Next',
                            onPressed: _amountFocus.unfocus,
                          )
                        else
                          AppButton(
                            label: _saveLabel(s, symbol),
                            loading: s.isSaving,
                            onPressed: tooMuch != null ? null : () => _save(s),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  /// Known before saving: a new transfer over the balance of a source that
  /// can't go below zero. Edits are checked on save, because the balance
  /// already includes the old amount.
  static DbException? _transferTooMuch(
    TransactionFormState s,
    SourceListState sources,
  ) {
    if (!s.isTransfer || s.isEditing || s.sourceId == null) return null;
    final SourceWithBalance? from = sources.byId(s.sourceId!);
    if (from == null ||
        from.source.type == SourceType.credit ||
        s.amount <= from.balance) {
      return null;
    }
    return InsufficientBalanceException(
      sourceName: from.source.name,
      available: from.balance,
    );
  }

  static String _dateLabel(DateTime d) {
    final DateTime now = DateTime.now();
    final String day = '${monthShort[d.month - 1]} ${d.day}';
    if (isSameDay(d, now)) return 'Today, $day';
    if (isSameDay(d, now.subtract(const Duration(days: 1)))) {
      return 'Yesterday, $day';
    }
    return formatDate(d);
  }

  static String _saveLabel(TransactionFormState s, String symbol) {
    if (s.isEditing) return 'Save changes';
    return switch (s.type) {
      TransactionType.expense => 'Save expense',
      TransactionType.income => 'Save income',
      TransactionType.transfer =>
        s.amount > 0 ? 'Transfer ${formatMoney(s.amount, symbol)}' : 'Transfer',
    };
  }
}

class _SourceField extends StatelessWidget {
  const _SourceField({
    required this.state,
    required this.error,
    required this.onTap,
  });

  final TransactionFormState state;
  final String? error;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final SourceWithBalance? source = state.sourceId == null
        ? null
        : context.select((SourceListBloc b) => b.state.byId(state.sourceId!));
    return FieldLabel(
      label: state.type == TransactionType.income ? 'Deposit to' : 'Source',
      error: error,
      child: PickerField(
        icon: source == null
            ? AppGlyphs.wallet
            : AppIcons.source(source.source.type),
        label: source?.source.name ?? 'Choose a source',
        placeholder: source == null,
        hasError: error != null,
        onTap: onTap,
      ),
    );
  }
}
