import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/utils/app_glyphs.dart';
import 'package:expense_manager_final/themes/app_colors.dart';
import 'package:expense_manager_final/themes/app_theme.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/utils/amount_input.dart';
import 'package:expense_manager_final/widgets/amount_keypad.dart';
import 'package:expense_manager_final/widgets/icon_tile.dart';

/// Four PIN dots; [filled] are dark.
class PinDots extends StatelessWidget {
  const PinDots({super.key, required this.filled, this.length = 4});

  final int filled;
  final int length;

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    return Semantics(
      label: '$filled of $length digits entered',
      liveRegion: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          for (int i = 0; i < length; i++)
            Padding(
              padding: EdgeInsets.only(left: i == 0 ? 0 : AppSpace.s2),
              child: AnimatedContainer(
                duration: AppDuration.fast,
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: i < filled ? c.textPrimary : null,
                  border: i < filled
                      ? null
                      : Border.all(color: c.borderStrong, width: 2),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Full-screen PIN entry: app icon, title, dots, message, keypad and an
/// optional button under it ("Use Face ID").
class PinPad extends StatelessWidget {
  const PinPad({
    super.key,
    required this.title,
    required this.filled,
    required this.onDigit,
    required this.onDelete,
    this.message,
    this.error = false,
    this.footer,
  });

  final String title;
  final int filled;
  final ValueChanged<String> onDigit;
  final VoidCallback onDelete;

  /// Shown under the dots; red when [error].
  final String? message;
  final bool error;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpace.s2,
        0,
        AppSpace.s2,
        AppSpace.s3,
      ),
      child: Column(
        children: <Widget>[
          const Spacer(),
          IconTile(
            icon: AppGlyphs.wallet,
            tone: (fg: c.brand, bg: c.brandSubtle),
            size: 64,
          ),
          const SizedBox(height: AppSpace.s2),
          Text(
            title,
            // Tabular figures would widen the hyphen in "4-digit".
            style: context.text.h2.copyWith(
              fontFeatures: const <FontFeature>[],
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpace.s2),
          PinDots(filled: filled),
          const SizedBox(height: AppSpace.s2),
          SizedBox(
            height: 20,
            child: message == null
                ? null
                : Semantics(
                    liveRegion: true,
                    child: Text(
                      message!,
                      textAlign: TextAlign.center,
                      style: context.text.bodySm.copyWith(
                        color: error ? c.danger : c.textSecondary,
                      ),
                    ),
                  ),
          ),
          const Spacer(),
          AmountKeypad(
            showDot: false,
            onKey: (String key) =>
                key == AmountKey.backspace ? onDelete() : onDigit(key),
          ),
          if (footer != null) ...<Widget>[
            const SizedBox(height: AppSpace.s3),
            footer!,
          ],
        ],
      ),
    );
  }
}
