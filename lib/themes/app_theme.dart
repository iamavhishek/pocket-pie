import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/services/db/tables.dart';
import 'package:expense_manager_final/themes/app_colors.dart';
import 'package:expense_manager_final/themes/app_text.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';

/// Light and dark [ThemeData] built from the design tokens.
abstract final class AppTheme {
  static ThemeData get light => _build(AppColors.light, Brightness.light);

  static ThemeData get dark => _build(AppColors.dark, Brightness.dark);

  static ThemeMode modeOf(ThemePreference preference) => switch (preference) {
    ThemePreference.system => ThemeMode.system,
    ThemePreference.light => ThemeMode.light,
    ThemePreference.dark => ThemeMode.dark,
  };

  static ThemeData _build(AppColors c, Brightness brightness) {
    final AppText text = AppText(c.textPrimary);
    final OutlineInputBorder border = OutlineInputBorder(
      // Material adds this to the content padding.
      gapPadding: 0,
      borderRadius: BorderRadius.circular(AppRadius.md),
      // Fields look like cards; only focus and errors draw a line.
      borderSide: BorderSide.none,
    );
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      fontFamily: AppText.family,
      scaffoldBackgroundColor: c.bgPage,
      canvasColor: c.bgPage,
      // Presses tint the whole control evenly; no ripple.
      splashFactory: NoSplash.splashFactory,
      splashColor: Colors.transparent,
      highlightColor: c.pressOn(c.textPrimary),
      hoverColor: c.textPrimary.withValues(alpha: 0.03),
      colorScheme: ColorScheme(
        brightness: brightness,
        primary: c.brand,
        onPrimary: c.onBrand,
        secondary: c.textPrimary,
        onSecondary: c.bgSurface,
        error: c.danger,
        onError: c.bgSurface,
        surface: c.bgSurface,
        onSurface: c.textPrimary,
        onSurfaceVariant: c.textSecondary,
        surfaceContainerHighest: c.bgSubtle,
        outline: c.borderInput,
        outlineVariant: c.border,
        inverseSurface: c.inverse,
        onInverseSurface: c.onInverse,
        inversePrimary: c.brandOnInverse,
      ),
      extensions: <ThemeExtension<Object?>>[c, text],
      textTheme: TextTheme(
        displayLarge: text.display,
        headlineLarge: text.h1,
        headlineMedium: text.h2,
        headlineSmall: text.h2,
        titleLarge: text.h3,
        titleMedium: text.h4,
        titleSmall: text.labelStrong,
        bodyLarge: text.body,
        bodyMedium: text.bodySm,
        bodySmall: text.caption,
        labelLarge: text.label,
        labelMedium: text.label,
        labelSmall: text.caption,
      ),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: c.textPrimary,
        selectionColor: c.brand.withValues(alpha: 0.24),
        selectionHandleColor: c.brand,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: c.bgSurface,
        isDense: true,
        constraints: const BoxConstraints(minHeight: AppSize.control),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpace.s2,
          vertical: AppSpace.inputY,
        ),
        hintStyle: text.bodySm.copyWith(color: c.textSecondary),
        border: border,
        enabledBorder: border,
        disabledBorder: border,
        // Brand, like the caret. An ink ring means "selected" (tiles).
        focusedBorder: border.copyWith(
          borderSide: BorderSide(color: c.brand, width: 1.5),
        ),
        errorBorder: border.copyWith(
          borderSide: BorderSide(color: c.danger, width: 1.5),
        ),
        focusedErrorBorder: border.copyWith(
          borderSide: BorderSide(color: c.danger, width: 1.5),
        ),
        errorStyle: text.caption.copyWith(color: c.danger),
      ),
      dividerTheme: DividerThemeData(color: c.border, thickness: 1, space: 1),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: c.bgPage,
        modalBackgroundColor: c.bgPage,
        showDragHandle: false,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppRadius.sheet),
          ),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: c.bgSurface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: c.inverse,
        contentTextStyle: AppText.style(
          14,
          24,
          FontWeight.w500,
          color: c.onInverse,
        ),
        actionTextColor: c.brandOnInverse,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
      ),
      timePickerTheme: TimePickerThemeData(backgroundColor: c.bgSurface),
      datePickerTheme: DatePickerThemeData(backgroundColor: c.bgSurface),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: c.brand,
        linearTrackColor: c.bgSubtle,
      ),
    );
  }
}

/// Shortcuts: `context.colors`, `context.text`.
extension AppThemeContext on BuildContext {
  AppColors get colors => Theme.of(this).extension<AppColors>()!;
  AppText get text => Theme.of(this).extension<AppText>()!;
}
