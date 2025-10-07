import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:siajad_mobile/core/color_values.dart';
import 'package:siajad_mobile/core/styles.dart';
import 'package:siajad_mobile/l10n/l10n.dart';
import 'package:siajad_mobile/util/extensions.dart';
import 'package:siajad_mobile/widgets/custom_button.dart';
import 'package:siajad_mobile/widgets/custom_dropdown_field.dart';
import 'package:siajad_mobile/widgets/custom_text_field.dart';
import 'package:sizer/sizer.dart';

@RoutePage()
class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _universityController = TextEditingController();
  final TextEditingController _majorDepartmentController = TextEditingController();
  List<DropdownMenuItem<String>> _dummyOptions = [];
  String? _selectedSemester;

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
        title: Text(context.l10n.editProfile),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(Styles.xlPadding),
          children: [
            Text(
              context.l10n.editProfileHeading,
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

  Widget _buildProfile() {
    return Column(
      spacing: Styles.lgSpacing,
      children: [
        Container(
          width: 36.w,
          height: 36.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: ColorValues.primary50.withAlpha(48),
            border: Border.all(color: ColorValues.primary70, width: 2)
          ),
        ),
        CustomButton(
          buttonText: context.l10n.editProfile,
          isWrapped: true,
          minHeight: 40,
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildMenus() {
    return Column(
      spacing: Styles.lgSpacing,
      children: [
        _buildMenuItem(
          title: context.l10n.studyHabits,
          desc: context.l10n.studyHabitsDesc,
          icon: Icons.show_chart_rounded,
          onTap: () {},
        ),
        _buildMenuItem(
          title: context.l10n.goalsAndAiPreferences,
          desc: context.l10n.goalsAndAiPreferencesDesc,
          icon: Icons.help_outline,
          onTap: () {},
        ),
        _buildMenuItem(
          title: context.l10n.changePassword,
          icon: Icons.key,
          onTap: () {},
        ),
      ],
    );
  }

  Widget _buildMenuItem({required String title, required IconData icon, String? desc, required VoidCallback onTap}){
    return Container(
      padding: const EdgeInsets.all(Styles.smPadding),
      decoration: BoxDecoration(
        color: ColorValues.white,
        borderRadius: BorderRadius.circular(Styles.mdRadius),
        boxShadow: [
          BoxShadow(
            color: ColorValues.primary50.withAlpha(15),
            blurRadius: 10,
            offset: const Offset(4, 4),
          )
        ]
      ),
      child: Row(
        children: [
          Icon(
            icon,
            size: Styles.mdIcon,
            color: ColorValues.primary50,
          ),
          const SizedBox(width: Styles.smSpacing),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: context.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w600
                  ),
                ),
                if (desc != null)
                  Text(
                    desc,
                    style: context.textTheme.labelSmall?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: Styles.xxsSpacing),
          const Icon(
            Icons.chevron_right_rounded,
            size: Styles.xlIcon,
            color: Colors.black,
          ),
        ],
      ),
    );
  }

  Widget _buildLogout() {
    return CustomButton(
      buttonText: context.l10n.logout,
      isWrapped: true,
      minHeight: 40,
      backgroundColor: ColorValues.danger70,
      borderColor: ColorValues.danger70,
      onPressed: () {},
    );
  }
}
