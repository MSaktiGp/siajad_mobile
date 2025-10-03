import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:siajad_mobile/core/color_values.dart';
import 'package:siajad_mobile/core/styles.dart';
import 'package:siajad_mobile/l10n/l10n.dart';
import 'package:siajad_mobile/routes/router.dart';
import 'package:siajad_mobile/util/extensions.dart';
import 'package:siajad_mobile/util/validator.dart';
import 'package:siajad_mobile/widgets/custom_button.dart';
import 'package:siajad_mobile/widgets/custom_text_field.dart';
import 'package:sizer/sizer.dart';

@RoutePage()
class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  bool _hasAgreedToTerms = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverFillRemaining(
              hasScrollBody: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: Styles.xlPadding, horizontal: Styles.xxlPadding),
                child: Column(
                  spacing: Styles.mdSpacing,
                  children: [
                    _buildHeader(),
                    _buildForm(),
                    const Spacer(),
                    _buildSignInPrompt(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      spacing: Styles.xsSpacing,
      children: [
        Text(
          context.l10n.signUp,
          style: context.textTheme.displayLarge,
        ),
        Text(
          context.l10n.signUpSubtitle,
          style: context.textTheme.headlineSmall?.copyWith(
            color: ColorValues.primary60,
            fontWeight: FontWeight.w500,
          ),
        ),
      ]
    );
  }

  Widget _buildForm() {
    final agreeToTerms = context.l10n.agreeToTerms.split(RegExp(r'<\/?span>'));
    final String normalText = agreeToTerms[0];
    final String linkText = agreeToTerms[1];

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
            controller: _usernameController,
            label: context.l10n.username,
            hint: context.l10n.usernameHint,
            textInputType: TextInputType.text,
          ),
          CustomTextField(
            controller: _passwordController,
            label: context.l10n.password,
            hint: context.l10n.passwordHint,
            isPassword: true,
          ),
          CustomTextField(
            controller: _confirmPasswordController,
            label: context.l10n.confirmPassword,
            hint: context.l10n.confirmPasswordHint,
            isPassword: true,
          ),
          Row(
            children: [
              Checkbox(
                value: _hasAgreedToTerms,
                onChanged: (v) {
                  setState(() {
                    _hasAgreedToTerms = v ?? false;
                  });
                },
                visualDensity: VisualDensity.compact,
              ),
              Expanded(
                child: RichText(
                    text: TextSpan(
                      style: context.textTheme.labelLarge,
                      children: <TextSpan>[
                        TextSpan(text: normalText),
                        TextSpan(
                          text: linkText,
                          style: context.textTheme.labelLarge?.copyWith(
                            color: ColorValues.primary70,
                            fontWeight: FontWeight.w600
                          ),
                          recognizer: TapGestureRecognizer()..onTap = () {},
                        ),
                      ],
                    )
                ),
              )
            ],
          ),
          CustomButton(
            buttonText: context.l10n.signUp,
            onPressed: () {
              context.router.replace(const DashboardRoute());
            },
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: Styles.xlPadding),
            child: Row(
              spacing: Styles.smSpacing,
              children: [
                const Expanded(child: Divider(color: ColorValues.text50, thickness: 1)),
                Text(
                  context.l10n.or.toUpperCase(),
                  style: context.textTheme.headlineMedium,
                ),
                const Expanded(child: Divider(color: ColorValues.text50, thickness: 1)),
              ],
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: Styles.xxlSpacing,
            children: [
              InkWell(
                onTap: () {},
                child: Image.asset('assets/authentication/ic_google.png', width: 8.w),
              ),
              InkWell(
                onTap: () {},
                child: Image.asset('assets/authentication/ic_facebook.png', width: 8.w),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSignInPrompt() {
    final alreadyHaveAccount = context.l10n.alreadyHaveAccount.split(RegExp(r'<\/?span>'));
    final String normalText = alreadyHaveAccount[0];
    final String linkText = alreadyHaveAccount[1];

    return RichText(
        text: TextSpan(
          style: context.textTheme.labelLarge,
          children: <TextSpan>[
            TextSpan(text: normalText),
            TextSpan(
              text: linkText,
              style: context.textTheme.labelLarge?.copyWith(
                color: ColorValues.primary70,
                fontWeight: FontWeight.w600
              ),
              recognizer: TapGestureRecognizer()..onTap = () {
                context.router.replace(const LoginRoute());
              },
            ),
          ],
        )
    );
  }
}
