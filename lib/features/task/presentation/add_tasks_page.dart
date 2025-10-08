import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:siajad_mobile/core/shared_code.dart';
import 'package:siajad_mobile/core/styles.dart';
import 'package:siajad_mobile/l10n/l10n.dart';
import 'package:siajad_mobile/util/extensions.dart';
import 'package:siajad_mobile/util/validator.dart';
import 'package:siajad_mobile/widgets/custom_attachment_field.dart';
import 'package:siajad_mobile/widgets/custom_button.dart';
import 'package:siajad_mobile/widgets/custom_dropdown_field.dart';
import 'package:siajad_mobile/widgets/custom_step_counter.dart';
import 'package:siajad_mobile/widgets/custom_switch_card.dart';
import 'package:siajad_mobile/widgets/custom_text_field.dart';

@RoutePage()
class AddTasksPage extends StatefulWidget {
  const AddTasksPage({super.key});

  @override
  State<AddTasksPage> createState() => _AddTasksPageState();
}

class _AddTasksPageState extends State<AddTasksPage> {
  final _formKey1 = GlobalKey<FormState>();
  final _formKey2 = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _subjectController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();
  List<DropdownMenuItem<String>> _dummyOptions = [];
  bool _hasPomodoro = false;
  String? _selectedTaskCategory;
  String? _selectedPriorityLevel;
  String? _selectedPomodoro;
  String? _selectedBreak;
  DateTime? _dueDate;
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
        title: Text(context.l10n.addTasks),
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
                            controller: _descriptionController,
                            label: context.l10n.description,
                            hint: context.l10n.descriptionHint,
                          ),
                          CustomDropdownField(
                            items: _dummyOptions,
                            value: _selectedTaskCategory,
                            label: context.l10n.taskCategory,
                            hint: context.l10n.taskCategoryHint,
                          ),
                          CustomTextField(
                            controller: _subjectController,
                            label: context.l10n.subject,
                            hint: context.l10n.subjectHint,
                          ),
                          CustomDropdownField(
                            items: _dummyOptions,
                            value: _selectedPriorityLevel,
                            label: context.l10n.priorityLevel,
                            hint: context.l10n.priorityLevelHint,
                          ),
                          _buildDateField(),
                          const CustomAttachmentField()
                        ],
                      ),
                    ) else Form(
                        key: _formKey2,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          spacing: Styles.mdSpacing,
                          children: [
                            CustomSwitchCard(
                              label: context.l10n.focusMode,
                              desc: context.l10n.focusModeHint,
                              value: _hasPomodoro,
                              onChanged: (v) {
                                setState(() {
                                  _hasPomodoro = v;
                                });
                              },
                            ),
                            CustomDropdownField(
                              items: _dummyOptions,
                              value: _selectedPomodoro,
                              label: context.l10n.pomodoroSessions,
                              hint: context.l10n.pomodoroSessionsHint,
                            ),
                            CustomDropdownField(
                              items: _dummyOptions,
                              value: _selectedBreak,
                              label: context.l10n.breakTimePreference,
                              hint: context.l10n.breakTimePreferenceHint,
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
          label: context.l10n.dueDate,
          hint: context.l10n.dueDateHint,
          validator: Validator(context: context).emptyValidator,
          suffixIcon: Icons.calendar_today_outlined,
        ),
      ),
    );
  }
}
