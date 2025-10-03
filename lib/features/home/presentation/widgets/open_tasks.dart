import 'package:flutter/material.dart';
import 'package:siajad_mobile/core/color_values.dart';
import 'package:siajad_mobile/core/styles.dart';
import 'package:siajad_mobile/features/task/data/task_model.dart';
import 'package:siajad_mobile/features/task/presentation/widgets/task_card.dart';
import 'package:siajad_mobile/l10n/l10n.dart';
import 'package:siajad_mobile/util/extensions.dart';

class OpenTasks extends StatefulWidget {
  const OpenTasks({super.key});

  @override
  State<OpenTasks> createState() => _UpcomingTasksState();
}

class _UpcomingTasksState extends State<OpenTasks> {
  final int _dummyLength = 3;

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
              context.l10n.upcomingTomorrow,
              style: context.textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
            const Spacer(),
            Text(
              '$_dummyLength ${context.l10n.openTasks.toLowerCase()}',
              style: context.textTheme.bodySmall?.copyWith(
                color: ColorValues.base70,
              ),
            ),
          ],
        ),
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _dummyLength,
          separatorBuilder: (context, index) => const SizedBox(height: Styles.xxsSpacing),
          itemBuilder: (context, index) {
            return TaskCard(task: generateDummyTask());
          },
        ),
      ],
    );
  }
}
