import 'package:material_ui/material_ui.dart';

import 'package:expense_manager_final/widgets/app_switch.dart';
import 'package:expense_manager_final/utils/app_glyphs.dart';
import 'package:expense_manager_final/themes/app_tokens.dart';
import 'package:expense_manager_final/utils/dates.dart';
import 'package:expense_manager_final/widgets/app_button.dart';
import 'package:expense_manager_final/widgets/app_card.dart';
import 'package:expense_manager_final/widgets/app_sheet.dart';
import 'package:expense_manager_final/widgets/app_text_field.dart';
import 'package:expense_manager_final/widgets/list_row.dart';

/// Daily reminder on/off and time. Calls [onChanged] on Save.
Future<void> showReminderSheet(
  BuildContext context, {
  required bool enabled,
  required int minutes,
  required void Function(bool enabled, int minutes) onChanged,
}) => showAppSheet<void>(
  context,
  builder: (BuildContext context) =>
      _ReminderSheet(enabled: enabled, minutes: minutes, onChanged: onChanged),
);

class _ReminderSheet extends StatefulWidget {
  const _ReminderSheet({
    required this.enabled,
    required this.minutes,
    required this.onChanged,
  });

  final bool enabled;
  final int minutes;
  final void Function(bool enabled, int minutes) onChanged;

  @override
  State<_ReminderSheet> createState() => _ReminderSheetState();
}

class _ReminderSheetState extends State<_ReminderSheet> {
  late bool _on = widget.enabled;
  late int _minutes = widget.minutes;

  Future<void> _pickTime() async {
    final TimeOfDay? t = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: _minutes ~/ 60, minute: _minutes % 60),
    );
    if (t != null) setState(() => _minutes = t.hour * 60 + t.minute);
  }

  @override
  Widget build(BuildContext context) {
    return SheetScaffold(
      title: 'Daily reminder',
      actions: <Widget>[
        AppButton(
          label: 'Cancel',
          variant: AppButtonVariant.tonal,
          onPressed: () => Navigator.of(context).pop(),
        ),
        AppButton(
          label: 'Save',
          onPressed: () {
            widget.onChanged(_on, _minutes);
            Navigator.of(context).pop();
          },
        ),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          AppCard.flush(
            child: ListRow(
              title: 'Remind me every day',
              trailing: AppSwitch(
                label: 'Remind me every day',
                value: _on,
                onChanged: (bool v) => setState(() => _on = v),
              ),
              onTap: () => setState(() => _on = !_on),
            ),
          ),
          const SizedBox(height: AppSpace.s2),
          FieldLabel(
            label: 'Time',
            child: PickerField(
              icon: AppGlyphs.clock,
              label: formatMinutes(_minutes),
              onTap: _on ? _pickTime : null,
              placeholder: !_on,
            ),
          ),
          const SizedBox(height: AppSpace.s2),
          const CardNote(
            'One reminder in the evening to log what you spent. No other '
            'notifications.',
          ),
        ],
      ),
    );
  }
}
