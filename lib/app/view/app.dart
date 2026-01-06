import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:siajad_mobile/core/app_theme_data.dart';
import 'package:siajad_mobile/core/color_values.dart';
import 'package:siajad_mobile/features/authentication/presentation/cubit/auth_cubit.dart';
import 'package:siajad_mobile/features/focus/presentation/cubit/focus_cubit.dart';
import 'package:siajad_mobile/features/reminder/presentation/cubit/reminder_cubit.dart';
import 'package:siajad_mobile/features/task/presentation/cubit/task_cubit.dart';
import 'package:siajad_mobile/injector/injector.dart';
import 'package:siajad_mobile/l10n/gen/app_localizations.dart';
import 'package:siajad_mobile/routes/router.dart';
import 'package:sizer/sizer.dart';
import 'package:siajad_mobile/core/user_status_service.dart';

final appRouter = AppRouter();

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  @override
  Widget build(BuildContext context) {
    return Sizer(
      builder: (_, _, _) {
        return GlobalLoaderOverlay(
          overlayWidgetBuilder: (_) => const Center(
            child: SpinKitChasingDots(
              color: ColorValues.primary50,
            ),
          ),
          child: MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (_) => Injector.instance<AuthCubit>(),
              ),
              BlocProvider(
                create: (_) => Injector.instance<TaskCubit>(),
              ),
              BlocProvider(
                create: (_) => Injector.instance<ReminderCubit>(),
              ),
              BlocProvider(
                create: (_) => Injector.instance<FocusCubit>(),
              ),
              BlocProvider(
                create: (context) => UserStatusCubit(), // Tambahkan baris ini
            ),
            ],
            child: MaterialApp.router(
              theme: AppThemeData.getTheme(context),
              routerDelegate: appRouter.delegate(),
              routeInformationParser: appRouter.defaultRouteParser(),
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              debugShowCheckedModeBanner: false,
            ),
          ),
        );
      },
    );
  }
}
