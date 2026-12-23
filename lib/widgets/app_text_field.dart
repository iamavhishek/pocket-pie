import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/utils/app_glyphs.dart';
import 'package:expense_manager_final/widgets/app_icon.dart';
import 'package:expense_manager_final/themes/app_colors.dart';
import 'package:expense_manager_final/themes/app_theme.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';

/// Label (inset 8) above a 48-high field, with helper or error text below.
class FieldLabel extends StatelessWidget {
  const FieldLabel({
    super.key,
    required this.label,
    required this.child,
    this.helper,
    this.error,
    this.optional = false,
  });

  final String label;
  final Widget child;
  final String? helper;

  /// Shown in red with an alert icon; replaces [helper].
  final String? error;

  /// Adds a muted "(optional)" to the label.
  final bool optional;

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpace.s1),
          child: Text.rich(
            TextSpan(
              text: label,
              children: <InlineSpan>[
                if (optional)
                  TextSpan(
                    text: ' (optional)',
                    style: context.text.captionMedium.copyWith(
                      color: c.textSecondary,
                    ),
                  ),
              ],
            ),
            style: context.text.label,
          ),
        ),
        const SizedBox(height: AppSpace.s1),
        child,
        if (error != null) ...<Widget>[
          const SizedBox(height: AppSpace.s1),
          FieldMessage(error!, error: true),
        ] else if (helper != null) ...<Widget>[
          const SizedBox(height: AppSpace.s1),
          FieldMessage(helper!),
        ],
      ],
    );
  }
}

/// Caption under a field, inset 8. Errors are red with an alert icon.
class FieldMessage extends StatelessWidget {
  const FieldMessage(this.text, {super.key, this.error = false, this.icon});

  final String text;
  final bool error;
  final AppGlyph? icon;

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    final Color color = error ? c.danger : c.textSecondary;
    final AppGlyph? glyph = error ? AppGlyphs.alert : icon;
    return Semantics(
      liveRegion: error,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpace.s1),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            if (glyph != null) ...<Widget>[
              AppIcon(glyph, size: 16, color: color),
              const SizedBox(width: AppSpace.s1),
            ],
            Expanded(
              child: Text(
                text,
                style:
                    (error ? context.text.captionMedium : context.text.caption)
                        .copyWith(color: color),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Look shared by fields and pickers: surface color and 16 radius, no border
/// or shadow. A red outline marks an error.
class FieldSurface extends StatelessWidget {
  const FieldSurface({super.key, required this.child, this.hasError = false});

  final Widget child;
  final bool hasError;

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    final BorderRadius radius = BorderRadius.circular(AppRadius.md);
    return Material(
      color: c.bgSurface,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: hasError
            ? BorderSide(color: c.danger, width: 1.5)
            : BorderSide.none,
      ),
      clipBehavior: Clip.antiAlias,
      child: child,
    );
  }
}

/// The app's one text field: a [TextFormField], 48 high, filled, without a
/// border or shadow. Use it for every visible text input.
class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    this.controller,
    this.hint,
    this.prefix,
    this.prefixIcon,
    this.suffix,
    this.hasError = false,
    this.keyboardType,
    this.inputFormatters,
    this.onChanged,
    this.onSubmitted,
    this.autofocus = false,
    this.textInputAction,
    this.textCapitalization = TextCapitalization.none,
    this.maxLength,
    this.lines = 1,
    this.onCard = false,
  });

  final TextEditingController? controller;
  final String? hint;

  /// Text before the value, e.g. the currency symbol.
  final String? prefix;
  final AppGlyph? prefixIcon;
  final Widget? suffix;
  final bool hasError;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final bool autofocus;
  final TextInputAction? textInputAction;
  final TextCapitalization textCapitalization;
  final int? maxLength;

  /// Visible lines. Above 1, Enter starts a new line and longer text
  /// scrolls inside the field.
  final int lines;

  /// Gray fill, for a field on a white surface (dialog).
  final bool onCard;

  /// 16 on both sides; the input decorator adds 4 after the prefix.
  static const EdgeInsets _prefixPadding = EdgeInsets.only(
    left: AppSpace.s2,
    right: AppSpace.s2 - AppSpace.half,
  );

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    final InputDecorationThemeData t = Theme.of(context).inputDecorationTheme;
    // Full field height, so the icon can sit on the first line.
    final double height =
        MediaQuery.textScalerOf(context).scale(20) * lines +
        AppSpace.inputY * 2;
    return TextFormField(
      minLines: lines,
      maxLines: lines,
      controller: controller,
      autofocus: autofocus,
      keyboardType: keyboardType,
      inputFormatters: <TextInputFormatter>[
        ...?inputFormatters,
        if (maxLength != null) LengthLimitingTextInputFormatter(maxLength),
      ],
      textInputAction: textInputAction,
      textCapitalization: textCapitalization,
      onChanged: onChanged,
      onFieldSubmitted: onSubmitted,
      style: context.text.bodySm,
      decoration: InputDecoration(
        hintText: hint,
        fillColor: onCard ? c.bgSubtle : null,
        // Prefix text stays visible even when the field is empty.
        prefixIcon: prefix != null
            ? Padding(
                padding: _prefixPadding,
                child: Center(
                  widthFactor: 1,
                  child: Text(
                    prefix!,
                    style: context.text.bodySm.copyWith(color: c.textSecondary),
                  ),
                ),
              )
            : (prefixIcon == null
                  ? null
                  : Padding(
                      padding: _prefixPadding,
                      child: lines == 1
                          ? AppIcon(prefixIcon!, color: c.textSecondary)
                          : SizedBox(
                              height: height,
                              child: Align(
                                alignment: Alignment.topCenter,
                                widthFactor: 1,
                                child: Padding(
                                  padding: const EdgeInsets.only(
                                    top: AppSpace.tight,
                                  ),
                                  child: AppIcon(
                                    prefixIcon!,
                                    color: c.textSecondary,
                                  ),
                                ),
                              ),
                            ),
                    )),
        prefixIconConstraints: const BoxConstraints(minHeight: AppSize.control),
        suffixIcon: suffix,
        enabledBorder: hasError ? t.errorBorder : null,
        focusedBorder: hasError ? t.focusedErrorBorder : null,
      ),
    );
  }
}

/// Field-styled button that opens a picker (month, source, date).
class PickerField extends StatelessWidget {
  const PickerField({
    super.key,
    required this.label,
    required this.onTap,
    this.icon,
    this.prefix,
    this.hasError = false,
    this.placeholder = false,
    this.chevron = true,
  });

  final String label;
  final VoidCallback? onTap;
  final AppGlyph? icon;

  /// Muted caption before the value ("From").
  final String? prefix;
  final bool hasError;

  /// Draws [label] in the secondary color ("Choose a source").
  final bool placeholder;

  final bool chevron;

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    return Semantics(
      button: true,
      child: FieldSurface(
        hasError: hasError,
        child: InkWell(
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: AppSize.control),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpace.s2),
              child: Row(
                spacing: AppSpace.s2,
                children: <Widget>[
                  if (icon != null) AppIcon(icon!, color: c.textSecondary),
                  if (prefix != null)
                    Text(
                      prefix!,
                      style: context.text.caption.copyWith(
                        color: c.textSecondary,
                      ),
                    ),
                  Expanded(
                    child: Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.text.bodySm.copyWith(
                        color: placeholder ? c.textSecondary : c.textPrimary,
                      ),
                    ),
                  ),
                  if (chevron)
                    AppIcon(AppGlyphs.chevronDown, color: c.textSecondary),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
