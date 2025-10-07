import 'package:flutter/material.dart';
import 'package:siajad_mobile/core/color_values.dart';
import 'package:siajad_mobile/core/styles.dart';
import 'package:siajad_mobile/features/task/data/task/task_model.dart';
import 'package:siajad_mobile/features/task/presentation/widgets/task_card.dart';
import 'package:siajad_mobile/l10n/l10n.dart';
import 'package:siajad_mobile/util/extensions.dart';

class UpcomingTasks extends StatefulWidget {
  const UpcomingTasks({super.key, required this.sectionTitle, required this.taskLength});

  final String sectionTitle;
  final int taskLength;

  @override
  State<UpcomingTasks> createState() => _UpcomingTasksState();
}

class _UpcomingTasksState extends State<UpcomingTasks> {
  @override
  Widget build(BuildContext context) {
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
              '${widget.taskLength} ${context.l10n.openTasks.toLowerCase()}',
              style: context.textTheme.bodySmall?.copyWith(
                color: ColorValues.base70,
              ),
            ),
          ],
        ),
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: widget.taskLength,
          separatorBuilder: (context, index) => const SizedBox(height: Styles.xxsSpacing),
          itemBuilder: (context, index) {
            return TaskCard(task: generateDummyTask());
          },
        ),
      ],
    );
  }
}
