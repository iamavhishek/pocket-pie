import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/blocs/pin_entry/pin_entry_bloc.dart';
import 'package:expense_manager_final/repositories/app_lock/app_lock_repo.dart';
import 'package:expense_manager_final/widgets/pin_pad.dart';
import 'package:expense_manager_final/widgets/screen_header.dart';

/// Pushed from App lock settings. Pops with the PIN when done, or null
/// when the user goes back. [PinEntryMode.create] asks twice;
/// [PinEntryMode.verify] checks the current PIN.
class PinEntryScreen extends StatelessWidget {
  const PinEntryScreen({super.key, required this.mode, this.title});

  final PinEntryMode mode;

  /// App bar title, e.g. "Change PIN".
  final String? title;

  static PinEntryMode modeFrom(String? value) =>
      value == 'verify' ? PinEntryMode.verify : PinEntryMode.create;

  @override
  Widget build(BuildContext context) {
    return BlocProvider<PinEntryBloc>(
      create: (BuildContext context) =>
          PinEntryBloc(repo: context.read<AppLockRepo>(), mode: mode),
      child: _PinEntryView(title: title ?? 'App lock'),
    );
  }
}

class _PinEntryView extends StatelessWidget {
  const _PinEntryView({required this.title});

  final String title;

  static String _heading(PinEntryState s) => switch (s.step) {
    PinEntryStep.current => 'Enter your current PIN',
    PinEntryStep.enter => 'Choose a 4-digit PIN',
    PinEntryStep.confirm => 'Enter it again',
  };

  static String? _message(PinEntryState s) => switch (s.error) {
    PinEntryError.wrong => 'Wrong PIN. Try again.',
    PinEntryError.mismatch => "The PINs didn't match. Start again.",
    null =>
      s.step == PinEntryStep.enter ? "You'll use it to open the app." : null,
  };

  @override
  Widget build(BuildContext context) {
    final PinEntryBloc bloc = context.read<PinEntryBloc>();
    return BlocListener<PinEntryBloc, PinEntryState>(
      listenWhen: (PinEntryState a, PinEntryState b) =>
          a.result == null && b.result != null,
      listener: (BuildContext context, PinEntryState s) =>
          context.pop<String>(s.result),
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: <Widget>[
              PushHeader(title: title),
              Expanded(
                child: BlocBuilder<PinEntryBloc, PinEntryState>(
                  builder: (BuildContext context, PinEntryState s) => PinPad(
                    title: _heading(s),
                    filled: s.digits.length,
                    message: _message(s),
                    error: s.error != null,
                    onDigit: (String d) =>
                        bloc.add(PinEntryEvent.digitPressed(d)),
                    onDelete: () =>
                        bloc.add(const PinEntryEvent.deletePressed()),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
