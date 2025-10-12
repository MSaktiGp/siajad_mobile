import 'dart:async';

import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:siajad_mobile/core/async_value.dart';
import 'package:siajad_mobile/core/color_values.dart';
import 'package:siajad_mobile/core/db_helper.dart';
import 'package:siajad_mobile/core/shared_code.dart';
import 'package:siajad_mobile/core/styles.dart';
import 'package:siajad_mobile/features/task/data/task/task_model.dart';
import 'package:siajad_mobile/features/task/presentation/cubit/task_cubit.dart';
import 'package:siajad_mobile/features/task/presentation/widgets/upcoming_tasks.dart';
import 'package:siajad_mobile/l10n/l10n.dart';
import 'package:siajad_mobile/routes/router.dart';
import 'package:siajad_mobile/util/extensions.dart';
import 'package:siajad_mobile/util/logger.dart';
import 'package:siajad_mobile/widgets/custom_button.dart';
import 'package:skeletonizer/skeletonizer.dart';

@RoutePage()
class CalendarPage extends StatefulWidget {
  const CalendarPage({super.key});

  @override
  State<CalendarPage> createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  DateTime _currentMonth = DateTime.now();
  late final TaskCubit _cubit = context.read<TaskCubit>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.calendar),
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          unawaited(context.read<TaskCubit>().getMyCurrentTasks());
        },
        child: Stack(
          children: [
            ListView(
              padding: const EdgeInsets.fromLTRB(
                Styles.xlPadding,
                Styles.smPadding,
                Styles.xlPadding,
                Styles.xlPadding,
              ),
              children: [
                BlocBuilder<TaskCubit, TaskState>(
                  buildWhen: (prev, curr) =>
                      prev.calendarType != curr.calendarType,
                  builder: (context, state) {
                    return _buildTabBar();
                  },
                ),
                const SizedBox(height: Styles.xlSpacing),
                _buildCalendar(),
                const SizedBox(height: Styles.xlSpacing),
                BlocBuilder<TaskCubit, TaskState>(
                  buildWhen: (prev, curr) =>
                      prev.currentTasks != curr.currentTasks,
                  builder: (context, state) {
                    var isLoading = true;
                    final tasks = state.currentTasks.maybeMap(
                      orElse: () {
                        isLoading = true;
                        return [generateDummyTask()];
                      },
                      data: (s) {
                        isLoading = false;
                        return s.data;
                      },
                    );

                    logger.d(
                      'Current Tasks: ${tasks.length}, isLoading: $isLoading',
                    );

                    return Skeletonizer(
                      enabled: isLoading,
                      child: UpcomingTasks(
                        sectionTitle: context.l10n.tasks,
                        tasks: tasks,
                      ),
                    );
                  },
                ),
                const SizedBox(height: Styles.xxxlSpacing),
              ],
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: Styles.smPadding,
                  horizontal: Styles.xlPadding,
                ),
                child: CustomButton(
                  buttonText: context.l10n.addTasks,
                  minHeight: 48,
                  onPressed: () async {
                    final res = await context.router.push(AddTasksRoute());
                    if (res is String) {
                      context.showSnackBar(message: res);
                    }
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF2B7A8C),
        borderRadius: BorderRadius.circular(Styles.mdRadius),
      ),
      padding: const EdgeInsets.all(Styles.xxsPadding),
      child: Row(
        children: [
          _buildTabItem(context.l10n.day, 0),
          _buildTabItem(context.l10n.week, 1),
          _buildTabItem(context.l10n.month, 2),
        ],
      ),
    );
  }

  Widget _buildTabItem(String title, int index) {
    final calendarType = _cubit.state.calendarType.maybeMap(
      orElse: () => CalendarType.week,
      data: (s) => s.data,
    );
    final isSelected =
        (index == 0 && calendarType == CalendarType.day) ||
        (index == 1 && calendarType == CalendarType.week) ||
        (index == 2 && calendarType == CalendarType.month);
    return Expanded(
      child: GestureDetector(
        onTap: () {
          if (index == 0) {
            _cubit.changeCalendarType(CalendarType.day);
          } else if (index == 1) {
            _cubit.changeCalendarType(CalendarType.week);
          } else if (index == 2) {
            _cubit.changeCalendarType(CalendarType.month);
          }
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: Styles.smPadding),
          decoration: BoxDecoration(
            color: isSelected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(Styles.smRadius),
          ),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: context.textTheme.titleLarge,
          ),
        ),
      ),
    );
  }

  Widget _buildCalendar() {
    return Column(
      children: [
        _buildCalendarHeader(),
        const SizedBox(height: Styles.mdSpacing),
        _buildWeekDays(),
        const SizedBox(height: Styles.lgSpacing),
        _buildWeekDates(),
      ],
    );
  }

  Widget _buildCalendarHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          icon: const Icon(Icons.chevron_left),
          onPressed: () {
            setState(() {
              _currentMonth = DateTime(
                _currentMonth.year,
                _currentMonth.month - 1,
              );
              _cubit.selectedDate = DateTime(
                _currentMonth.year,
                _currentMonth.month,
                _cubit.selectedDate.day,
              );
            });
            final calendarType = _cubit.state.calendarType.maybeMap(
              orElse: () => CalendarType.week,
              data: (s) => s.data,
            );
            _cubit.getMyCurrentTasks(
              calendarType: calendarType,
            );
          },
        ),
        Text(
          SharedCode.toMMMMyyyy(_currentMonth),
          style: context.textTheme.titleLarge?.copyWith(fontSize: 20),
        ),
        IconButton(
          icon: const Icon(Icons.chevron_right),
          onPressed: () {
            setState(() {
              _currentMonth = DateTime(
                _currentMonth.year,
                _currentMonth.month + 1,
              );
              _cubit.selectedDate = DateTime(
                _currentMonth.year,
                _currentMonth.month,
                _cubit.selectedDate.day,
              );
            });
            final calendarType = _cubit.state.calendarType.maybeMap(
              orElse: () => CalendarType.week,
              data: (s) => s.data,
            );
            _cubit.getMyCurrentTasks(
              calendarType: calendarType,
            );
          },
        ),
      ],
    );
  }

  Widget _buildWeekDays() {
    const weekDays = ['S', 'Today', 'T', 'W', 'T', 'F', 'S'];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: weekDays.map((day) {
        return Expanded(
          child: Text(
            day,
            textAlign: TextAlign.center,
            style: context.textTheme.bodySmall?.copyWith(
              color: ColorValues.black.withAlpha(50),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildWeekDates() {
    var now = DateTime.now();
    now = DateTime(now.year, _currentMonth.month, now.day);
    final startOfWeek = now.subtract(Duration(days: now.weekday % 7));

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: List.generate(7, (index) {
        final date = startOfWeek.add(Duration(days: index));
        // Pending tasks
        final pendingTasks = context
            .read<TaskCubit>()
            .state
            .pendingTasks
            .maybeMap(orElse: () => <TaskModel>[], data: (s) => s.data);
        final hasTask = pendingTasks.any(
          (task) =>
              task.dueDate.day == date.day &&
              task.dueDate.month == date.month &&
              task.dueDate.year == date.year,
        );
        final selectedDate = context.read<TaskCubit>().selectedDate;
        final isSelected =
            date.day == selectedDate.day &&
            date.month == selectedDate.month &&
            date.year == selectedDate.year;

        return Expanded(
          child: GestureDetector(
            onTap: () {
              setState(() {
                context.read<TaskCubit>().selectedDate = date;
              });
              context.read<TaskCubit>().getMyCurrentTasks();
            },
            child: Column(
              children: [
                Container(
                  margin: EdgeInsets.symmetric(
                    horizontal: isSelected ? 0 : Styles.smPadding,
                  ),
                  padding: const EdgeInsets.symmetric(
                    vertical: Styles.smPadding,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? ColorValues.primary50
                        : Colors.transparent,
                    shape: isSelected ? BoxShape.circle : BoxShape.rectangle,
                    border: !isSelected && hasTask
                        ? const Border(
                            bottom: BorderSide(color: ColorValues.primary50),
                          )
                        : null,
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    '${date.day}',
                    style: context.textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w500,
                      color: isSelected ? ColorValues.white : ColorValues.black,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
