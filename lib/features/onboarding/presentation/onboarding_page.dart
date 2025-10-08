import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:siajad_mobile/core/color_values.dart';
import 'package:siajad_mobile/core/styles.dart';
import 'package:siajad_mobile/l10n/l10n.dart';
import 'package:siajad_mobile/routes/router.dart';
import 'package:siajad_mobile/util/extensions.dart';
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
  final TextEditingController _majorDepartmentController = TextEditingController();
  final TextEditingController _targetGpaController = TextEditingController();
  List<DropdownMenuItem<String>> _dummyOptions = [];
  String? _selectedSemester;
  int _completedStep = 0;
  final Map<String, bool> _studySchedule = {
    'Morning': false,
    'Afternoon': false,
    'Evening': false,
    'Midnight': false,
  };
  final Map<String, bool> _studyDuration = {
    '< 1 hour': false,
    '1-2 hours': false,
    '2-4 hours': false,
    '> 4 hours': false,
  };
  final Map<String, bool> _studyStyle = {
    'Studying alone': false,
    'Group study': false,
    'Watching videos / online courses': false,
    'Reading books / notes': false,
  };
  final Map<String, bool> _procrastinateOften = {
    'Yes': false,
    'Sometimes': false,
    'No': false,
  };
  final Map<String, bool> _mainGoal = {
    'Create study schedules': false,
    'Avoid late assignments': false,
    'Focus during study': false,
    'Collaborate with friends': false,
    'Get motivation / reminders': false,
  };
  final Map<String, bool> _desiredAi = {
    'Serious & Professional': false,
    'Relaxed & Friendly': false,
    'Humorous & Entertaining': false,
    ' Motivator / Firm': false,
  };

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

    String heading = '';
    String subtitle = '';
    switch (_completedStep) {
      case 0:
        heading = context.l10n.onBoarding1Heading;
        subtitle = context.l10n.onBoarding1Subtitle;
        break;
      case 1:
        heading = context.l10n.onBoarding2Heading;
        subtitle = context.l10n.onBoarding2Subtitle;
        break;
      case 2:
        heading = context.l10n.onBoarding3Heading;
        subtitle = context.l10n.onBoarding3Subtitle;
        break;
    }

    return Scaffold(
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
                          color: ColorValues.primary70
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
                    if (_completedStep == 0) Form(
                      key: _formKey1,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        spacing: Styles.mdSpacing,
                        children: [
                          CustomTextField(
                            controller: _fullNameController,
                            label: context.l10n.fullName,
                            hint: context.l10n.fullNameHint,
                          ),
                          CustomTextField(
                            controller: _emailController,
                            label: context.l10n.email,
                            hint: context.l10n.emailHint,
                          ),
                          CustomTextField(
                            controller: _universityController,
                            label: context.l10n.university,
                            hint: context.l10n.universityHint,
                          ),
                          CustomTextField(
                            controller: _majorDepartmentController,
                            label: context.l10n.majorDepartment,
                            hint: context.l10n.majorDepartmentHint,
                          ),
                          CustomDropdownField(
                            items: _dummyOptions,
                            value: _selectedSemester,
                            label: context.l10n.currentSemester,
                            hint: context.l10n.currentSemesterHint,
                          ),
                        ],
                      ),
                    ),
                    if (_completedStep == 1) Form(
                      key: _formKey2,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        spacing: Styles.mdSpacing,
                        children: [
                          CustomAttachmentField(
                            label: context.l10n.importClassSchedule,
                            message: context.l10n.importClassScheduleMessage,
                          ),
                          CustomCheckboxList(
                            title: context.l10n.whenDoYouUsuallyStudy,
                            options: _studySchedule,
                          ),
                          CustomCheckboxList(
                            title: context.l10n.howLongDoYouUsuallyStudyInADay,
                            options: _studyDuration,
                          ),
                          CustomCheckboxList(
                            title: context.l10n.youPreferYourStudyStyleToBe,
                            options: _studyStyle,
                          ),
                          CustomCheckboxList(
                            title: context.l10n.doYouOftenProcrastinateOnAssignments,
                            options: _procrastinateOften,
                          ),
                        ],
                      ),
                    ),
                    if (_completedStep == 2) Form(
                      key: _formKey3,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        spacing: Styles.mdSpacing,
                        children: [
                          CustomTextField(
                            controller: _targetGpaController,
                            label: context.l10n.targetGpa,
                            hint: context.l10n.targetGpaHint,
                          ),
                          CustomCheckboxList(
                            title: context.l10n.yourMainGoalForUsingSiajad,
                            options: _mainGoal,
                          ),
                          CustomCheckboxList(
                            title: context.l10n.desiredAiAssistantStyle,
                            options: _desiredAi,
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
                                  style: context.textTheme.titleSmall?.copyWith(
                                    fontSize: 12,
                                  ),
                                ),
                              )
                            ],
                          )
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
                      buttonText: _completedStep == 2 ? context.l10n.continueTxt : context.l10n.continueTxt,
                      minHeight: 48,
                      onPressed: () {
                        if (_completedStep <= 1) {
                          setState(() {
                            _completedStep++;
                          });
                        } else {
                          context.router.replaceAll([const DashboardRoute()]);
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
}
