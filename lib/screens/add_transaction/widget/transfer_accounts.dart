import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/widgets/app_text_field.dart';
import 'package:expense_manager_final/utils/app_glyphs.dart';
import 'package:expense_manager_final/widgets/app_icon.dart';
import 'package:expense_manager_final/blocs/source_list/source_list_bloc.dart';
import 'package:expense_manager_final/blocs/transaction_form/transaction_form_bloc.dart';
import 'package:expense_manager_final/services/db/db_models.dart';
import 'package:expense_manager_final/themes/app_colors.dart';
import 'package:expense_manager_final/themes/app_theme.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/utils/app_icons.dart';
import 'package:expense_manager_final/utils/money.dart';
import 'package:expense_manager_final/widgets/icon_tile.dart';
import 'package:expense_manager_final/widgets/source_type_picker.dart';

/// From and To cards with balance previews and a swap button.
class TransferAccounts extends StatelessWidget {
  const TransferAccounts({
    super.key,
    required this.state,
    required this.symbol,
    required this.onPickFrom,
    required this.onPickTo,
    required this.onSwap,
    this.error,
  });

  final TransactionFormState state;
  final String symbol;
  final VoidCallback onPickFrom;
  final VoidCallback onPickTo;
  final VoidCallback onSwap;

  /// Shown under From (overdraft, same source).
  final String? error;

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    final SourceListState sources = context.watch<SourceListBloc>().state;
    final SourceWithBalance? from = state.sourceId == null
        ? null
        : sources.byId(state.sourceId!);
    final SourceWithBalance? to = state.toSourceId == null
        ? null
        : sources.byId(state.toSourceId!);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: <Widget>[
            Column(
              children: <Widget>[
                _AccountCard(
                  label: 'From',
                  source: from,
                  delta: -state.amount,
                  symbol: symbol,
                  hasError:
                      error != null ||
                      state.missing.contains(TransactionFormField.source),
                  onTap: onPickFrom,
                ),
                const SizedBox(height: AppSpace.s2),
                _AccountCard(
                  label: 'To',
                  source: to,
                  delta: state.amount,
                  symbol: symbol,
                  hasError: state.missing.contains(
                    TransactionFormField.toSource,
                  ),
                  onTap: onPickTo,
                ),
              ],
            ),
            Semantics(
              button: true,
              label: 'Swap from and to',
              excludeSemantics: true,
              onTap: onSwap,
              child: Container(
                // 4 page-colored ring around the 40 button: 48 in all, which
                // reaches just up to the balance lines.
                padding: const EdgeInsets.all(AppSpace.half),
                decoration: BoxDecoration(
                  color: c.bgPage,
                  shape: BoxShape.circle,
                ),
                child: Material(
                  color: c.inverse,
                  shape: const CircleBorder(),
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: onSwap,
                    highlightColor: c.pressOn(c.onInverse),
                    child: SizedBox.square(
                      dimension: AppSize.pill,
                      child: Center(
                        child: AppIcon(
                          AppGlyphs.swap,
                          size: 20,
                          color: c.onInverse,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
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

class _AccountCard extends StatelessWidget {
  const _AccountCard({
    required this.label,
    required this.source,
    required this.delta,
    required this.symbol,
    required this.hasError,
    required this.onTap,
  });

  final String label;
  final SourceWithBalance? source;

  /// Change to the balance if saved (negative for From).
  final int delta;
  final String symbol;
  final bool hasError;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    final SourceWithBalance? s = source;
    return Semantics(
      button: true,
      label: '$label: ${s?.source.name ?? 'choose a source'}',
      child: FieldSurface(
        hasError: hasError,
        child: InkWell(
          onTap: onTap,
          child: Container(
            // Same height with and without a source, so the swap button
            // sits on the gap.
            constraints: const BoxConstraints(minHeight: 92),
            padding: const EdgeInsets.all(AppSpace.s2),
            child: Row(
              children: <Widget>[
                if (s == null)
                  IconTile(icon: AppGlyphs.add, tone: c.neutral)
                else
                  IconTile(
                    icon: AppIcons.source(s.source.type),
                    tone: SourceTypePicker.toneOf(c, s.source.type),
                  ),
                const SizedBox(width: AppSpace.s2),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        label,
                        style: context.text.caption.copyWith(
                          color: c.textSecondary,
                        ),
                      ),
                      Text(
                        s?.source.name ?? 'Choose a source',
                        style: context.text.bodyMedium.copyWith(
                          color: s == null ? c.textSecondary : null,
                        ),
                      ),
                      if (s != null)
                        Text.rich(
                          TextSpan(
                            style: context.text.bodySm.copyWith(
                              color: c.textSecondary,
                            ),
                            children: <InlineSpan>[
                              TextSpan(text: formatMoney(s.balance, symbol)),
                              if (delta != 0) ...<InlineSpan>[
                                const TextSpan(text: ' → '),
                                TextSpan(
                                  text: formatMoney(s.balance + delta, symbol),
                                  style: TextStyle(
                                    color: hasError ? c.danger : c.textPrimary,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
                AppIcon(AppGlyphs.chevronDown, color: c.textSecondary),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
