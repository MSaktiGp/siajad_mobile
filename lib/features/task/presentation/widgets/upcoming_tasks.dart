import 'package:flutter/material.dart';
import 'package:siajad_mobile/core/color_values.dart';
import 'package:siajad_mobile/core/styles.dart';
import 'package:siajad_mobile/features/task/data/task/task_model.dart';
import 'package:siajad_mobile/features/task/presentation/widgets/task_card.dart';
import 'package:siajad_mobile/l10n/l10n.dart';
import 'package:siajad_mobile/util/extensions.dart';

class UpcomingTasks extends StatefulWidget {
  const UpcomingTasks({
    required this.sectionTitle,
    required this.tasks,
    super.key,
  });

  final String sectionTitle;
  final List<TaskModel> tasks;

  @override
  State<UpcomingTasks> createState() => _UpcomingTasksState();
}

class _UpcomingTasksState extends State<UpcomingTasks> {
  @override
  Widget build(BuildContext context) {
    // Open tasks = progress < 100
    final openTasks = widget.tasks
        .where((task) => task.progress < 100)
        .toList()
        .length;

    return Column(
      spacing: Styles.xlSpacing,
      children: [
        Row(
          spacing: Styles.xsSpacing,
          children: [
            const CircleAvatar(
              radius: 4,
              backgroundColor: ColorValues.info80,
            ),
            Text(
              widget.sectionTitle,
              style: context.textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
            const Spacer(),
            Text(
              '$openTasks ${context.l10n.openTasks.toLowerCase()}',
              style: context.textTheme.bodySmall?.copyWith(
                color: ColorValues.base70,
              ),
            ),
          ],
        ),
        if (widget.tasks.isEmpty)
          Text(context.l10n.noDataAvailable)
        else
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: widget.tasks.length,
            separatorBuilder: (context, index) =>
                const SizedBox(height: Styles.xxsSpacing),
            itemBuilder: (context, index) {
              return TaskCard(task: widget.tasks[index]);
            },
          ),
      ],
    );
  }
}
