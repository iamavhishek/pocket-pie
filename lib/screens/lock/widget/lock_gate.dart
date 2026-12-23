import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/blocs/app_lock/app_lock_bloc.dart';
import 'package:expense_manager_final/screens/lock/lock_screen.dart';
import 'package:expense_manager_final/themes/app_colors.dart';
import 'package:expense_manager_final/themes/app_theme.dart';

/// Wraps the app (MaterialApp `builder`). Shows [LockScreen] over it while
/// locked, and tells AppLockBloc when the app hides and comes back.
class LockGate extends StatefulWidget {
  const LockGate({super.key, required this.child});

  final Widget child;

  @override
  State<LockGate> createState() => _LockGateState();
}

class _LockGateState extends State<LockGate> {
  late final AppLifecycleListener _lifecycle = AppLifecycleListener(
    onHide: () =>
        context.read<AppLockBloc>().add(const AppLockEvent.backgrounded()),
    onShow: () => context.read<AppLockBloc>().add(const AppLockEvent.resumed()),
  );

  @override
  void initState() {
    super.initState();
    _lifecycle; // start listening
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AppLockStatus status = context.select(
      (AppLockBloc b) => b.state.status,
    );
    final bool covered = status != AppLockStatus.open;
    final AppColors c = context.colors;
    return Stack(
      fit: StackFit.expand,
      children: <Widget>[
        ExcludeSemantics(
          excluding: covered,
          child: IgnorePointer(
            ignoring: covered,
            // Keeps the keyboard out of hidden fields while locked.
            child: ExcludeFocus(excluding: covered, child: widget.child),
          ),
        ),
        if (status == AppLockStatus.locked)
          const Positioned.fill(child: LockScreen())
        else if (status == AppLockStatus.checking)
          Positioned.fill(child: ColoredBox(color: c.bgPage)),
      ],
    );
  }
}
