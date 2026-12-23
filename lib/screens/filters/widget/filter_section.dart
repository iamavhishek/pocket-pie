import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/themes/app_theme.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';

/// Labeled block on the Filters screen, 24 above the next one.
class FilterSection extends StatelessWidget {
  const FilterSection({
    super.key,
    required this.title,
    required this.child,
    this.footer,
  });

  final String title;
  final Widget child;

  /// Second line, 8 below [child].
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpace.s2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpace.s1),
            child: Semantics(
              header: true,
              child: Text(title, style: context.text.label),
            ),
          ),
          const SizedBox(height: AppSpace.s1),
          child,
          if (footer != null) ...<Widget>[
            const SizedBox(height: AppSpace.s1),
            footer!,
          ],
        ],
      ),
    );
  }
}
