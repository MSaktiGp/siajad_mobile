import 'package:auto_route/annotations.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:siajad_mobile/core/async_value.dart';
import 'package:siajad_mobile/core/db_helper.dart';
import 'package:siajad_mobile/core/shared_code.dart';
import 'package:siajad_mobile/core/styles.dart';
import 'package:siajad_mobile/features/task/data/task/task_model.dart';
import 'package:siajad_mobile/features/task/presentation/cubit/task_cubit.dart';
import 'package:siajad_mobile/l10n/l10n.dart';
import 'package:siajad_mobile/util/extensions.dart';
import 'package:siajad_mobile/util/logger.dart';
import 'package:siajad_mobile/util/validator.dart';
import 'package:siajad_mobile/widgets/custom_attachment_field.dart';
import 'package:siajad_mobile/widgets/custom_button.dart';
import 'package:siajad_mobile/widgets/custom_dropdown_field.dart';
import 'package:siajad_mobile/widgets/custom_slider_field.dart';
import 'package:siajad_mobile/widgets/custom_step_counter.dart';
import 'package:siajad_mobile/widgets/custom_switch_card.dart';
import 'package:siajad_mobile/widgets/custom_text_field.dart';

@RoutePage()
class AddTasksPage extends StatefulWidget {
  const AddTasksPage({super.key, this.task});

  final TaskModel? task;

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
  int _progress = 0;
  XFile? _attachment;
  late final TaskCubit _cubit = context.read<TaskCubit>();

  late final List<DropdownMenuItem<String>> _taskCategoryOptions =
      DbHelper.generateTaskCategories()
          .map(
            (e) => DropdownMenuItem(
              value: e,
              child: Text(
                e,
                style: context.textTheme.bodyLarge,
              ),
            ),
          )
          .toList();

  late final List<DropdownMenuItem<String>> _priorityLevelOptions =
      DbHelper.generateTaskPriorities()
          .map(
            (e) => DropdownMenuItem(
              value: e,
              child: Text(
                e,
                style: context.textTheme.bodyLarge,
              ),
            ),
          )
          .toList();

  late final List<DropdownMenuItem<String>> _pomodoroOptions = PomodoroSession
      .values
      .map(
        (e) => DropdownMenuItem(
          value: e.sessionCount.toString(),
          child: Text(
            e.label,
            style: context.textTheme.bodyLarge,
          ),
        ),
      )
      .toList();

  late final List<DropdownMenuItem<String>> _breakOptions = BreakTime.values
      .map(
        (e) => DropdownMenuItem(
          value: e.minutes.toString(),
          child: Text(
            e.label,
            style: context.textTheme.bodyLarge,
          ),
        ),
      )
      .toList();

  bool _hasPomodoro = false;
  String? _selectedTaskCategory;
  String? _selectedPriorityLevel;
  String? _selectedPomodoro;
  String? _selectedBreak;
  DateTime? _dueDate;
  int _completedStep = 0;

