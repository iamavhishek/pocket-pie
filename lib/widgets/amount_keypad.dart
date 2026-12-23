import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/utils/app_glyphs.dart';
import 'package:expense_manager_final/widgets/app_icon.dart';
import 'package:expense_manager_final/themes/app_colors.dart';
import 'package:expense_manager_final/themes/app_theme.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/utils/amount_input.dart';

/// 3×4 keypad with 56-high keys. Sends `0`–`9`, [AmountKey.dot] and
/// [AmountKey.backspace]. Without [showDot] the dot key is blank (PIN).
class AmountKeypad extends StatelessWidget {
  const AmountKeypad({super.key, required this.onKey, this.showDot = true});

  final ValueChanged<String> onKey;
  final bool showDot;

  static const List<String> _keys = <String>[
    '1',
    '2',
    '3',
    '4',
    '5',
    '6',
    '7',
    '8',
    '9',
    AmountKey.dot,
    '0',
    AmountKey.backspace,
  ];

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    return GridView.count(
      crossAxisCount: 3,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisExtent: AppSize.keypadKey,
      mainAxisSpacing: AppSpace.s1,
      crossAxisSpacing: AppSpace.s1,
      padding: EdgeInsets.zero,
      children: <Widget>[
        for (final String key in _keys)
          if (key == AmountKey.dot && !showDot)
            const SizedBox.shrink()
          else
            Semantics(
              button: true,
              label: key == AmountKey.backspace
                  ? 'Delete'
                  : (key == AmountKey.dot ? 'Decimal point' : key),
              child: InkWell(
                borderRadius: BorderRadius.circular(AppRadius.md),
                onTap: () {
                  HapticFeedback.selectionClick();
                  onKey(key);
                },
                child: SizedBox(
                  height: AppSize.keypadKey,
                  child: Center(
                    child: key == AmountKey.backspace
                        ? AppIcon(AppGlyphs.backspace, color: c.textPrimary)
                        : Text(key, style: context.text.key),
                  ),
                ),
              ),
            ),
      ],
    );
  }
}
