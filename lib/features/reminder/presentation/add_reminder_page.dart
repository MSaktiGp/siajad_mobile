import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:siajad_mobile/core/shared_code.dart';
import 'package:siajad_mobile/core/styles.dart';
import 'package:siajad_mobile/l10n/l10n.dart';
import 'package:siajad_mobile/util/extensions.dart';
import 'package:siajad_mobile/util/validator.dart';
import 'package:siajad_mobile/widgets/custom_button.dart';
import 'package:siajad_mobile/widgets/custom_dropdown_field.dart';
import 'package:siajad_mobile/widgets/custom_step_counter.dart';
import 'package:siajad_mobile/widgets/custom_switch_card.dart';
import 'package:siajad_mobile/widgets/custom_text_field.dart';

@RoutePage()
class AddReminderPage extends StatefulWidget {
  const AddReminderPage({super.key});

  @override
  State<AddReminderPage> createState() => _AddReminderPageState();
}

class _AddReminderPageState extends State<AddReminderPage> {
  final _formKey1 = GlobalKey<FormState>();
  final _formKey2 = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _lecturerController = TextEditingController();
  final TextEditingController _placeController = TextEditingController();
  final TextEditingController _reminderTypeController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _timeController = TextEditingController();
  List<DropdownMenuItem<String>> _dummyOptions = [];
  String? _selectedRepeat;
  DateTime? _dueDate;
  TimeOfDay? _dueTime;
  bool _hasPushNotification = false;
  bool _hasEmailReminder = false;
  bool _hasSoundAlert = false;
  int _completedStep = 0;

  @override
  Widget build(BuildContext context) {
    if (_dummyOptions.isEmpty) {
      _dummyOptions = [
        DropdownMenuItem(
          value: 'Opsi 1',
          child: Text('Opsi 1', style: context.textTheme.bodyLarge,
          ),
        ),
        DropdownMenuItem(
          value: 'Opsi 2',
          child: Text('Opsi 2', style: context.textTheme.bodyLarge,
          ),
        ),
        DropdownMenuItem(
          value: 'Opsi 3',
          child: Text('Opsi 3', style: context.textTheme.bodyLarge,
          ),
        ),
      ];
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.addReminder),
      ),
      body: Column(
        children: [
          CustomStepCounter(stepLength: 2, completedStep: _completedStep),
          Expanded(
            child: Stack(
              children: [
                ListView(
                  padding: const EdgeInsets.all(Styles.xlPadding),
                  children: [
                    if (_completedStep == 0) Form(
                      key: _formKey1,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        spacing: Styles.mdSpacing,
                        children: [
                          CustomTextField(
                            controller: _titleController,
                            label: context.l10n.title,
                            hint: context.l10n.titleHint,
                          ),
                          CustomTextField(
                            controller: _lecturerController,
                            label: context.l10n.lecturer,
                            hint: context.l10n.lecturerHint,
                          ),
                          CustomTextField(
                            controller: _placeController,
                            label: context.l10n.place,
                            hint: context.l10n.placeHint,
                          ),
                          CustomTextField(
                            controller: _reminderTypeController,
                            label: context.l10n.reminderType,
                            hint: context.l10n.reminderTypeHint,
                          ),
                          CustomDropdownField(
                            items: _dummyOptions,
                            value: _selectedRepeat,
                            label: context.l10n.repeat,
                            hint: context.l10n.repeatHint,
                          ),
                          _buildDateField(),
                          _buildTimeField(),
                        ],
                      ),
                    ) else Form(
                      key: _formKey2,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        spacing: Styles.mdSpacing,
                        children: [
                          CustomSwitchCard(
                            label: context.l10n.pushNotification,
                            desc: context.l10n.pushNotificationHint,
                            value: _hasPushNotification,
                            onChanged: (v) {
                              setState(() {
                                _hasPushNotification = v;
                              });
                            },
                          ),
                          CustomSwitchCard(
                            label: context.l10n.emailReminder,
                            desc: context.l10n.emailReminderHint,
                            value: _hasEmailReminder,
                            onChanged: (v) {
                              setState(() {
                                _hasEmailReminder = v;
                              });
                            },
                          ),
                          CustomSwitchCard(
                            label: context.l10n.soundAlert,
                            desc: context.l10n.soundAlertHint,
                            value: _hasSoundAlert,
                            onChanged: (v) {
                              setState(() {
                                _hasSoundAlert = v;
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: Styles.xxxlSpacing),
                  ],
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: Styles.smPadding, horizontal: Styles.xlPadding),
                    child: CustomButton(
                      buttonText: context.l10n.next,
                      minHeight: 48,
                      onPressed: () {
                        if (_completedStep == 0) {
                          setState(() {
                            _completedStep++;
                          });
                        }
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDateField() {
    return GestureDetector(
      onTap: () async {
        _dueDate = await showDatePicker(
          context: context,
          initialDate: DateTime.now(),
          firstDate: DateTime.now(),
          lastDate: DateTime.now().add(const Duration(days: 365)),
        );

        if (_dueDate != null) {
          setState(() {
            _dateController.text = SharedCode.toEEdMMM(_dueDate!);
          });
        }
      },
      child: AbsorbPointer(
        child: CustomTextField(
          controller: _dateController,
          label: context.l10n.date,
          hint: context.l10n.dateHint,
          validator: Validator(context: context).emptyValidator,
          suffixIcon: Icons.calendar_today_outlined,
        ),
      ),
    );
  }

  Widget _buildTimeField() {
    return GestureDetector(
      onTap: () async {
        _dueTime = await showTimePicker(
          context: context,
          initialTime: TimeOfDay.now(),
        );

        if (_dueTime != null) {
          setState(() {
            _timeController.text = _dueTime!.toFormattedString();
          });
        }
      },
      child: AbsorbPointer(
        child: CustomTextField(
          controller: _timeController,
          label: context.l10n.time,
          hint: context.l10n.timeHint,
          validator: Validator(context: context).emptyValidator,
        ),
      ),
    );
  }
}
