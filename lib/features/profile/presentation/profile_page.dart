import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:siajad_mobile/core/color_values.dart';
import 'package:siajad_mobile/core/styles.dart';
import 'package:siajad_mobile/l10n/l10n.dart';
import 'package:siajad_mobile/routes/router.dart';
import 'package:siajad_mobile/util/extensions.dart';
import 'package:siajad_mobile/widgets/custom_button.dart';
import 'package:sizer/sizer.dart';

@RoutePage()
class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.profile),
      ),
      body: CustomScrollView(
        slivers: [
          SliverFillRemaining(
            hasScrollBody: false,
            child: Padding(
              padding: const EdgeInsets.all(Styles.xlPadding),
              child: Column(
                spacing: Styles.lgSpacing,
                children: [
                  _buildProfile(),
                  _buildMenus(),
                  const Spacer(),
                  _buildLogout(),
                ],
              ),
            ),
          ),
        ],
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
          onPressed: () {
            context.router.push(const EditProfileRoute());
          },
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
          onTap: () async {
            final res = await context.router.push(const StudyPreferencesRoute());
            if (res is String) {
              context.showSnackBar(message: res);
            }
          },
        ),
        _buildMenuItem(
          title: context.l10n.goalsAndAiPreferences,
          desc: context.l10n.goalsAndAiPreferencesDesc,
          icon: Icons.help_outline,
          onTap: () async {
            final res = await context.router.push(const AiPreferencesRoute());
            if (res is String) {
              context.showSnackBar(message: res);
            }
          },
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
    return InkWell(
      onTap: onTap,
      child: Container(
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
