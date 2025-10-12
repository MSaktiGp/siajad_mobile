import 'package:flutter/material.dart';
import 'package:siajad_mobile/core/color_values.dart';
import 'package:siajad_mobile/core/styles.dart';
import 'package:siajad_mobile/features/reminder/data/schedule/schedule_model.dart';
import 'package:siajad_mobile/features/reminder/presentation/widgets/schedule_item.dart';
import 'package:siajad_mobile/l10n/l10n.dart';
import 'package:siajad_mobile/util/extensions.dart';

class CourseSchedule extends StatefulWidget {
  const CourseSchedule({
    required this.sectionTitle,
    required this.schedules,
    super.key,
  });

  final String sectionTitle;
  final List<ScheduleModel> schedules;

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
              '${widget.schedules.length} ${context.l10n.schedules.toLowerCase()}',
              style: context.textTheme.bodySmall?.copyWith(
                color: ColorValues.base70,
              ),
            ),
          ],
        ),
        if (widget.schedules.isEmpty)
          Text(context.l10n.noDataAvailable)
        else
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: widget.schedules.length,
            itemBuilder: (context, index) {
              return ScheduleItem(
                schedule: widget.schedules[index],
                isHighlighted: index == 0,
              );
            },
          ),
      ],
    );
  }
}
