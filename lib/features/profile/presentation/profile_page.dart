import 'dart:io';

import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:siajad_mobile/core/async_value.dart';
import 'package:siajad_mobile/core/color_values.dart';
import 'package:siajad_mobile/core/db_helper.dart';
import 'package:siajad_mobile/core/styles.dart';
import 'package:siajad_mobile/features/authentication/presentation/cubit/auth_cubit.dart';
import 'package:siajad_mobile/l10n/l10n.dart';
import 'package:siajad_mobile/routes/router.dart';
import 'package:siajad_mobile/util/extensions.dart';
import 'package:siajad_mobile/widgets/custom_alert_dialog.dart';
import 'package:siajad_mobile/widgets/custom_button.dart';
import 'package:sizer/sizer.dart';

@RoutePage()
class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  late final AuthCubit _cubit = context.read<AuthCubit>();
  XFile? _image;

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<AuthCubit, AuthState>(
          bloc: _cubit,
          listenWhen: (prev, curr) => prev.forgotPasswordStatus != curr.forgotPasswordStatus,
          listener: (context, state) {
            state.forgotPasswordStatus.maybeMap(
              orElse: () {},
              loading: (_) {
                context.loaderOverlay.show();
              },
              error: (err) {
                context.loaderOverlay.hide();
                context.showSnackBar(message: err.message, isSuccess: false);
              },
              data: (_) {
                context.loaderOverlay.hide();
                context.showSnackBar(message: context.l10n.resetPasswordSuccess);
              },
            );
          },
        ),
        BlocListener<AuthCubit, AuthState>(
          bloc: _cubit,
          listenWhen: (prev, curr) => prev.logoutStatus != curr.logoutStatus,
          listener: (context, state) {
            state.logoutStatus.maybeMap(
              orElse: () {},
              loading: (_) {
                context.loaderOverlay.show();
              },
              error: (err) {
                context.loaderOverlay.hide();
                context.showSnackBar(message: err.message, isSuccess: false);
              },
              data: (_) {
                context.loaderOverlay.hide();
                context.router.replace(const LoginRoute());
              },
            );
          },
        ),
        BlocListener<AuthCubit, AuthState>(
          bloc: _cubit,
          listenWhen: (prev, curr) => prev.user != curr.user,
          listener: (context, state) {
            state.user.maybeMap(
              orElse: () {},
              loading: (_) {
                context.loaderOverlay.show();
              },
              error: (err) {
                context.loaderOverlay.hide();
                context.showSnackBar(message: err.message, isSuccess: false);
              },
              data: (_) {
                context.loaderOverlay.hide();
                context.showSnackBar(
                  message: context.l10n.profileUpdated,
                );
              },
            );
          },
        ),
      ],
      child: Scaffold(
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
      ),
    );
  }

  Widget _buildProfile() {
    return BlocBuilder<AuthCubit, AuthState>(
      bloc: _cubit,
      buildWhen: (prev, curr) => prev.user != curr.user,
      builder: (context, state) {
        final photo = state.user.maybeWhen(
          orElse: () => null,
          data: (user) => user.imageUrl,
        );
        DecorationImage? decorationImage;
        if (photo != null) {
          decorationImage = DecorationImage(
            image: NetworkImage(photo),
            fit: BoxFit.cover,
          );
        }
        if (_image != null) {
          decorationImage = DecorationImage(
            image: FileImage(
              File(_image!.path),
            ),
            fit: BoxFit.cover,
          );
        }
        return Column(
          spacing: Styles.lgSpacing,
          children: [
            Stack(
              children: [
                Center(
                  child: Container(
                    width: 36.w,
                    height: 36.w,
                    decoration: BoxDecoration(
                      image: decorationImage,
                      shape: BoxShape.circle,
                      color: ColorValues.primary50.withAlpha(48),
                      border: Border.all(
                        color: ColorValues.primary70,
                        width: 2,
                      ),
                    ),
                    child: decorationImage == null ? Icon(
                      Icons.person,
                      size: 20.w,
                      color: ColorValues.primary70,
                    ) : null,
                  ),
                ),
                // Positioned(
                //   top: 1.h,
                //   left: 55.w,
                //   child: GestureDetector(
                //     onTap: () async {
                //       final picker = ImagePicker();
                //       final pickedImage = await picker.pickImage(
                //         source: ImageSource.gallery,
                //       );
                //       if (pickedImage != null) {
                //         // Upload to firebase
                //         await _cubit.updateProfileImage(pickedImage);
                //       }
                //     },
                //     child: const Icon(
                //       Icons.edit,
                //       color: ColorValues.primary50,
                //     ),
                //   ),
                // ),
              ],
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
      },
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
            final res = await context.router.push(
              const StudyPreferencesRoute(),
            );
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
          onTap: () {
            _cubit.forgotPassword(DbHelper.auth.currentUser!.email!);
          },
        ),
      ],
    );
  }

  Widget _buildMenuItem({
    required String title,
    required IconData icon,
    String? desc,
    required VoidCallback onTap,
  }) {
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
            ),
          ],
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
                      fontWeight: FontWeight.w600,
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
      onPressed: () {
        showDialog<void>(context: context, builder: (_) => CustomAlertDialog(title: context.l10n.confirmation, description: context.l10n.logoutConfirmation, proceedAction: () {
          _cubit.logout();
        },));
      },
    );
  }
}
