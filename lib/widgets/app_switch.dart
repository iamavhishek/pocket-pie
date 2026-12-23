import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/themes/app_colors.dart';
import 'package:expense_manager_final/themes/app_theme.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';

/// 48×32 switch with a white 24 thumb; the track is brand when on.
class AppSwitch extends StatelessWidget {
  const AppSwitch({
    super.key,
    required this.value,
    required this.label,
    required this.onChanged,
  });

  final bool value;

  /// Screen reader label.
  final String label;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    final VoidCallback? toggle = onChanged == null
        ? null
        : () => onChanged!(!value);
    return Semantics(
      toggled: value,
      enabled: onChanged != null,
      label: label,
      onTap: toggle,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: toggle,
        child: AnimatedContainer(
          duration: AppDuration.base,
          width: 48,
          height: 32,
          padding: const EdgeInsets.all(AppSpace.half),
          decoration: BoxDecoration(
            color: value ? c.brand : c.borderStrong,
            borderRadius: BorderRadius.circular(AppRadius.full),
          ),
          child: AnimatedAlign(
            duration: AppDuration.base,
            curve: Curves.easeOutCubic,
            alignment: value ? Alignment.centerRight : Alignment.centerLeft,
            child: Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: c.shadowSm,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
