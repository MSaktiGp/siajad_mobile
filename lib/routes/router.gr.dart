// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouterGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

part of 'router.dart';

/// generated route for
/// [AddReminderPage]
class AddReminderRoute extends PageRouteInfo<void> {
  const AddReminderRoute({List<PageRouteInfo>? children})
    : super(AddReminderRoute.name, initialChildren: children);

  static const String name = 'AddReminderRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const AddReminderPage();
    },
  );
}

/// generated route for
/// [AddTasksPage]
class AddTasksRoute extends PageRouteInfo<AddTasksRouteArgs> {
  AddTasksRoute({Key? key, TaskModel? task, List<PageRouteInfo>? children})
    : super(
        AddTasksRoute.name,
        args: AddTasksRouteArgs(key: key, task: task),
        initialChildren: children,
      );

  static const String name = 'AddTasksRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      final args = data.argsAs<AddTasksRouteArgs>(
        orElse: () => const AddTasksRouteArgs(),
      );
      return AddTasksPage(key: args.key, task: args.task);
    },
  );
}

class AddTasksRouteArgs {
  const AddTasksRouteArgs({this.key, this.task});

  final Key? key;

  final TaskModel? task;

  @override
  String toString() {
    return 'AddTasksRouteArgs{key: $key, task: $task}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! AddTasksRouteArgs) return false;
    return key == other.key && task == other.task;
  }

  @override
  int get hashCode => key.hashCode ^ task.hashCode;
}

/// generated route for
/// [AiPreferencesPage]
class AiPreferencesRoute extends PageRouteInfo<void> {
  const AiPreferencesRoute({List<PageRouteInfo>? children})
    : super(AiPreferencesRoute.name, initialChildren: children);

  static const String name = 'AiPreferencesRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const AiPreferencesPage();
    },
  );
}

/// generated route for
/// [CalendarPage]
class CalendarRoute extends PageRouteInfo<void> {
  const CalendarRoute({List<PageRouteInfo>? children})
    : super(CalendarRoute.name, initialChildren: children);

  static const String name = 'CalendarRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const CalendarPage();
    },
  );
}

/// generated route for
/// [DashboardPage]
class DashboardRoute extends PageRouteInfo<void> {
  const DashboardRoute({List<PageRouteInfo>? children})
    : super(DashboardRoute.name, initialChildren: children);

  static const String name = 'DashboardRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const DashboardPage();
    },
  );
}

/// generated route for
/// [EditProfilePage]
class EditProfileRoute extends PageRouteInfo<void> {
  const EditProfileRoute({List<PageRouteInfo>? children})
    : super(EditProfileRoute.name, initialChildren: children);

  static const String name = 'EditProfileRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const EditProfilePage();
    },
  );
}

/// generated route for
/// [FocusPage]
class FocusRoute extends PageRouteInfo<void> {
  const FocusRoute({List<PageRouteInfo>? children})
    : super(FocusRoute.name, initialChildren: children);

  static const String name = 'FocusRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const FocusPage();
    },
  );
}

/// generated route for
/// [ForgotPasswordPage]
class ForgotPasswordRoute extends PageRouteInfo<void> {
  const ForgotPasswordRoute({List<PageRouteInfo>? children})
    : super(ForgotPasswordRoute.name, initialChildren: children);

  static const String name = 'ForgotPasswordRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ForgotPasswordPage();
    },
  );
}

/// generated route for
/// [HomePage]
class HomeRoute extends PageRouteInfo<void> {
  const HomeRoute({List<PageRouteInfo>? children})
    : super(HomeRoute.name, initialChildren: children);

  static const String name = 'HomeRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const HomePage();
    },
  );
}

/// generated route for
/// [LoginPage]
class LoginRoute extends PageRouteInfo<void> {
  const LoginRoute({List<PageRouteInfo>? children})
    : super(LoginRoute.name, initialChildren: children);

  static const String name = 'LoginRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const LoginPage();
    },
  );
}

/// generated route for
/// [NotVerifiedPage]
class NotVerifiedRoute extends PageRouteInfo<void> {
  const NotVerifiedRoute({List<PageRouteInfo>? children})
    : super(NotVerifiedRoute.name, initialChildren: children);

  static const String name = 'NotVerifiedRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const NotVerifiedPage();
    },
  );
}

/// generated route for
/// [OnboardingPage]
class OnboardingRoute extends PageRouteInfo<void> {
  const OnboardingRoute({List<PageRouteInfo>? children})
    : super(OnboardingRoute.name, initialChildren: children);

  static const String name = 'OnboardingRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const OnboardingPage();
    },
  );
}

/// generated route for
/// [ProfilePage]
class ProfileRoute extends PageRouteInfo<void> {
  const ProfileRoute({List<PageRouteInfo>? children})
    : super(ProfileRoute.name, initialChildren: children);

  static const String name = 'ProfileRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ProfilePage();
    },
  );
}

/// generated route for
/// [ReminderPage]
class ReminderRoute extends PageRouteInfo<void> {
  const ReminderRoute({List<PageRouteInfo>? children})
    : super(ReminderRoute.name, initialChildren: children);

  static const String name = 'ReminderRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const ReminderPage();
    },
  );
}

/// generated route for
/// [SettingsFocusPage]
class SettingsFocusRoute extends PageRouteInfo<void> {
  const SettingsFocusRoute({List<PageRouteInfo>? children})
    : super(SettingsFocusRoute.name, initialChildren: children);

  static const String name = 'SettingsFocusRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SettingsFocusPage();
    },
  );
}

/// generated route for
/// [SignUpPage]
class SignUpRoute extends PageRouteInfo<void> {
  const SignUpRoute({List<PageRouteInfo>? children})
    : super(SignUpRoute.name, initialChildren: children);

  static const String name = 'SignUpRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SignUpPage();
    },
  );
}

/// generated route for
/// [SplashPage]
class SplashRoute extends PageRouteInfo<void> {
  const SplashRoute({List<PageRouteInfo>? children})
    : super(SplashRoute.name, initialChildren: children);

  static const String name = 'SplashRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const SplashPage();
    },
  );
}

/// generated route for
/// [StudyPreferencesPage]
class StudyPreferencesRoute extends PageRouteInfo<void> {
  const StudyPreferencesRoute({List<PageRouteInfo>? children})
    : super(StudyPreferencesRoute.name, initialChildren: children);

  static const String name = 'StudyPreferencesRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const StudyPreferencesPage();
    },
  );
}

/// generated route for
/// [TimerPage]
class TimerRoute extends PageRouteInfo<void> {
  const TimerRoute({List<PageRouteInfo>? children})
    : super(TimerRoute.name, initialChildren: children);

  static const String name = 'TimerRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const TimerPage();
    },
  );
}

/// generated route for
/// [VerificationSuccessPage]
class VerificationSuccessRoute extends PageRouteInfo<void> {
  const VerificationSuccessRoute({List<PageRouteInfo>? children})
    : super(VerificationSuccessRoute.name, initialChildren: children);

  static const String name = 'VerificationSuccessRoute';

  static PageInfo page = PageInfo(
    name,
    builder: (data) {
      return const VerificationSuccessPage();
    },
  );
}
