import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:siajad_mobile/core/color_values.dart';
import 'package:siajad_mobile/core/styles.dart';
import 'package:siajad_mobile/l10n/l10n.dart';
import 'package:siajad_mobile/util/extensions.dart';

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
            _buildTaskCard(TaskStatus.priority, 9, 20),
            _buildTaskCard(TaskStatus.upcoming, 3, 15),
            _buildTaskCard(TaskStatus.overdue, 1, 20),
            _buildTaskCard(TaskStatus.pending, 2, 6),
          ],
        ),
      ],
    );
  }

  Widget _buildTaskCard(TaskStatus taskStatus, int completedTask, int totalTask) {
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
            '$completedTask/$totalTask ${context.l10n.task}',
            style: context.textTheme.displaySmall,
          ),
        ],
      ),
    );
  }
}
