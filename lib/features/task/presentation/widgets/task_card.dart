import 'package:flutter/material.dart';
import 'package:siajad_mobile/core/color_values.dart';
import 'package:siajad_mobile/core/shared_code.dart';
import 'package:siajad_mobile/core/styles.dart';
import 'package:siajad_mobile/features/task/data/task_model.dart';
import 'package:siajad_mobile/util/extensions.dart';

class TaskCard extends StatefulWidget {
  const TaskCard({required this.task, super.key});

  final TaskModel task;

  @override
  State<TaskCard> createState() => _TaskCardState();
}

class _TaskCardState extends State<TaskCard> {
  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(Styles.xsPadding),
            decoration: const BoxDecoration(
              color: ColorValues.primary50,
              border: Border(
                right: BorderSide(color: ColorValues.border),
                bottom: BorderSide(color: ColorValues.border),
              ),
            ),
            child: RotatedBox(
              quarterTurns: 1,
              child: Center(
                child: Text(
                  SharedCode.toEEdMMM(widget.task.dueDate),
                  style: context.textTheme.labelLarge?.copyWith(
                    color: ColorValues.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: Container(
              padding: const EdgeInsets.fromLTRB(Styles.smPadding, Styles.smPadding, 0, Styles.smPadding),
              decoration: const BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: ColorValues.primary50),
                )
              ),
              child: Container(
                padding: const EdgeInsets.all(Styles.smPadding),
                decoration: BoxDecoration(
                  color: ColorValues.primary50.withAlpha(8),
                  border: const Border(
                    left: BorderSide(color: ColorValues.primary50, width: 3),
                  )
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  spacing: Styles.xsSpacing,
                  children: [
                    Row(
                      spacing: Styles.xxsSpacing,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(vertical: Styles.xxsPadding, horizontal: Styles.xsPadding),
                          decoration: BoxDecoration(
                            color: ColorValues.success20,
                            borderRadius: BorderRadius.circular(Styles.smRadius),
                          ),
                          child: Text(
                            widget.task.category,
                            style: context.textTheme.labelLarge?.copyWith(
                              color: ColorValues.success100,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(vertical: Styles.xxsPadding, horizontal: Styles.xsPadding),
                          decoration: BoxDecoration(
                            color: ColorValues.danger20,
                            borderRadius: BorderRadius.circular(Styles.smRadius),
                          ),
                          child: Text(
                            widget.task.priority,
                            style: context.textTheme.labelLarge?.copyWith(
                              color: ColorValues.danger100,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      widget.task.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.titleLarge?.copyWith(
                        color: ColorValues.primary50,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (widget.task.desc != null) Text(
                      widget.task.desc!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.labelLarge?.copyWith(
                        color: ColorValues.base90,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
