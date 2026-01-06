import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:siajad_mobile/core/async_value.dart';
import 'package:siajad_mobile/core/color_values.dart';
import 'package:siajad_mobile/core/styles.dart';
import 'package:siajad_mobile/features/authentication/presentation/cubit/auth_cubit.dart';
import 'package:siajad_mobile/features/authentication/presentation/widgets/sign_up_dialog.dart';
import 'package:siajad_mobile/l10n/l10n.dart';
import 'package:siajad_mobile/routes/router.dart';
import 'package:siajad_mobile/util/extensions.dart';
import 'package:siajad_mobile/widgets/custom_button.dart';
import 'package:sizer/sizer.dart';

@RoutePage()
class NotVerifiedPage extends StatefulWidget {
  const NotVerifiedPage({super.key});

  @override
  State<NotVerifiedPage> createState() => _NotVerifiedPageState();
}

class _NotVerifiedPageState extends State<NotVerifiedPage> {
  late final AuthCubit _cubit = context.read<AuthCubit>();

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<AuthCubit, AuthState>(
          listenWhen: (prev, curr) =>
              prev.verifyEmailStatus != curr.verifyEmailStatus,
          listener: (context, state) {
            state.verifyEmailStatus.maybeMap(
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
                showDialog<void>(
                  context: context,
                  builder: (_) => const SignUpDialog(),
                );
              },
            );
          },
        ),
        BlocListener<AuthCubit, AuthState>(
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
                final user = s.data;

                if (user.isEmailVerified ?? false) {
                  if (user.detail == null) {
                    AutoRouter.of(context).replace(const OnboardingRoute());
                  } else {
                    AutoRouter.of(context).replace(const DashboardRoute());
                  }
                } else {
                  context.showSnackBar(
                    message: context.l10n.youHaventVerifiedYourEmail,
                    isSuccess: false,
                  );
                }
              },
            );
          },
        ),
      ],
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
                    children: [
                      Text(
                        context.l10n.verifyYourEmail,
                        textAlign: TextAlign.center,
                        style: context.textTheme.displayLarge?.copyWith(
                          color: ColorValues.primary50,
                        ),
                      ),
                      const SizedBox(height: Styles.lgSpacing),
                      Image.asset(
                        'assets/authentication/img_verification_success.png',
                        width: 60.w,
                      ),
                      const SizedBox(height: Styles.lgSpacing),
                      Text(
                        context.l10n.checkYourInbox,
                        textAlign: TextAlign.center,
                        style: context.textTheme.titleLarge?.copyWith(
                          color: ColorValues.primary50,
                          fontSize: 20,
                        ),
                      ),
                      const SizedBox(height: Styles.xxsSpacing),
                      Text(
                        context.l10n.weHaveSentVerificationEmail,
                        textAlign: TextAlign.center,
                        style: context.textTheme.titleSmall?.copyWith(
                          color: ColorValues.base90,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: Styles.lgSpacing),
                      CustomButton(
                        buttonText: context.l10n.iHaveVerifiedMyEmail,
                        onPressed: () {
                          _cubit.checkSession();
                        },
                      ),
                      const SizedBox(height: Styles.mdSpacing),
                      CustomButton(
                        buttonText: context.l10n.resendEmail,
                        isWhiteButton: true,
                        onPressed: () {
                          _cubit.resendEmailVerification();
                        },
                      ),
                      const SizedBox(height: Styles.mdSpacing),
                      CustomButton(
                        buttonText: context.l10n.backToSignUp,
                        isWhiteButton: true,
                        onPressed: () {
                          AutoRouter.of(context)
                              .replace(const SignUpRoute());
                        },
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
