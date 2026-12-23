import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/utils/app_glyphs.dart';
import 'package:expense_manager_final/widgets/app_icon.dart';
import 'package:expense_manager_final/themes/app_colors.dart';
import 'package:expense_manager_final/themes/app_theme.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';

/// Inline message box: red for errors, indigo for info.
class AppBanner extends StatelessWidget {
  const AppBanner({
    super.key,
    this.title,
    required this.message,
    this.danger = true,
  });

  final String? title;
  final String message;
  final bool danger;

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    return Semantics(
      liveRegion: true,
      container: true,
      child: Container(
        padding: const EdgeInsets.all(AppSpace.s2),
        decoration: BoxDecoration(
          color: danger ? c.dangerSubtle : c.brandSubtle,
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            AppIcon(
              danger ? AppGlyphs.alert : AppGlyphs.info,
              color: danger ? c.danger : c.brand,
            ),
            const SizedBox(width: AppSpace.s2),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  if (title != null) Text(title!, style: context.text.h4),
                  Text(
                    message,
                    style: context.text.bodySm.copyWith(color: c.textPrimary),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
