import 'package:flutter/material.dart';
import 'package:siajad_mobile/core/color_values.dart';
import 'package:siajad_mobile/core/styles.dart';
import 'package:siajad_mobile/features/reminder/data/schedule/schedule_model.dart';
import 'package:siajad_mobile/features/reminder/presentation/widgets/schedule_item.dart';
import 'package:siajad_mobile/l10n/l10n.dart';
import 'package:siajad_mobile/util/extensions.dart';

class CourseSchedule extends StatefulWidget {
  const CourseSchedule({super.key, required this.sectionTitle, required this.scheduleLength});

  final String sectionTitle;
  final int scheduleLength;

  @override
  State<CourseSchedule> createState() => _CourseScheduleState();
}

class _CourseScheduleState extends State<CourseSchedule> {
  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: Styles.smSpacing,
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
              '${widget.scheduleLength} ${context.l10n.openTasks.toLowerCase()}',
              style: context.textTheme.bodySmall?.copyWith(
                color: ColorValues.base70,
              ),
            ),
          ],
        ),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: widget.scheduleLength,
          itemBuilder: (context, index) {
            return ScheduleItem(
              schedule: generateDummySchedule(),
              isHighlighted: index == 0,
            );
          },
        ),
      ],
    );
  }
}
