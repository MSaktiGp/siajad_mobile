import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:siajad_mobile/core/styles.dart';
import 'package:siajad_mobile/features/home/presentation/widgets/my_task.dart';
import 'package:siajad_mobile/features/home/presentation/widgets/open_tasks.dart';
import 'package:siajad_mobile/features/home/presentation/widgets/welcome_profile.dart';
import 'package:siajad_mobile/util/extensions.dart';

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
                children: const [
                  MyTask(),
                  SizedBox(height: Styles.xxxlSpacing),
                  OpenTasks(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
