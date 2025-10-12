import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:siajad_mobile/core/async_value.dart';
import 'package:siajad_mobile/core/color_values.dart';
import 'package:siajad_mobile/core/db_helper.dart';
import 'package:siajad_mobile/core/styles.dart';
import 'package:siajad_mobile/features/authentication/presentation/cubit/auth_cubit.dart';
import 'package:siajad_mobile/l10n/l10n.dart';
import 'package:siajad_mobile/util/extensions.dart';
import 'package:siajad_mobile/util/validator.dart';
import 'package:siajad_mobile/widgets/custom_button.dart';
import 'package:siajad_mobile/widgets/custom_dropdown_field.dart';
import 'package:siajad_mobile/widgets/custom_text_field.dart';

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
  final TextEditingController _majorDepartmentController =
  TextEditingController();
  late final List<DropdownMenuItem<String>> _semesterOptions =
  DbHelper.generateSemesters()
      .map(
        (e) =>
        DropdownMenuItem(
          value: e,
          child: Text(
            e,
            style: context.textTheme.bodyLarge,
          ),
        ),
  )
      .toList();

  String? _selectedSemester;
  late final AuthCubit _cubit = context.read<AuthCubit>();

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final user = _cubit.state.user.maybeMap(
        orElse: () => null,
        data: (s) => s.data,
      );
      if (user != null) {
        _fullNameController.text = user.detail?.fullName ?? '';
        _emailController.text = user.email;
        _universityController.text = user.detail?.university ?? '';
        _majorDepartmentController.text = user.detail?.major ?? '';
        _selectedSemester = user.detail?.semester;
        if (mounted) {
          setState(() {

          });
        }
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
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
            Navigator.of(context).pop(context.l10n.profileUpdated);
          },
        );
      },
      child: Scaffold(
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
                  color: ColorValues.primary70,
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
                    validator: Validator(context: context).emptyValidator,
                  ),
                  CustomTextField(
                    controller: _emailController,
                    label: context.l10n.email,
                    hint: context.l10n.emailHint,
                    readOnly: true,
                  ),
                  CustomTextField(
                    controller: _universityController,
                    label: context.l10n.university,
                    hint: context.l10n.universityHint,
                    validator: Validator(context: context).emptyValidator,
                  ),
                  CustomTextField(
                    controller: _majorDepartmentController,
                    label: context.l10n.majorDepartment,
                    hint: context.l10n.majorDepartmentHint,
                    validator: Validator(context: context).emptyValidator,
                  ),
                  CustomDropdownField(
                    items: _semesterOptions,
                    value: _selectedSemester,
                    label: context.l10n.currentSemester,
                    hint: context.l10n.currentSemesterHint,
                    validator: Validator(context: context).emptyValidator,
                    onChanged: (value) {
                      _selectedSemester = value;
                    },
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
                      padding: const EdgeInsets.symmetric(
                        horizontal: Styles.mdPadding,
                      ),
                      isWrapped: true,
                      minHeight: 35,
                      fontSize: 16,
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                    ),
                    CustomButton(
                      buttonText: context.l10n.saveChanges,
                      padding: const EdgeInsets.symmetric(
                        horizontal: Styles.mdPadding,
                      ),
                      isWrapped: true,
                      minHeight: 35,
                      fontSize: 16,
                      onPressed: () {
                        if (_formKey.currentState?.validate() ?? true) {
                          final fullName = _fullNameController.text.trim();
                          final university = _universityController.text.trim();
                          final major = _majorDepartmentController.text.trim();
                          final semester = _selectedSemester ?? '';
                          final user = _cubit.state.user.maybeMap(
                            orElse: () => null,
                            data: (s) => s.data,
                          );
                          final detail = user?.detail?.copyWith(
                            fullName: fullName,
                            university: university,
                            major: major,
                            semester: semester,
                          );
                          _cubit.updateUserDetail(detail!);
                        }
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
