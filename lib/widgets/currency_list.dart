import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/themes/app_colors.dart';
import 'package:expense_manager_final/themes/app_theme.dart';
import 'package:expense_manager_final/utils/currencies.dart';
import 'package:expense_manager_final/widgets/app_card.dart';
import 'package:expense_manager_final/widgets/choice_controls.dart';
import 'package:expense_manager_final/widgets/list_row.dart';

/// Card of currencies with radio dots (onboarding and Settings).
class CurrencyList extends StatelessWidget {
  const CurrencyList({
    super.key,
    required this.selectedCode,
    required this.onSelected,
    this.query = '',
  });

  final String selectedCode;
  final ValueChanged<Currency> onSelected;

  /// Filters by name or code.
  final String query;

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    final String q = query.trim().toLowerCase();
    final List<Currency> shown = currencies
        .where(
          (Currency x) =>
              q.isEmpty ||
              x.name.toLowerCase().contains(q) ||
              x.code.toLowerCase().contains(q),
        )
        .toList();
    if (shown.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(24),
        child: Text(
          'No currency matches “$query”.',
          textAlign: TextAlign.center,
          style: context.text.bodySm.copyWith(color: c.textSecondary),
        ),
      );
    }
    return AppCard.flush(
      child: RadioGroupColumn(
        children: <Widget>[
          for (final Currency x in shown)
            Semantics(
              inMutuallyExclusiveGroup: true,
              checked: x.code == selectedCode,
              child: ListRow(
                title: x.name,
                subtitle: '${x.code} · ${x.symbol}',
                trailing: RadioDot(checked: x.code == selectedCode),
                onTap: () => onSelected(x),
              ),
            ),
        ],
      ),
    );
  }
}

/// Column wrapper so screen readers treat the rows as one group.
class RadioGroupColumn extends StatelessWidget {
  const RadioGroupColumn({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) =>
      Semantics(container: true, child: Column(children: children));
}
