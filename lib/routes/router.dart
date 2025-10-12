import 'package:auto_route/auto_route.dart';
import 'package:flutter/foundation.dart';
import 'package:siajad_mobile/features/pages.dart';
import 'package:siajad_mobile/features/task/data/task/task_model.dart';

part 'router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Screen|Page,Route')
class AppRouter extends RootStackRouter {
  @override
  RouteType get defaultRouteType => const RouteType.material();

  @override
  List<AutoRoute> get routes => [
    CustomRoute<void>(
      page: SplashRoute.page,
      path: '/splash',
      initial: true,
      transitionsBuilder: TransitionsBuilders.fadeIn,
    ),
    CustomRoute<void>(
      page: SignUpRoute.page,
      path: '/sign-up',
      transitionsBuilder: TransitionsBuilders.fadeIn,
    ),
    CustomRoute<void>(
      page: LoginRoute.page,
      path: '/login',
      transitionsBuilder: TransitionsBuilders.fadeIn,
    ),
    CustomRoute<void>(
      page: VerificationSuccessRoute.page,
      path: '/verification-success',
      transitionsBuilder: TransitionsBuilders.fadeIn,
    ),
    CustomRoute<void>(
      page: NotVerifiedRoute.page,
      path: '/not-verified',
      transitionsBuilder: TransitionsBuilders.fadeIn,
    ),
    CustomRoute<void>(
      page: ForgotPasswordRoute.page,
      path: '/forgot-password',
      transitionsBuilder: TransitionsBuilders.fadeIn,
    ),
    CustomRoute<void>(
      page: DashboardRoute.page,
      path: '/dashboard',
      transitionsBuilder: TransitionsBuilders.fadeIn,
      children: [
        CustomRoute<void>(
          page: HomeRoute.page,
          path: 'home',
          transitionsBuilder: TransitionsBuilders.fadeIn,
        ),
        CustomRoute<void>(
          page: CalendarRoute.page,
          path: 'calendar',
          transitionsBuilder: TransitionsBuilders.fadeIn,
        ),
        CustomRoute<void>(
          page: ReminderRoute.page,
          path: 'reminder',
          transitionsBuilder: TransitionsBuilders.fadeIn,
        ),
        CustomRoute<void>(
          page: FocusRoute.page,
          path: 'focus',
          transitionsBuilder: TransitionsBuilders.fadeIn,
        ),
        CustomRoute<void>(
          page: ProfileRoute.page,
          path: 'profile',
          transitionsBuilder: TransitionsBuilders.fadeIn,
        ),
      ],
    ),
    CustomRoute<void>(
      page: AddTasksRoute.page,
      path: '/add-tasks',
      transitionsBuilder: TransitionsBuilders.fadeIn,
    ),
    CustomRoute<void>(
      page: AddReminderRoute.page,
      path: '/add-reminder',
      transitionsBuilder: TransitionsBuilders.fadeIn,
    ),
    CustomRoute<void>(
      page: EditProfileRoute.page,
      path: '/edit-profile',
      transitionsBuilder: TransitionsBuilders.fadeIn,
    ),
    CustomRoute<void>(
      page: OnboardingRoute.page,
      path: '/onboarding',
      transitionsBuilder: TransitionsBuilders.fadeIn,
    ),
    CustomRoute<void>(
      page: StudyPreferencesRoute.page,
      path: '/study-preferences',
      transitionsBuilder: TransitionsBuilders.fadeIn,
    ),
    CustomRoute<void>(
      page: AiPreferencesRoute.page,
      path: '/study-preferences',
      transitionsBuilder: TransitionsBuilders.fadeIn,
    ),
    CustomRoute<void>(
      page: TimerRoute.page,
      path: '/timer',
      transitionsBuilder: TransitionsBuilders.fadeIn,
    ),
    CustomRoute<void>(
      page: SettingsFocusRoute.page,
      path: '/settings-focus',
      transitionsBuilder: TransitionsBuilders.fadeIn,
    ),
  ];
}
