import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/widgets/app_card.dart';
import 'package:expense_manager_final/widgets/list_row.dart';

/// Overline title above a card of rows.
class SettingsGroup extends StatelessWidget {
  const SettingsGroup({super.key, required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: AppSpace.s2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          SectionTitle(title: title, overline: true),
          const SizedBox(height: AppSpace.s1),
          AppCard.flush(child: Column(children: children)),
        ],
      ),
    );
  }
}
