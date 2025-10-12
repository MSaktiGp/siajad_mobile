import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:siajad_mobile/core/color_values.dart';
import 'package:siajad_mobile/core/shared_code.dart';
import 'package:siajad_mobile/core/styles.dart';
import 'package:siajad_mobile/features/task/data/task/task_model.dart';
import 'package:siajad_mobile/routes/router.dart';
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
      child: GestureDetector(
        onTap: () async {
          final res = await AutoRouter.of(context).push(AddTasksRoute(task: widget.task));
          if (res is String) {
            context.showSnackBar(message: res);
          }
        },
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
                  child: Row(
                    children: [
                      Expanded(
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
                                    borderRadius: BorderRadius.circular(Styles.xsRadius),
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
                                    borderRadius: BorderRadius.circular(Styles.xsRadius),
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
                              widget.task.subject,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: context.textTheme.titleLarge?.copyWith(
                                color: ColorValues.primary50,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                            widget.task.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: context.textTheme.labelLarge?.copyWith(
                              color: ColorValues.base90,
                            ),
                          ),
                          ],
                        ),
                      ),
                      SizedBox(
                        width: 60,
                        height: 60,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            SizedBox(
                              width: 48,
                              height: 48,
                              child: CircularProgressIndicator(
                                value: widget.task.progress / 100,
                                strokeWidth: 8,
                                strokeCap: StrokeCap.round,
                                backgroundColor: ColorValues.base50,
                                valueColor: const AlwaysStoppedAnimation<Color>(
                                  ColorValues.primary70,
                                ),
                              ),
                            ),
                            Text(
                              '${widget.task.progress}%',
                              style: context.textTheme.titleSmall?.copyWith(
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
