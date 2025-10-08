import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:siajad_mobile/core/color_values.dart';
import 'package:siajad_mobile/core/styles.dart';
import 'package:siajad_mobile/l10n/l10n.dart';
import 'package:siajad_mobile/util/extensions.dart';
import 'package:siajad_mobile/widgets/custom_attachment_field.dart';
import 'package:siajad_mobile/widgets/custom_button.dart';
import 'package:siajad_mobile/widgets/custom_checkbox_list.dart';
import 'package:siajad_mobile/widgets/custom_text_field.dart';

@RoutePage()
class AiPreferencesPage extends StatefulWidget {
  const AiPreferencesPage({super.key});

  @override
  State<AiPreferencesPage> createState() => _AiPreferencesPageState();
}

class _AiPreferencesPageState extends State<AiPreferencesPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _targetGpaController = TextEditingController();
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
    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.goalsAndAiPreferencesDesc),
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
