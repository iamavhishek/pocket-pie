import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/utils/app_glyphs.dart';
import 'package:expense_manager_final/blocs/app_lock/app_lock_bloc.dart';
import 'package:expense_manager_final/themes/app_colors.dart';
import 'package:expense_manager_final/themes/app_theme.dart';
import 'package:expense_manager_final/widgets/app_button.dart';
import 'package:expense_manager_final/widgets/pin_pad.dart';

/// Covers the app until the PIN or biometrics unlock it. Offers the
/// biometric prompt once when it appears.
class LockScreen extends StatefulWidget {
  const LockScreen({super.key});

  @override
  State<LockScreen> createState() => _LockScreenState();
}

class _LockScreenState extends State<LockScreen> {
  @override
  void initState() {
    super.initState();
    final AppLockBloc bloc = context.read<AppLockBloc>();
    if (bloc.state.config?.biometric ?? false) {
      bloc.add(const AppLockEvent.biometricRequested());
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppColors c = context.colors;
    final AppLockBloc bloc = context.read<AppLockBloc>();
    // Above the Navigator (MaterialApp builder): bring our own Material.
    return Material(
      color: c.bgPage,
      child: SafeArea(
        child: BlocBuilder<AppLockBloc, AppLockState>(
          builder: (BuildContext context, AppLockState s) => PinPad(
            title: 'Enter your PIN',
            filled: s.digits.length,
            error: s.wrong,
            message: s.wrong ? 'Wrong PIN. Try again.' : null,
            onDigit: (String d) => bloc.add(AppLockEvent.digitPressed(d)),
            onDelete: () => bloc.add(const AppLockEvent.deletePressed()),
            footer: (s.config?.biometric ?? false)
                ? AppButton(
                    label: 'Use ${s.config!.biometricLabel}',
                    icon: AppGlyphs.user,
                    variant: AppButtonVariant.plain,
                    onPressed: () =>
                        bloc.add(const AppLockEvent.biometricRequested()),
                  )
                : null,
          ),
        ),
      ),
    );
  }
}
