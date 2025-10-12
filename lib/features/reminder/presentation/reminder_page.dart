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
import 'package:siajad_mobile/features/reminder/data/schedule/schedule_model.dart';
import 'package:siajad_mobile/features/reminder/presentation/cubit/reminder_cubit.dart';
import 'package:siajad_mobile/features/reminder/presentation/widgets/course_schedule.dart';
import 'package:siajad_mobile/l10n/l10n.dart';
import 'package:siajad_mobile/routes/router.dart';
import 'package:siajad_mobile/util/extensions.dart';
import 'package:siajad_mobile/util/logger.dart';
import 'package:siajad_mobile/widgets/custom_button.dart';
import 'package:skeletonizer/skeletonizer.dart';

@RoutePage()
class ReminderPage extends StatefulWidget {
  const ReminderPage({super.key});

  @override
  State<ReminderPage> createState() => _ReminderPageState();
}

class _ReminderPageState extends State<ReminderPage> {
  late final ReminderCubit _cubit = context.read<ReminderCubit>();
  DateTime _currentMonth = DateTime.now();

  @override
  void initState() {
    _cubit.getReminders();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.reminder),
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          unawaited(_cubit.getReminders());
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
                BlocBuilder<ReminderCubit, ReminderState>(
                  buildWhen: (prev, curr) =>
                  prev.calendarType != curr.calendarType,
                  builder: (context, state) {
                    return _buildTabBar();
                  },
                ),
                const SizedBox(height: Styles.xlSpacing),
                _buildCalendar(),
                const SizedBox(height: Styles.xlSpacing),
                BlocBuilder<ReminderCubit, ReminderState>(
                  bloc: _cubit,
                  buildWhen: (prev, curr) =>
                  prev.reminders !=
                      curr.reminders,
                  builder: (context, state) {
                    var isLoading = true;
                    final schedules = state.reminders.maybeMap(
                      orElse: () {
                        isLoading = true;
                        return [generateDummySchedule()];
                      },
                      data: (s) {
                        isLoading = false;
                        return s.data;
                      },
                    );

                    return Skeletonizer(
                      enabled: isLoading,
                      child: CourseSchedule(
                        sectionTitle: context.l10n.schedule,
                        schedules: schedules,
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
                  buttonText: context.l10n.addReminder,
                  minHeight: 48,
                  onPressed: () async {
                    final res = await context.router.push(
                      const AddReminderRoute(),
                    );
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
            _cubit.getReminders(calendarType: calendarType);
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
            _cubit.getReminders(calendarType: calendarType);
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
            .read<ReminderCubit>()
            .state
            .reminders
            .maybeMap(orElse: () => <ScheduleModel>[], data: (s) => s.data);
        final hasTask = pendingTasks.any(
              (task) =>
          task.startAt.day == date.day &&
              task.startAt.month == date.month &&
              task.startAt.year == date.year,
        );
        final selectedDate = context.read<ReminderCubit>().selectedDate;
        final isSelected =
            date.day == selectedDate.day &&
                date.month == selectedDate.month &&
                date.year == selectedDate.year;

        return Expanded(
          child: GestureDetector(
            onTap: () {
              logger.d('Selected date: $date');
              setState(() {
                _cubit.selectedDate = date;
              });
              _cubit.getReminders();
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