  @override
  void initState() {
    if (widget.task != null) {
      _titleController.text = widget.task!.title;
      _descriptionController.text = widget.task!.desc;
      _subjectController.text = widget.task!.subject;
      _selectedTaskCategory = widget.task!.category;
      _selectedPriorityLevel = widget.task!.priority;
      _dueDate = widget.task!.dueDate;
      _dateController.text = SharedCode.toEEdMMM(_dueDate!);
      _hasPomodoro = widget.task!.enablePomodoro;
      if (_hasPomodoro) {
        _selectedPomodoro = widget.task!.pomodoroSessions.toString();
        _selectedBreak = widget.task!.breakTimePreference.toString();
      }
      _progress = widget.task!.progress;
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<TaskCubit, TaskState>(
      bloc: _cubit,
      listenWhen: (prev, curr) => prev.saveTaskStatus != curr.saveTaskStatus,
      listener: (context, state) {
        state.saveTaskStatus.maybeMap(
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
          title: Text(widget.task != null ? context.l10n.editTask : context.l10n.addTasks),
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
                                controller: _descriptionController,
                                label: context.l10n.description,
                                hint: context.l10n.descriptionHint,
                                validator: Validator(
                                  context: context,
                                ).emptyValidator,
                              ),
                              CustomDropdownField(
                                items: _taskCategoryOptions,
                                value: _selectedTaskCategory,
                                label: context.l10n.taskCategory,
                                hint: context.l10n.taskCategoryHint,
                                validator: Validator(
                                  context: context,
                                ).emptyValidator,
                                onChanged: (v) {
                                  setState(() {
                                    _selectedTaskCategory = v;
                                  });
                                },
                              ),
                              CustomTextField(
                                controller: _subjectController,
                                label: context.l10n.subject,
                                hint: context.l10n.subjectHint,
                                validator: Validator(
                                  context: context,
                                ).emptyValidator,
                              ),
                              CustomDropdownField(
                                items: _priorityLevelOptions,
                                value: _selectedPriorityLevel,
                                label: context.l10n.priorityLevel,
                                hint: context.l10n.priorityLevelHint,
                                validator: Validator(
                                  context: context,
                                ).emptyValidator,
                                onChanged: (v) {
                                  setState(() {
                                    _selectedPriorityLevel = v;
                                  });
                                },
                              ),
                              _buildDateField(),
                              CustomAttachmentField(
                                url: widget.task?.taskUrl,
                                onFilePicked: (result) {
                                  _attachment = result;
                                  logger.d('Attachment: $_attachment');
                                },
                              ),
                              _buildProgressField(),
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
                                items: _pomodoroOptions,
                                readOnly: !_hasPomodoro,
                                value: _selectedPomodoro,
                                label: context.l10n.pomodoroSessions,
                                hint: context.l10n.pomodoroSessionsHint,
                                validator: _hasPomodoro
                                    ? Validator(
                                        context: context,
                                      ).emptyValidator
                                    : null,
                                onChanged: (v) {
                                  setState(() {
                                    _selectedPomodoro = v;
                                  });
                                },
                              ),
                              CustomDropdownField(
                                items: _breakOptions,
                                readOnly: !_hasPomodoro,
                                value: _selectedBreak,
                                label: context.l10n.breakTimePreference,
                                hint: context.l10n.breakTimePreferenceHint,
                                validator: _hasPomodoro
                                    ? Validator(
                                        context: context,
                                      ).emptyValidator
                                    : null,
                                onChanged: (v) {
                                  setState(() {
                                    _selectedBreak = v;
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
                        buttonText: _completedStep != 0
                            ? context.l10n.save
                            : context.l10n.next,
                        minHeight: 48,
                        onPressed: () {
                          var isValid = false;

                          if (_completedStep == 0) {
                            isValid =
                                _formKey1.currentState?.validate() ?? true;
                            if (!isValid) return;
                          } else {
                            isValid =
                                _formKey2.currentState?.validate() ?? true;
                            if (!isValid) return;

                            final title = _titleController.text.trim();
                            final desc = _descriptionController.text.trim();
                            final subject = _subjectController.text.trim();
                            final category = _selectedTaskCategory!;
                            final priority = _selectedPriorityLevel!;
                            final dueDate = _dueDate!;
                            final task = TaskModel(
                              id: widget.task?.id,
                              uid: DbHelper.auth.currentUser!.uid,
                              subject: subject,
                              title: title,
                              desc: desc,
                              taskUrl: widget.task?.taskUrl,
                              progress: _progress,
                              category: category,
                              priority: priority,
                              dueDate: dueDate,
                              enablePomodoro: _hasPomodoro,
                              pomodoroSessions: _hasPomodoro
                                  ? int.parse(_selectedPomodoro!)
                                  : null,
                              breakTimePreference: _hasPomodoro
                                  ? int.parse(_selectedBreak!)
                                  : null,
                            );
                            _cubit.saveTask(task, file: _attachment);
                          }

                          setState(() {
                            _completedStep++;
                          });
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

  Widget _buildProgressField() {
    return CustomSliderField(
      min: 0,
      max: 100,
      value: _progress.toDouble(),
      divisions: 10,
      label: context.l10n.progress,
      onChanged: (v) {
        setState(() {
          _progress = v.toInt();
        });
      },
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
