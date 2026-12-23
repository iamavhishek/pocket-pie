import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/blocs/category_list/category_list_bloc.dart';
import 'package:expense_manager_final/blocs/source_list/source_list_bloc.dart';
import 'package:expense_manager_final/widgets/app_button.dart';
import 'package:expense_manager_final/widgets/app_sheet.dart';
import 'package:expense_manager_final/widgets/app_text_field.dart';

/// Asks the user to type ERASE. Returns true when confirmed.
Future<bool> showEraseDialog(BuildContext context) async {
  final int sources = context.read<SourceListBloc>().state.sources.length;
  final CategoryListState cats = context.read<CategoryListBloc>().state;
  final int categories = cats.expense.length + cats.income.length;
  final bool? ok = await showAppDialog<bool>(
    context,
    builder: (BuildContext context) => _EraseDialog(
      message:
          'This deletes every transaction, $sources ${sources == 1 ? 'source' : 'sources'} and '
          "$categories ${categories == 1 ? 'category' : 'categories'} from this "
          "device. It can't be undone. "
          'Saved backup files are kept.',
    ),
  );
  return ok ?? false;
}

class _EraseDialog extends StatefulWidget {
  const _EraseDialog({required this.message});

  final String message;

  @override
  State<_EraseDialog> createState() => _EraseDialogState();
}

class _EraseDialogState extends State<_EraseDialog> {
  final TextEditingController _text = TextEditingController();

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  bool get _valid => _text.text.trim() == 'ERASE';

  @override
  Widget build(BuildContext context) {
    return AppDialog(
      title: 'Erase all data?',
      message: widget.message,
      body: FieldLabel(
        label: 'Type ERASE to confirm',
        child: AppTextField(
          controller: _text,
          hint: 'ERASE',
          onCard: true,
          autofocus: true,
          textCapitalization: TextCapitalization.characters,
          onChanged: (_) => setState(() {}),
        ),
      ),
      actions: <Widget>[
        AppButton(
          label: 'Cancel',
          variant: AppButtonVariant.tonal,
          onPressed: () => Navigator.of(context).pop(false),
        ),
        AppButton(
          label: 'Erase',
          variant: AppButtonVariant.danger,
          onPressed: _valid ? () => Navigator.of(context).pop(true) : null,
        ),
      ],
    );
  }
}
