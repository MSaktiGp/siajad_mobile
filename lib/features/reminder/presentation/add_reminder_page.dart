import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:siajad_mobile/core/async_value.dart';
import 'package:siajad_mobile/core/db_helper.dart';
import 'package:siajad_mobile/core/shared_code.dart';
import 'package:siajad_mobile/core/styles.dart';
import 'package:siajad_mobile/features/reminder/data/schedule/schedule_model.dart';
import 'package:siajad_mobile/features/reminder/presentation/cubit/reminder_cubit.dart';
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
  final TextEditingController _startDateController = TextEditingController();
  final TextEditingController _endDateController = TextEditingController();
  final TextEditingController _remindDateController = TextEditingController();
  late final List<DropdownMenuItem<String>> _repeatOptions = RepeatTask.values
      .map(
        (e) => DropdownMenuItem(
          value: e.value,
          child: Text(
            e.label,
            style: context.textTheme.bodyLarge,
          ),
        ),
      )
      .toList();
  String? _selectedRepeat;
  DateTime? _startDate;
  DateTime? _endDate;
  DateTime? _remindDate;
  bool _hasPushNotification = false;
  bool _hasEmailReminder = false;
  bool _hasSoundAlert = false;
  int _completedStep = 0;
  late final ReminderCubit _cubit = context.read<ReminderCubit>();

  @override
  Widget build(BuildContext context) {
    return BlocListener<ReminderCubit, ReminderState>(
      bloc: _cubit,
      listenWhen: (prev, curr) => prev.saveStatus != curr.saveStatus,
      listener: (context, state) {
        state.saveStatus.maybeMap(
          orElse: () {},
          loading: (_) {
            context.loaderOverlay.show();
          },
          data: (v) {
            context.loaderOverlay.hide();
            Navigator.pop(context, context.l10n.taskAdded);
          },
          error: (e) {
            context.loaderOverlay.hide();
            context.showSnackBar(
              message: e.message,
              isSuccess: false,
            );
          },
        );
      },
      child: Scaffold(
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
                      if (_completedStep == 0)
                        Form(
                          key: _formKey1,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            spacing: Styles.mdSpacing,
                            children: [
                              CustomTextField(
                                controller: _titleController,
                                label: context.l10n.title,
                                hint: context.l10n.titleHint,
                                validator: Validator(
                                  context: context,
                                ).emptyValidator,
                              ),
                              CustomTextField(
                                controller: _lecturerController,
                                label: context.l10n.lecturer,
                                hint: context.l10n.lecturerHint,
                                validator: Validator(
                                  context: context,
                                ).emptyValidator,
                              ),
                              CustomTextField(
                                controller: _placeController,
                                label: context.l10n.place,
                                hint: context.l10n.placeHint,
                                validator: Validator(
                                  context: context,
                                ).emptyValidator,
                              ),
                              CustomTextField(
                                controller: _reminderTypeController,
                                label: context.l10n.reminderType,
                                hint: context.l10n.reminderTypeHint,
                                validator: Validator(
                                  context: context,
                                ).emptyValidator,
                              ),
                              CustomDropdownField(
                                items: _repeatOptions,
                                value: _selectedRepeat,
                                label: context.l10n.repeat,
                                hint: context.l10n.repeatHint,
                                validator: Validator(
                                  context: context,
                                ).emptyValidator,
                                onChanged: (v) {
                                  setState(() {
                                    _selectedRepeat = v;
                                  });
                                },
                              ),
                              if (_selectedRepeat == RepeatTask.custom.value)
                                _buildRemindDateField(),
                              _buildStartDateField(),
                              _buildEndDateField(),
                            ],
                          ),
                        )
                      else
                        Form(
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
                      padding: const EdgeInsets.symmetric(
                        vertical: Styles.smPadding,
                        horizontal: Styles.xlPadding,
                      ),
                      child: CustomButton(
                        buttonText: _completedStep == 0
                            ? context.l10n.next
                            : context.l10n.save,
                        minHeight: 48,
                        onPressed: () {
                          var isValid = false;
                          if (_completedStep == 0) {
                            isValid = _formKey1.currentState!.validate();
                            if (!isValid) return;
                          } else {
                            isValid = _formKey2.currentState!.validate();
                            if (!isValid) return;

                            // save reminder
                            final title = _titleController.text.trim();
                            final lecturer = _lecturerController.text.trim();
                            final place = _placeController.text.trim();
                            final reminderType = _reminderTypeController.text
                                .trim();
                            final repeat = _selectedRepeat!;
                            final repeatType = RepeatTask.values.firstWhere(
                              (e) => e.value == repeat,
                            );
                            final startAt = _startDate!;
                            final endAt = _endDate!;
                            var remindAt = repeatType.getDate(startAt);

                            if (repeat == RepeatTask.custom.value) {
                              remindAt = _remindDate!;
                            }

                            final reminder = ScheduleModel(
                              title: title,
                              lecturer: lecturer,
                              place: place,
                              reminderType: reminderType,
                              repeat: repeat,
                              startAt: startAt,
                              endAt: endAt,
                              remindAt: remindAt,
                              uid: DbHelper.auth.currentUser!.uid,
                              pushNotification: _hasPushNotification,
                              emailReminder: _hasEmailReminder,
                              soundAlert: _hasSoundAlert,
                            );
                            _cubit.saveReminder(reminder);
                          }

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
      ),
    );
  }

  Widget _buildStartDateField() {
    return GestureDetector(
      onTap: () async {
        var res = await showDatePicker(
          context: context,
          initialDate: DateTime.now(),
          firstDate: DateTime.now(),
          lastDate: DateTime.now().add(const Duration(days: 365)),
        );

        // show time picker if date is selected
        if (res != null) {
          final timeRes = await showTimePicker(
            context: context,
            initialTime: TimeOfDay.now(),
          );
          if (timeRes != null) {
            setState(() {
              res = DateTime(
                res!.year,
                res!.month,
                res!.day,
                timeRes.hour,
                timeRes.minute,
              );
            });
          }
        }

        // check if start date is after end date
        if (_endDate != null && res != null) {
          if (res!.isAfter(_endDate!)) {
            context.showSnackBar(
              message: context.l10n.startDateError,
              isSuccess: false,
            );
            return;
          }
        }

        _startDate = res;

        if (_startDate != null) {
          setState(() {
            _startDateController.text = SharedCode.toEEdMMMHHmm(_startDate!);
          });
        }
      },
      child: AbsorbPointer(
        child: CustomTextField(
          controller: _startDateController,
          label: context.l10n.startDate,
          hint: context.l10n.dateHint,
          validator: Validator(context: context).emptyValidator,
          suffixIcon: Icons.calendar_today_outlined,
        ),
      ),
    );
  }

  Widget _buildEndDateField() {
    return GestureDetector(
      onTap: () async {
        var res = await showDatePicker(
          context: context,
          initialDate: DateTime.now(),
          firstDate: DateTime.now(),
          lastDate: DateTime.now().add(const Duration(days: 365)),
        );

        // show time picker if date is selected
        if (res != null) {
          final timeRes = await showTimePicker(
            context: context,
            initialTime: TimeOfDay.now(),
          );
          if (timeRes != null) {
            setState(() {
              res = DateTime(
                res!.year,
                res!.month,
                res!.day,
                timeRes.hour,
                timeRes.minute,
              );
            });
          }
        }

        // Check if end date is after start date
        if (_startDate != null && res != null) {
          if (res!.isBefore(_startDate!)) {
            context.showSnackBar(
              message: context.l10n.endDateError,
              isSuccess: false,
            );
            return;
          }
        }

        _endDate = res;

        if (_endDate != null) {
          setState(() {
            _endDateController.text = SharedCode.toEEdMMMHHmm(_endDate!);
          });
        }
      },
      child: AbsorbPointer(
        child: CustomTextField(
          controller: _endDateController,
          label: context.l10n.endDate,
          hint: context.l10n.dateHint,
          suffixIcon: Icons.calendar_today_outlined,
          validator: Validator(context: context).emptyValidator,
        ),
      ),
    );
  }

  Widget _buildRemindDateField() {
    return GestureDetector(
      onTap: () async {
        var res = await showDatePicker(
          context: context,
          initialDate: DateTime.now(),
          firstDate: DateTime.now(),
          lastDate: DateTime.now().add(const Duration(days: 365)),
        );

        // show time picker if date is selected
        if (res != null) {
          final timeRes = await showTimePicker(
            context: context,
            initialTime: TimeOfDay.now(),
          );
          if (timeRes != null) {
            setState(() {
              res = DateTime(
                res!.year,
                res!.month,
                res!.day,
                timeRes.hour,
                timeRes.minute,
              );
            });
          }
        }

        _remindDate = res;

        if (_remindDate != null) {
          setState(() {
            _remindDateController.text = SharedCode.toEEdMMMHHmm(_remindDate!);
          });
        }
      },
      child: AbsorbPointer(
        child: CustomTextField(
          controller: _remindDateController,
          label: context.l10n.remindDate,
          hint: context.l10n.dateHint,
          validator: _selectedRepeat == RepeatTask.custom.value
              ? Validator(context: context).emptyValidator
              : null,
          suffixIcon: Icons.calendar_today_outlined,
        ),
      ),
    );
  }
}
