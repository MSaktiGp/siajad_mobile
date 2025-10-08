import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:siajad_mobile/core/color_values.dart';
import 'package:siajad_mobile/core/styles.dart';
import 'package:siajad_mobile/l10n/l10n.dart';
import 'package:siajad_mobile/util/extensions.dart';
import 'package:siajad_mobile/widgets/custom_attachment_field.dart';
import 'package:siajad_mobile/widgets/custom_button.dart';
import 'package:siajad_mobile/widgets/custom_checkbox_list.dart';
import 'package:siajad_mobile/widgets/custom_dropdown_field.dart';
import 'package:siajad_mobile/widgets/custom_text_field.dart';

@RoutePage()
class StudyPreferencesPage extends StatefulWidget {
  const StudyPreferencesPage({super.key});

  @override
  State<StudyPreferencesPage> createState() => _StudyPreferencesPageState();
}

class _StudyPreferencesPageState extends State<StudyPreferencesPage> {
  final _formKey = GlobalKey<FormState>();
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.studyHabits),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(Styles.xlPadding),
          children: [
            Text(
              context.l10n.studyHabits,
              style: context.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 18,
                  color: ColorValues.primary70
              ),
            ),
            const SizedBox(height: Styles.xsSpacing),
            Text(
              context.l10n.editProfileDesc,
              style: context.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: Styles.lgSpacing),
            Column(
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
            const SizedBox(height: Styles.lgSpacing),
            Align(
              alignment: Alignment.centerRight,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                spacing: Styles.xsSpacing,
                children: [
                  CustomButton(
                    buttonText: context.l10n.cancel,
                    backgroundColor: ColorValues.danger70,
                    borderColor: ColorValues.danger70,
                    padding: const EdgeInsets.symmetric(horizontal: Styles.mdPadding),
                    isWrapped: true,
                    minHeight: 35,
                    fontSize: 16,
                    onPressed: () {},
                  ),
                  CustomButton(
                    buttonText: context.l10n.saveChanges,
                    padding: const EdgeInsets.symmetric(horizontal: Styles.mdPadding),
                    isWrapped: true,
                    minHeight: 35,
                    fontSize: 16,
                    onPressed: () {},
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
