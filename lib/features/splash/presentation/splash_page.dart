import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:siajad_mobile/core/async_value.dart';
import 'package:siajad_mobile/core/styles.dart';
import 'package:siajad_mobile/features/authentication/presentation/cubit/auth_cubit.dart';
import 'package:siajad_mobile/routes/router.dart';
import 'package:siajad_mobile/util/extensions.dart';
import 'package:flutter/material.dart';

@RoutePage()
class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  late final AuthCubit _cubit = context.read<AuthCubit>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _cubit.checkSession();
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      bloc: _cubit,
      listenWhen: (prev, curr) => prev.user != curr.user,
      listener: (context, state) {
        state.user.maybeMap(
          // KETIKA TIDAK ADA USER (Status Initial), KE LOGIN
          orElse: () {
            AutoRouter.of(context).replace(const LoginRoute());
          },
          // ATAU JIKA ADA BLOK KHUSUS 'initial':
          // initial: (_) {
          //   AutoRouter.of(context).replace(const LoginRoute());
          // },
          loading: (_) {
            // Biarkan loading, jangan lakukan apa-apa
          },
          error: (e) {
            context.showSnackBar(message: e.message, isSuccess: false);
            // Opsional: Jika error koneksi saat cek sesi, mungkin mau diarahkan ke login juga?
            AutoRouter.of(context).replace(const LoginRoute()); 
          },
          data: (s) {
            final user = s.data;
            if (user.isEmailVerified != true) {
              AutoRouter.of(context).replace(const NotVerifiedRoute());
            } else {
              if (user.detail == null) {
                AutoRouter.of(context).replace(const OnboardingRoute());
              } else {
                AutoRouter.of(context).replace(const DashboardRoute());
              }
            }
          },
        );
      },
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(Styles.mdPadding),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'SiAjad',
                  style: context.textTheme.titleLarge,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
