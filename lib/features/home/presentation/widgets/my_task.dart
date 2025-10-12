import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:siajad_mobile/core/async_value.dart';
import 'package:siajad_mobile/core/color_values.dart';
import 'package:siajad_mobile/core/styles.dart';
import 'package:siajad_mobile/features/task/presentation/cubit/task_cubit.dart';
import 'package:siajad_mobile/l10n/l10n.dart';
import 'package:siajad_mobile/util/extensions.dart';
import 'package:skeletonizer/skeletonizer.dart';

enum TaskStatus { priority, upcoming, overdue, pending }

class MyTask extends StatefulWidget {
  const MyTask({super.key});

  @override
  State<MyTask> createState() => _MyTaskState();
}

class _MyTaskState extends State<MyTask> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: Styles.smSpacing,
      children: [
        Text(
          context.l10n.myTask,
          style: context.textTheme.displayMedium,
        ),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          crossAxisSpacing: Styles.mdSpacing,
          mainAxisSpacing: Styles.mdSpacing,
          childAspectRatio: 1.1,
          children: [
            BlocBuilder<TaskCubit, TaskState>(
              buildWhen: (prev, curr) =>
                  prev.priorityTasks != curr.priorityTasks,
              builder: (context, state) {
                var isLoading = false;
                var length = 0;
                state.priorityTasks.maybeMap(
                  orElse: () {
                    isLoading = true;
                  },
                  data: (s) {
                    length = s.data.length;
                    isLoading = false;
                  },
                );
                return Skeletonizer(
                  enabled: isLoading,
                  child: _buildTaskCard(TaskStatus.priority, length),
                );
              },
            ),
            BlocBuilder<TaskCubit, TaskState>(
              buildWhen: (prev, curr) =>
              prev.upcomingTasks != curr.upcomingTasks,
              builder: (context, state) {
                var isLoading = false;
                var length = 0;
                state.upcomingTasks.maybeMap(
                  orElse: () {
                    isLoading = true;
                  },
                  data: (s) {
                    length = s.data.length;
                    isLoading = false;
                  },
                );
                return Skeletonizer(
                  enabled: isLoading,
                  child: _buildTaskCard(TaskStatus.upcoming, length),
                );
              },
            ),
            BlocBuilder<TaskCubit, TaskState>(
              buildWhen: (prev, curr) =>
              prev.overdueTasks != curr.overdueTasks,
              builder: (context, state) {
                var isLoading = false;
                var length = 0;
                state.overdueTasks.maybeMap(
                  orElse: () {
                    isLoading = true;
                  },
                  data: (s) {
                    length = s.data.length;
                    isLoading = false;
                  },
                );
                return Skeletonizer(
                  enabled: isLoading,
                  child: _buildTaskCard(TaskStatus.overdue, length),
                );
              },
            ),
            BlocBuilder<TaskCubit, TaskState>(
              buildWhen: (prev, curr) =>
              prev.pendingTasks != curr.pendingTasks,
              builder: (context, state) {
                var isLoading = false;
                var length = 0;
                state.pendingTasks.maybeMap(
                  orElse: () {
                    isLoading = true;
                  },
                  data: (s) {
                    length = s.data.length;
                    isLoading = false;
                  },
                );
                return Skeletonizer(
                  enabled: isLoading,
                  child: _buildTaskCard(TaskStatus.pending, length),
                );
              },
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTaskCard(TaskStatus taskStatus, int totalTask) {
    late Color color;
    late String title;
    late IconData icon;

    switch (taskStatus) {
      case TaskStatus.priority:
        color = ColorValues.priorityTask;
        title = context.l10n.priorityTask;
        icon = IconsaxPlusLinear.star;
        break;
      case TaskStatus.upcoming:
        color = ColorValues.upcomingTask;
        title = context.l10n.upcomingTask;
        icon = IconsaxPlusLinear.calendar_tick;
        break;
      case TaskStatus.overdue:
        color = ColorValues.overdueTask;
        title = context.l10n.overdueTask;
        icon = IconsaxPlusLinear.calendar_remove;
        break;
      case TaskStatus.pending:
        color = ColorValues.pendingTask;
        title = context.l10n.pendingTask;
        icon = IconsaxPlusLinear.alarm;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: Styles.smPadding,
        horizontal: Styles.lgPadding,
      ),
      decoration: BoxDecoration(
        color: color.withAlpha(5),
        borderRadius: BorderRadius.circular(Styles.mdRadius),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: Styles.xsSpacing,
        children: [
          CircleAvatar(
            radius: Styles.mdIcon,
            backgroundColor: color,
            child: Icon(
              icon,
              color: ColorValues.white,
              size: Styles.mdIcon,
            ),
          ),
          Text(
            title,
            style: context.textTheme.titleSmall?.copyWith(
              color: ColorValues.base90,
            ),
          ),
          Text(
            '$totalTask ${context.l10n.task}',
            style: context.textTheme.displaySmall,
          ),
        ],
      ),
    );
  }
}
