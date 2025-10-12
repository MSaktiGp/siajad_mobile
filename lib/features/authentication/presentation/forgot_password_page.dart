import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:siajad_mobile/core/async_value.dart';
import 'package:siajad_mobile/core/color_values.dart';
import 'package:siajad_mobile/core/styles.dart';
import 'package:siajad_mobile/features/authentication/presentation/cubit/auth_cubit.dart';
import 'package:siajad_mobile/l10n/l10n.dart';
import 'package:siajad_mobile/routes/router.dart';
import 'package:siajad_mobile/util/extensions.dart';
import 'package:siajad_mobile/util/validator.dart';
import 'package:siajad_mobile/widgets/custom_button.dart';
import 'package:siajad_mobile/widgets/custom_text_field.dart';
import 'package:sizer/sizer.dart';

@RoutePage()
class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  late final AuthCubit _cubit = context.read<AuthCubit>();

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      bloc: _cubit,
      listenWhen: (prev, curr) => prev.forgotPasswordStatus != curr.forgotPasswordStatus,
      listener: (context, state) {
        state.forgotPasswordStatus.maybeMap(
          orElse: () {},
          loading: (_) {
            context.loaderOverlay.show();
          },
          error: (s) {
            context.loaderOverlay.hide();
            context.showSnackBar(message: s.message, isSuccess: false);
          },
          data: (_) {
            context.loaderOverlay.hide();
            Navigator.of(context).pop(context.l10n.resetPasswordSuccess);
          },
        );
      },
      child: Scaffold(
        body: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverFillRemaining(
                hasScrollBody: false,
                child: Padding(
                  padding: const EdgeInsets.all(Styles.xlPadding),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: Styles.lgSpacing,
                    children: [
                      Text(
                        context.l10n.forgotYourPassword,
                        textAlign: TextAlign.center,
                        style: context.textTheme.displayMedium?.copyWith(
                            color: ColorValues.primary50
                        ),
                      ),
                      Image.asset(
                        'assets/authentication/img_forgot_password.png',
                        width: 60.w,
                      ),
                      Text(
                        context.l10n.forgotYourPasswordDesc,
                        textAlign: TextAlign.center,
                        style: context.textTheme.titleSmall?.copyWith(
                          color: ColorValues.base90,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Form(
                        key: _formKey,
                        child: CustomTextField(
                          controller: _emailController,
                          hint: context.l10n.emailHint2,
                          textInputType: TextInputType.emailAddress,
                          validator: Validator(context: context).emailValidator,
                        ),
                      ),
                      CustomButton(
                        buttonText: context.l10n.next,
                        onPressed: () {
                          if (_formKey.currentState?.validate() ?? true) {
                            final email = _emailController.text.trim();
                            _cubit.forgotPassword(email);
                          }
                        },
                      ),
                      InkWell(
                        onTap: () {
                          context.router.pop();
                        },
                        child: Text(
                          context.l10n.backToLogin,
                          style: context.textTheme.labelLarge?.copyWith(
                              color: ColorValues.primary70,
                              fontWeight: FontWeight.w600
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
