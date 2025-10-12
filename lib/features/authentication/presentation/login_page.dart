import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/gestures.dart';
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
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isRememberAccount = false;
  late final AuthCubit _cubit = context.read<AuthCubit>();

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      bloc: _cubit,
      listenWhen: (prev, curr) => prev.loginStatus != curr.loginStatus,
      listener: (context, state) {
        final user = state.user.maybeMap(
          orElse: () => null,
          data: (d) => d.data,
        );
        state.loginStatus.maybeMap(
          orElse: () {},
          loading: (_) {
            context.loaderOverlay.show();
          },
          error: (e) {
            context.loaderOverlay.hide();
            context.showSnackBar(message: e.message, isSuccess: false);
          },
          data: (_) {
            context.loaderOverlay.hide();
            if (user?.isEmailVerified != true) {
              AutoRouter.of(context).replace(const NotVerifiedRoute());
            } else {
              if (user?.detail == null) {
                AutoRouter.of(context).replace(const OnboardingRoute());
              } else {
                AutoRouter.of(context).replace(const DashboardRoute());
              }
            }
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
                  padding: const EdgeInsets.symmetric(
                    vertical: Styles.xlPadding,
                    horizontal: Styles.xxlPadding,
                  ),
                  child: Column(
                    spacing: Styles.mdSpacing,
                    children: [
                      _buildHeader(),
                      _buildForm(),
                      _buildSignInPrompt(),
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

  Widget _buildHeader() {
    return Column(
      children: [
        Text(
          context.l10n.login,
          style: context.textTheme.displayLarge,
        ),
        const SizedBox(height: Styles.xlSpacing),
        Image.asset(
          'assets/authentication/img_login.png',
          width: 60.w,
        ),
        const SizedBox(height: Styles.xlSpacing),
        Text(
          context.l10n.welcomeBack,
          style: context.textTheme.displayLarge,
        ),
        const SizedBox(height: Styles.xsSpacing),
        Text(
          context.l10n.loginSubtitle,
          style: context.textTheme.headlineSmall?.copyWith(
            color: ColorValues.primary70,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildForm() {
    return Form(
      key: _formKey,
      child: Column(
        spacing: Styles.mdSpacing,
        children: [
          CustomTextField(
            controller: _emailController,
            label: context.l10n.email,
            hint: context.l10n.emailHint,
            textInputType: TextInputType.emailAddress,
            validator: Validator(context: context).emailValidator,
          ),
          CustomTextField(
            controller: _passwordController,
            label: context.l10n.password,
            hint: context.l10n.passwordHint,
            validator: Validator(context: context).emptyValidator,
            isPassword: true,
          ),
          Row(
            children: [
              Checkbox(
                value: _isRememberAccount,
                onChanged: (v) {
                  setState(() {
                    _isRememberAccount = v ?? false;
                  });
                },
                visualDensity: VisualDensity.compact,
              ),
              Text(
                context.l10n.rememberMe,
                style: context.textTheme.labelLarge,
              ),
              const Spacer(),
              InkWell(
                onTap: () async {
                  final res = await context.router.push(const ForgotPasswordRoute());
                  if (res is String) {
                    context.showSnackBar(message: res);
                  }
                },
                child: Text(
                  context.l10n.forgotPassword,
                  style: context.textTheme.labelLarge?.copyWith(
                    color: ColorValues.primary70,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          CustomButton(
            buttonText: context.l10n.signIn,
            onPressed: () {
              if (_formKey.currentState?.validate() ?? true) {
                final email = _emailController.text.trim();
                final password = _passwordController.text;
                _cubit.login(email, password);
              }
            },
          ),
          // Padding(
          //   padding: const EdgeInsets.symmetric(horizontal: Styles.xlPadding),
          //   child: Row(
          //     spacing: Styles.smSpacing,
          //     children: [
          //       const Expanded(
          //         child: Divider(color: ColorValues.text50, thickness: 1),
          //       ),
          //       Text(
          //         context.l10n.or.toUpperCase(),
          //         style: context.textTheme.headlineMedium,
          //       ),
          //       const Expanded(
          //         child: Divider(color: ColorValues.text50, thickness: 1),
          //       ),
          //     ],
          //   ),
          // ),
          // Row(
          //   mainAxisAlignment: MainAxisAlignment.center,
          //   spacing: Styles.xxlSpacing,
          //   children: [
          //     InkWell(
          //       onTap: () {},
          //       child: Image.asset(
          //         'assets/authentication/ic_google.png',
          //         width: 10.w,
          //       ),
          //     ),
          //     InkWell(
          //       onTap: () {},
          //       child: Image.asset(
          //         'assets/authentication/ic_facebook.png',
          //         width: 10.w,
          //       ),
          //     ),
          //   ],
          // ),
        ],
      ),
    );
  }

  Widget _buildSignInPrompt() {
    final dontHaveAccount = context.l10n.dontHaveAccount.split(
      RegExp(r'<\/?span>'),
    );
    final String normalText = dontHaveAccount[0];
    final String linkText = dontHaveAccount[1];

    return RichText(
      text: TextSpan(
        style: context.textTheme.labelLarge,
        children: <TextSpan>[
          TextSpan(text: normalText),
          TextSpan(
            text: linkText,
            style: context.textTheme.labelLarge?.copyWith(
              color: ColorValues.primary70,
              fontWeight: FontWeight.w600,
            ),
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                context.router.replace(const SignUpRoute());
              },
          ),
        ],
      ),
    );
  }
}
