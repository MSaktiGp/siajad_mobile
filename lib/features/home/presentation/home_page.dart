import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:siajad_mobile/core/async_value.dart';
import 'package:siajad_mobile/core/styles.dart';
import 'package:siajad_mobile/features/home/presentation/widgets/my_task.dart';
import 'package:siajad_mobile/features/home/presentation/widgets/welcome_profile.dart';
import 'package:siajad_mobile/features/task/data/task/task_model.dart';
import 'package:siajad_mobile/features/task/presentation/cubit/task_cubit.dart';
import 'package:siajad_mobile/features/task/presentation/widgets/upcoming_tasks.dart';
import 'package:siajad_mobile/l10n/l10n.dart';
import 'package:skeletonizer/skeletonizer.dart';

@RoutePage()
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final TaskCubit _taskCubit = context.read<TaskCubit>();

  @override
  void initState() {
    _getData();
    super.initState();
  }

  void _getData() {
    _taskCubit.getAllData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            _getData();
          },
          child: Column(
            children: [
              const WelcomeProfile(),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(Styles.xlPadding),
                  children: [
                    const MyTask(),
                    const SizedBox(height: Styles.xxxlSpacing),
                    BlocBuilder<TaskCubit, TaskState>(
                      bloc: _taskCubit,
                      buildWhen: (prev, curr) =>
                          prev.upcomingTomorrowTasks !=
                          curr.upcomingTomorrowTasks,
                      builder: (context, state) {
                        var isLoading = true;
                        final tasks = state.upcomingTomorrowTasks.maybeMap(
                          orElse: () {
                            isLoading = true;
                            return [generateDummyTask()];
                          },
                          data: (s) {
                            isLoading = false;
                            return s.data;
                          },
                        );

                        return Skeletonizer(
                          enabled: isLoading,
                          child: UpcomingTasks(
                            sectionTitle: context.l10n.upcomingTomorrow,
                            tasks: tasks,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
