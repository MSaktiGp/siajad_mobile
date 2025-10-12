import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import 'package:siajad_mobile/core/color_values.dart';
import 'package:siajad_mobile/core/shared_code.dart';
import 'package:siajad_mobile/core/styles.dart';
import 'package:siajad_mobile/features/reminder/data/schedule/schedule_model.dart';
import 'package:siajad_mobile/util/extensions.dart';

class ScheduleItem extends StatefulWidget {
  const ScheduleItem({
    required this.schedule,
    this.isHighlighted = false,
    super.key,
  });

  final ScheduleModel schedule;
  final bool isHighlighted;

  @override
  State<ScheduleItem> createState() => _ScheduleItemState();
}

class _ScheduleItemState extends State<ScheduleItem> {
  Color _backgroundColor = ColorValues.white;
  Color _contentColor = ColorValues.text50;

  @override
  void initState() {
    if (widget.isHighlighted) {
      _backgroundColor = ColorValues.primary70;
      _contentColor = ColorValues.white;
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: Styles.mdSpacing,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          spacing: Styles.xsSpacing,
          children: [
            Text(
              SharedCode.toHHmm(widget.schedule.startAt),
              style: context.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            if (widget.schedule.endAt != null)
              Text(
                SharedCode.toHHmm(widget.schedule.endAt!),
                style: context.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: ColorValues.base60,
                ),
              ),
          ],
        ),
        Expanded(
          child: Container(
            padding: const EdgeInsets.fromLTRB(
              Styles.mdPadding,
              Styles.smPadding,
              0,
              Styles.smPadding,
            ),
            decoration: const BoxDecoration(
              border: Border(
                left: BorderSide(
                  width: 2,
                  color: ColorValues.base40,
                ),
              ),
            ),
            child: Container(
              padding: const EdgeInsets.symmetric(
                vertical: Styles.xsPadding,
                horizontal: Styles.lgPadding,
              ),
              decoration: BoxDecoration(
                color: _backgroundColor,
                borderRadius: BorderRadius.circular(Styles.mdRadius),
                boxShadow: [
                  if (!widget.isHighlighted)
                    BoxShadow(
                      color: ColorValues.primary50.withAlpha(15),
                      blurRadius: 10,
                      offset: const Offset(4, 4),
                    ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.schedule.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: context.textTheme.titleSmall?.copyWith(
                      color: _contentColor,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: Styles.lgSpacing),
                  Row(
                    spacing: Styles.xsSpacing,
                    children: [
                      Icon(
                        IconsaxPlusLinear.location,
                        size: Styles.mdIcon,
                        color: _contentColor,
                      ),
                      Expanded(
                        child: Text(
                          widget.schedule.place,
                          style: context.textTheme.bodySmall?.copyWith(
                            color: _contentColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: Styles.xsSpacing),
                  Row(
                    spacing: Styles.xsSpacing,
                    children: [
                      CircleAvatar(
                        radius: 12,
                        backgroundColor: _contentColor,
                        child: Icon(
                          Icons.person,
                          size: 16,
                          color: _backgroundColor,
                        ),
                      ),
                      Expanded(
                        child: Text(
                          widget.schedule.lecturer,
                          style: context.textTheme.bodySmall?.copyWith(
                            color: _contentColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
