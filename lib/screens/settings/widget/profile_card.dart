import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/themes/app_theme.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/utils/app_glyphs.dart';
import 'package:expense_manager_final/widgets/app_card.dart';
import 'package:expense_manager_final/widgets/icon_tile.dart';
import 'package:expense_manager_final/widgets/list_row.dart';

/// Picture, name and email at the top of Settings. Shows a placeholder
/// picture, and placeholder text when there is no [name] or [email]. Tap to
/// edit.
class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key, this.name, this.email, required this.onTap});

  static const String placeholderName = 'John Doe';
  static const String placeholderEmail = 'john.doe@example.com';

  final String? name;
  final String? email;
  final VoidCallback onTap;

  static String _or(String? value, String placeholder) {
    final String v = value?.trim() ?? '';
    return v.isEmpty ? placeholder : v;
  }

  @override
  Widget build(BuildContext context) {
    return AppCard.flush(
      child: Semantics(
        button: true,
        hint: 'Edit profile',
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadius.lg - AppSpace.half),
          child: Padding(
            padding: const EdgeInsets.all(AppSpace.tight),
            child: Row(
              spacing: AppSpace.tight,
              children: <Widget>[
                IconTile(
                  icon: AppGlyphs.user,
                  tone: context.colors.brandTone,
                  size: 56,
                  round: true,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        _or(name, placeholderName),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.text.h3,
                      ),
                      Text(
                        _or(email, placeholderEmail),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.text.bodySm.copyWith(
                          color: context.colors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                const RowChevron(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
