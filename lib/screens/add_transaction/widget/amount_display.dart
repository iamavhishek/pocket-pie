import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/widgets/hero_card.dart';
import 'package:expense_manager_final/widgets/app_icon.dart';
import 'package:expense_manager_final/utils/app_glyphs.dart';
import 'package:expense_manager_final/themes/app_colors.dart';
import 'package:expense_manager_final/themes/app_theme.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/utils/amount_input.dart';

/// Large amount with the currency symbol over an invisible text field
/// that takes input from the system keyboard. Shows a caret while the
/// field is focused and smaller cents once done.
class AmountDisplay extends StatelessWidget {
  const AmountDisplay({
    super.key,
    required this.text,
    required this.symbol,
    required this.editing,
    required this.onTap,
    required this.controller,
    required this.focusNode,
    required this.onChanged,
    this.error,
  });

  /// Amount text as typed ("12.4").
  final String text;
  final String symbol;
  final bool editing;
  final VoidCallback onTap;
  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueChanged<String> onChanged;
  final String? error;

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    final bool empty = text.isEmpty;
    final String whole = _group(empty ? '0' : text.split('.').first);
    final String cents = text.contains('.') ? '.${text.split('.').last}' : '';
    final Color ink = empty
        ? (error != null ? c.textSecondary : c.textDisabled)
        : c.textPrimary;
    return Semantics(
      button: true,
      label:
          'Amount $symbol${empty ? '0' : text}. '
          '${error == null ? '' : '$error. '}Tap to edit.',
      onTap: onTap,
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        // The text field inside would keep the focus tint on while typing.
        focusColor: Colors.transparent,
        // The caret answers the tap; a tint here is a big gray block.
        highlightColor: Colors.transparent,
        child: Padding(
          padding: EdgeInsets.symmetric(
            vertical: editing ? AppSpace.s2 : AppSpace.s1,
          ),
          child: Stack(
            fit: StackFit.passthrough,
            alignment: Alignment.center,
            children: <Widget>[
              Positioned.fill(
                child: IgnorePointer(
                  child: Opacity(
                    opacity: 0,
                    child: TextField(
                      controller: controller,
                      focusNode: focusNode,
                      onChanged: onChanged,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      inputFormatters: <TextInputFormatter>[
                        AmountEntryFormatter(),
                      ],
                      showCursor: false,
                      enableInteractiveSelection: false,
                      autocorrect: false,
                      enableSuggestions: false,
                      decoration: const InputDecoration.collapsed(
                        hintText: null,
                      ),
                    ),
                  ),
                ),
              ),
              Column(
                children: <Widget>[
                  Text(
                    'Amount',
                    style: context.text.caption.copyWith(
                      color: c.textSecondary,
                    ),
                  ),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: editing
                        ? Row(
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              // The 0 is only a hint that typing replaces, so
                              // the caret goes before it.
                              Text(
                                empty ? symbol : '$symbol$whole$cents',
                                style: context.text.amount.copyWith(
                                  color: c.textPrimary,
                                ),
                              ),
                              const _Caret(),
                              if (empty)
                                Text(
                                  whole,
                                  style: context.text.amount.copyWith(
                                    color: ink,
                                  ),
                                ),
                            ],
                          )
                        : AmountText(
                            whole: '$symbol$whole',
                            cents: cents.isEmpty
                                ? '.00'
                                : cents.padRight(3, '0'),
                            color: ink,
                            style: context.text.amount,
                          ),
                  ),
                  if (error != null) ...<Widget>[
                    const SizedBox(height: AppSpace.s1),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        AppIcon(AppGlyphs.alert, size: 16, color: c.danger),
                        const SizedBox(width: AppSpace.s1),
                        Flexible(
                          child: Text(
                            error!,
                            style: context.text.captionMedium.copyWith(
                              color: c.danger,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// "4599999" to "4,599,999".
String _group(String digits) {
  final StringBuffer out = StringBuffer();
  for (int i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) out.write(',');
    out.write(digits[i]);
  }
  return out.toString();
}

class _Caret extends StatefulWidget {
  const _Caret();

  @override
  State<_Caret> createState() => _CaretState();
}

class _CaretState extends State<_Caret> with SingleTickerProviderStateMixin {
  late final AnimationController _blink = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1000),
  )..repeat();

  @override
  void dispose() {
    _blink.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool reduce = MediaQuery.disableAnimationsOf(context);
    final Widget bar = Container(
      width: 2,
      height: 40,
      margin: const EdgeInsets.symmetric(horizontal: 2),
      color: context.colors.brand,
    );
    if (reduce) return bar;
    return AnimatedBuilder(
      animation: _blink,
      child: bar,
      builder: (BuildContext context, Widget? child) =>
          Opacity(opacity: _blink.value < 0.5 ? 1 : 0, child: child),
    );
  }
}
