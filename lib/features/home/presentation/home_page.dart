import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:siajad_mobile/core/styles.dart';
import 'package:siajad_mobile/features/home/presentation/widgets/my_task.dart';
import 'package:siajad_mobile/features/home/presentation/widgets/welcome_profile.dart';
import 'package:siajad_mobile/features/task/presentation/widgets/upcoming_tasks.dart';
import 'package:siajad_mobile/l10n/l10n.dart';

@RoutePage()
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const WelcomeProfile(),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(Styles.xlPadding),
                children: [
                  const MyTask(),
                  const SizedBox(height: Styles.xxxlSpacing),
                  UpcomingTasks(
                    sectionTitle: context.l10n.upcomingTomorrow,
                    taskLength: 1,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
