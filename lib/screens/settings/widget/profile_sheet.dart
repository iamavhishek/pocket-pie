import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/blocs/settings_mutation/settings_mutation_bloc.dart';
import 'package:expense_manager_final/repositories/settings/settings_repo.dart';
import 'package:expense_manager_final/services/db/settings_dao.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/utils/error_messages.dart';
import 'package:expense_manager_final/widgets/app_button.dart';
import 'package:expense_manager_final/widgets/app_sheet.dart';
import 'package:expense_manager_final/widgets/app_text_field.dart';

/// Edits the name and email on the profile card. True when saved.
Future<bool> showProfileSheet(
  BuildContext context, {
  required String name,
  required String email,
}) async {
  final bool? saved = await showAppSheet<bool>(
    context,
    builder: (BuildContext context) => BlocProvider<SettingsMutationBloc>(
      create: (BuildContext context) =>
          SettingsMutationBloc(repo: context.read<SettingsRepo>()),
      child: _ProfileSheet(name: name, email: email),
    ),
  );
  return saved ?? false;
}

class _ProfileSheet extends StatefulWidget {
  const _ProfileSheet({required this.name, required this.email});

  final String name;
  final String email;

  @override
  State<_ProfileSheet> createState() => _ProfileSheetState();
}

class _ProfileSheetState extends State<_ProfileSheet> {
  late final TextEditingController _name = TextEditingController(
    text: widget.name,
  );
  late final TextEditingController _email = TextEditingController(
    text: widget.email,
  );

  bool _emailInvalid = false;

  /// Something, an @, and a domain with a dot.
  static final RegExp _emailShape = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    super.dispose();
  }

  void _save() {
    final String email = _email.text.trim();
    if (email.isNotEmpty && !_emailShape.hasMatch(email)) {
      setState(() => _emailInvalid = true);
      return;
    }
    context.read<SettingsMutationBloc>().add(
      SettingsMutationEvent.profileChanged(name: _name.text, email: email),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SettingsMutationBloc, SettingsMutationState>(
      listener: (BuildContext context, SettingsMutationState s) {
        if (s.status == SettingsMutationStatus.success) {
          Navigator.of(context).pop(true);
        }
      },
      builder: (BuildContext context, SettingsMutationState s) {
        final String? emailError = _emailInvalid
            ? 'Enter a valid email, like name@example.com.'
            : (s.status == SettingsMutationStatus.failure
                  ? errorMessage(s.error)
                  : null);
        return SheetScaffold(
          title: 'Edit profile',
          actions: <Widget>[
            AppButton(
              label: 'Cancel',
              variant: AppButtonVariant.tonal,
              onPressed: () => Navigator.of(context).pop(),
            ),
            AppButton(
              label: 'Save',
              loading: s.status == SettingsMutationStatus.saving,
              onPressed: _save,
            ),
          ],
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              FieldLabel(
                label: 'Name',
                child: AppTextField(
                  controller: _name,
                  hint: 'Your name',
                  autofocus: true,
                  maxLength: SettingsDao.maxProfileNameLength,
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.next,
                ),
              ),
              const SizedBox(height: AppSpace.s2),
              FieldLabel(
                label: 'Email',
                error: emailError,
                child: AppTextField(
                  controller: _email,
                  hint: 'name@example.com',
                  hasError: emailError != null,
                  keyboardType: TextInputType.emailAddress,
                  maxLength: SettingsDao.maxProfileEmailLength,
                  onChanged: (_) {
                    if (_emailInvalid) setState(() => _emailInvalid = false);
                  },
                  onSubmitted: (_) => _save(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
