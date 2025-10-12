import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:siajad_mobile/core/async_value.dart';
import 'package:siajad_mobile/core/color_values.dart';
import 'package:siajad_mobile/core/db_helper.dart';
import 'package:siajad_mobile/core/styles.dart';
import 'package:siajad_mobile/features/authentication/data/user/user_model.dart';
import 'package:siajad_mobile/features/authentication/presentation/cubit/auth_cubit.dart';
import 'package:siajad_mobile/l10n/l10n.dart';
import 'package:siajad_mobile/routes/router.dart';
import 'package:siajad_mobile/util/extensions.dart';
import 'package:siajad_mobile/util/validator.dart';
import 'package:siajad_mobile/widgets/custom_attachment_field.dart';
import 'package:siajad_mobile/widgets/custom_button.dart';
import 'package:siajad_mobile/widgets/custom_checkbox_list.dart';
import 'package:siajad_mobile/widgets/custom_dropdown_field.dart';
import 'package:siajad_mobile/widgets/custom_text_field.dart';
import 'package:siajad_mobile/widgets/custom_titled_step_counter.dart';

@RoutePage()
class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final _formKey1 = GlobalKey<FormState>();
  final _formKey2 = GlobalKey<FormState>();
  final _formKey3 = GlobalKey<FormState>();
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _universityController = TextEditingController();
  final TextEditingController _majorDepartmentController =
      TextEditingController();
  final TextEditingController _targetGpaController = TextEditingController();
  String? _selectedSemester;
  int _completedStep = 0;
  Map<String, bool> _studySchedule = DbHelper.generateStudySessions()
      .map((e) => e)
      .fold<Map<String, bool>>(
        {},
        (previousValue, element) {
          previousValue[element] = false;
          return previousValue;
        },
      );
  Map<String, bool> _studyDuration = DbHelper.generateStudyTimes()
      .map((e) => e)
      .fold<Map<String, bool>>(
        {},
        (previousValue, element) {
          previousValue[element] = false;
          return previousValue;
        },
      );
  Map<String, bool> _studyStyle = DbHelper.generateStudyStyles()
      .map((e) => e)
      .fold<Map<String, bool>>(
        {},
        (previousValue, element) {
          previousValue[element] = false;
          return previousValue;
        },
      );
  Map<String, bool> _procrastinateOften = {
    OftenProcrastinate.yes.label: false,
    OftenProcrastinate.sometimes.label: false,
    OftenProcrastinate.no.label: false,
  };
  Map<String, bool> _mainGoal = DbHelper.generateMainGoals()
      .map((e) => e)
      .fold<Map<String, bool>>(
        {},
        (previousValue, element) {
          previousValue[element] = false;
          return previousValue;
        },
      );
  Map<String, bool> _desiredAi = DbHelper.generateAIStyles()
      .map((e) => e)
      .fold<Map<String, bool>>(
        {},
        (previousValue, element) {
          previousValue[element] = false;
          return previousValue;
        },
      );

  late final List<DropdownMenuItem<String>> _semesterOptions =
      DbHelper.generateSemesters()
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
  late final AuthCubit _cubit = context.read<AuthCubit>();

  @override
  void initState() {
    _emailController.text = DbHelper.auth.currentUser?.email ?? '';
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    String heading = '';
    String subtitle = '';
    switch (_completedStep) {
      case 0:
        heading = context.l10n.onBoarding1Heading;
        subtitle = context.l10n.onBoarding1Subtitle;
      case 1:
        heading = context.l10n.onBoarding2Heading;
        subtitle = context.l10n.onBoarding2Subtitle;
      case 2:
        heading = context.l10n.onBoarding3Heading;
        subtitle = context.l10n.onBoarding3Subtitle;
    }

    return BlocListener<AuthCubit, AuthState>(
      bloc: _cubit,
      listenWhen: (prev, curr) => prev.user != curr.user,
      listener: (context, state) {
        state.user.maybeMap(
          orElse: () {},
          loading: (_) {
            context.loaderOverlay.show();
          },
          error: (e) {
            context.loaderOverlay.hide();
            context.showSnackBar(message: e.message, isSuccess: false);
          },
          data: (s) {
            context.loaderOverlay.hide();
            AutoRouter.of(context).replace(const DashboardRoute());
          }
        );
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(context.l10n.onBoarding),
        ),
        body: Column(
          children: [
            Expanded(
              child: Stack(
                children: [
                  ListView(
                    padding: const EdgeInsets.all(Styles.xlPadding),
                    children: [
                      CustomTitledStepCounter(
                        steps: [
                          StepItem(title: context.l10n.onBoarding1),
                          StepItem(title: context.l10n.onBoarding2),
                          StepItem(title: context.l10n.onBoarding3),
                        ],
                        completedStep: _completedStep,
                      ),
                      const SizedBox(height: Styles.lgSpacing),
                      Text(
                        heading,
                        style: context.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                          fontSize: 18,
                          color: ColorValues.primary70,
                        ),
                      ),
                      const SizedBox(height: Styles.xsSpacing),
                      Text(
                        subtitle,
                        style: context.textTheme.labelLarge?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: Styles.lgSpacing),
                      if (_completedStep == 0)
                        Form(
                          key: _formKey1,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            spacing: Styles.mdSpacing,
                            children: [
                              CustomTextField(
                                controller: _fullNameController,
                                label: context.l10n.fullName,
                                hint: context.l10n.fullNameHint,
                                validator: Validator(
                                  context: context,
                                ).emptyValidator,
                              ),
                              CustomTextField(
                                controller: _emailController,
                                label: context.l10n.email,
                                hint: context.l10n.emailHint,
                                readOnly: true,
                                validator: Validator(
                                  context: context,
                                ).emailValidator,
                              ),
                              CustomTextField(
                                controller: _universityController,
                                label: context.l10n.university,
                                hint: context.l10n.universityHint,
                                validator: Validator(
                                  context: context,
                                ).emptyValidator,
                              ),
                              CustomTextField(
                                controller: _majorDepartmentController,
                                label: context.l10n.majorDepartment,
                                hint: context.l10n.majorDepartmentHint,
                                validator: Validator(
                                  context: context,
                                ).emptyValidator,
                              ),
                              CustomDropdownField(
                                items: _semesterOptions,
                                value: _selectedSemester,
                                label: context.l10n.currentSemester,
                                hint: context.l10n.currentSemesterHint,
                                onChanged: (value) {
                                  _selectedSemester = value;
                                },
                                validator: Validator(
                                  context: context,
                                ).emptyValidator,
                              ),
                            ],
                          ),
                        ),
                      if (_completedStep == 1)
                        Form(
                          key: _formKey2,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            spacing: Styles.mdSpacing,
                            children: [
                              CustomAttachmentField(
                                label: context.l10n.importClassSchedule,
                                message:
                                    context.l10n.importClassScheduleMessage,
                              ),
                              CustomCheckboxList(
                                title: context.l10n.whenDoYouUsuallyStudy,
                                options: _studySchedule,
                                onChanged: (options) {
                                  setState(() {
                                    _studySchedule = options;
                                  });
                                },
                              ),
                              CustomCheckboxList(
                                title:
                                    context.l10n.howLongDoYouUsuallyStudyInADay,
                                options: _studyDuration,
                                onChanged: (options) {
                                  setState(() {
                                    _studyDuration = options;
                                  });
                                },
                              ),
                              CustomCheckboxList(
                                title: context.l10n.youPreferYourStudyStyleToBe,
                                options: _studyStyle,
                                onChanged: (options) {
                                  setState(() {
                                    _studyStyle = options;
                                  });
                                },
                              ),
                              CustomCheckboxList(
                                title: context
                                    .l10n
                                    .doYouOftenProcrastinateOnAssignments,
                                options: _procrastinateOften,
                                onChanged: (options) {
                                  setState(() {
                                    _procrastinateOften = options;
                                  });
                                },
                              ),
                            ],
                          ),
                        ),
                      if (_completedStep == 2)
                        Form(
                          key: _formKey3,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            spacing: Styles.mdSpacing,
                            children: [
                              CustomTextField(
                                controller: _targetGpaController,
                                label: context.l10n.targetGpa,
                                hint: context.l10n.targetGpaHint,
                                textInputType:
                                    const TextInputType.numberWithOptions(
                                      decimal: true,
                                    ),
                                validator: Validator(
                                  context: context,
                                ).emptyValidator,
                              ),
                              CustomCheckboxList(
                                title: context.l10n.yourMainGoalForUsingSiajad,
                                options: _mainGoal,
                                onChanged: (options) {
                                  setState(() {
                                    _mainGoal = options;
                                  });
                                },
                              ),
                              CustomCheckboxList(
                                title: context.l10n.desiredAiAssistantStyle,
                                options: _desiredAi,
                                onChanged: (options) {
                                  setState(() {
                                    _desiredAi = options;
                                  });
                                },
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                spacing: Styles.smSpacing,
                                children: [
                                  const Icon(
                                    Icons.info_outline,
                                    color: ColorValues.primary50,
                                    size: Styles.mdIcon,
                                  ),
                                  Expanded(
                                    child: Text(
                                      context.l10n.onBoardingTnC,
                                      style: context.textTheme.titleSmall
                                          ?.copyWith(
                                            fontSize: 12,
                                          ),
                                    ),
                                  ),
                                ],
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
                        buttonText: context.l10n.continueTxt,
                        minHeight: 48,
                        onPressed: () {
                          // Validate current form
                          var isValid = false;
                          debugPrint('Completed Step: $_completedStep');
                          if (_completedStep == 0) {
                            isValid =
                                _formKey1.currentState?.validate() ?? true;
                          } else if (_completedStep == 1) {
                            isValid =
                                _formKey2.currentState?.validate() ?? true;
                          } else if (_completedStep == 2) {
                            isValid =
                                _formKey3.currentState?.validate() ?? true;
                          }

                          if (!isValid) return;

                          if (_completedStep == 1) {
                            // validate studySessions, studyDuration, studyStyle, procrastinateOften
                            if (!_studySchedule.containsValue(true) ||
                                !_studyDuration.containsValue(true) ||
                                !_studyStyle.containsValue(true) ||
                                !_procrastinateOften.containsValue(true)) {
                              context.showSnackBar(
                                message: context.l10n.fillAllRequiredFields,
                                isSuccess: false,
                              );
                              return;
                            }
                          } else if (_completedStep == 2) {
                            // validate mainGoal, desiredAi
                            if (!_mainGoal.containsValue(true) ||
                                !_desiredAi.containsValue(true)) {
                              context.showSnackBar(
                                message: context.l10n.fillAllRequiredFields,
                                isSuccess: false,
                              );
                              return;
                            }
                            final university = _universityController.text
                                .trim();
                            final major = _majorDepartmentController.text
                                .trim();
                            final semester = _selectedSemester ?? '';
                            // for maps, get keys where value is true
                            final usualStudySession = _studySchedule.entries
                                .where((entry) => entry.value)
                                .map((entry) => entry.key)
                                .toList();
                            final usualStudyTime = _studyDuration.entries
                                .where((entry) => entry.value)
                                .map((entry) => entry.key)
                                .toList();
                            final preferredStudyStyles = _studyStyle.entries
                                .where((entry) => entry.value)
                                .map((entry) => entry.key)
                                .toList();
                            final oftenProcrastinate = _procrastinateOften
                                .entries
                                .where((entry) => entry.value)
                                .map((entry) => entry.key)
                                .toList();
                            final targetGPA =
                                num.tryParse(
                                  _targetGpaController.text.trim(),
                                ) ??
                                0;
                            final mainGoals = _mainGoal.entries
                                .where((entry) => entry.value)
                                .map((entry) => entry.key)
                                .toList();
                            final desiredAIStyles = _desiredAi.entries
                                .where((entry) => entry.value)
                                .map((entry) => entry.key)
                                .toList();
                            final fullName = _fullNameController.text.trim();

                            final detail = DetailModel(
                              university: university,
                              major: major,
                              semester: semester,
                              usualStudySession: usualStudySession,
                              usualStudyTime: usualStudyTime,
                              preferredStudyStyles: preferredStudyStyles,
                              oftenProcrastinate: oftenProcrastinate,
                              targetGPA: targetGPA,
                              mainGoals: mainGoals,
                              desiredAIStyles: desiredAIStyles,
                              fullName: fullName,
                            );
                            _cubit.updateUserDetail(detail);
                          }

                          if (_completedStep <= 1 && _completedStep != 2) {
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
}
