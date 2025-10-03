import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:siajad_mobile/l10n/l10n.dart';
import 'package:siajad_mobile/routes/router.dart';

@RoutePage()
class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  @override
  Widget build(BuildContext context) {
    return AutoTabsScaffold(
        routes: const [
          HomeRoute(),
          CalendarRoute(),
          ReminderRoute(),
          FocusRoute(),
          ProfileRoute(),
        ],
        bottomNavigationBuilder: (_, tabsRouter) {
          return NavigationBar(
            height: 64,
            elevation: 2,
            labelPadding: EdgeInsets.zero,
            selectedIndex: tabsRouter.activeIndex,
            onDestinationSelected: tabsRouter.setActiveIndex,
            destinations: [
              NavigationDestination(
                icon: const Icon(IconsaxPlusLinear.home),
                label: context.l10n.home,
              ),
              NavigationDestination(
                icon: const Icon(IconsaxPlusLinear.calendar),
                label: context.l10n.calendar,
              ),
              NavigationDestination(
                icon: const Icon(IconsaxPlusLinear.timer),
                label: context.l10n.reminder,
              ),
              NavigationDestination(
                icon: const Icon(IconsaxPlusLinear.timer_1),
                label: context.l10n.focus,
              ),
              NavigationDestination(
                icon: const Icon(IconsaxPlusLinear.user),
                label: context.l10n.profile,
              ),
            ],
          );
        }
    );
  }
}
