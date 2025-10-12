import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:siajad_mobile/core/color_values.dart';
import 'package:siajad_mobile/core/styles.dart';
import 'package:siajad_mobile/l10n/l10n.dart';
import 'package:siajad_mobile/util/extensions.dart';

class TaskOverview extends StatefulWidget {
  const TaskOverview({super.key});

  @override
  State<TaskOverview> createState() => _TaskOverviewState();
}

class _TaskOverviewState extends State<TaskOverview> {
  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: Styles.mdSpacing,
      mainAxisSpacing: Styles.mdSpacing,
      childAspectRatio: 1.1,
      children: [
        _buildTaskCard(true, context.l10n.taskCompleted, '0/4 ${context.l10n.task}'),
        _buildTaskCard(false, context.l10n.taskCompleted, TimeOfDay.now().toFormattedString(hasHM: true)),
      ],
    );
  }

  Widget _buildTaskCard(bool isTask, String title, String value) {
    Color color = isTask ? ColorValues.priorityTask : ColorValues.upcomingTask;
    IconData icon = isTask ? IconsaxPlusLinear.star : IconsaxPlusLinear.calendar_tick;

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
            value,
            style: context.textTheme.displaySmall,
          ),
        ],
      ),
    );
  }
}
