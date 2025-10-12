import 'dart:async';

import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:siajad_mobile/core/async_value.dart';
import 'package:siajad_mobile/core/db_helper.dart';
import 'package:siajad_mobile/core/styles.dart';
import 'package:siajad_mobile/features/focus/presentation/cubit/focus_cubit.dart';
import 'package:siajad_mobile/features/focus/presentation/widgets/focus_chart.dart';
import 'package:siajad_mobile/features/task/data/task/task_model.dart';
import 'package:siajad_mobile/features/task/presentation/cubit/task_cubit.dart';
import 'package:siajad_mobile/features/task/presentation/widgets/upcoming_tasks.dart';
import 'package:siajad_mobile/l10n/l10n.dart';
import 'package:siajad_mobile/routes/router.dart';
import 'package:siajad_mobile/util/extensions.dart';
import 'package:siajad_mobile/widgets/custom_button.dart';
import 'package:skeletonizer/skeletonizer.dart';

@RoutePage()
class FocusPage extends StatefulWidget {
  const FocusPage({super.key});

  @override
  State<FocusPage> createState() => _FocusPageState();
}

class _FocusPageState extends State<FocusPage> {
  late final FocusCubit _cubit = context.read<FocusCubit>();

  @override
  void initState() {
    _cubit.getCurrentSessions();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.focus),
        actions: [
          GestureDetector(
            onTap: () async {
              final res = await context.router.push(const SettingsFocusRoute());
              if (res is String) {
                context.showSnackBar(message: res);
              }
            },
            child: const Icon(
              Icons.settings_outlined,
              size: Styles.mdIcon,
            ),
          ),
          const SizedBox(width: Styles.xlPadding),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          unawaited(_cubit.getCurrentSessions());
          unawaited(context.read<TaskCubit>().getMyUpcomingTomorrowTasks());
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
                BlocBuilder<FocusCubit, FocusState>(
                  buildWhen: (prev, curr) =>
                      prev.calendarType != curr.calendarType,
                  builder: (context, state) {
                    return _buildTabBar();
                  },
                ),
                const SizedBox(height: Styles.xlSpacing),
                const FocusChart(),
                const SizedBox(height: Styles.xlSpacing),
                BlocBuilder<TaskCubit, TaskState>(
                  buildWhen: (prev, curr) =>
                      prev.pendingTasks != curr.pendingTasks,
                  builder: (context, state) {
                    var isLoading = true;
                    final tasks = state.upcomingTomorrowTasks.maybeMap(
                      orElse: () {
                        isLoading = true;
                        return [generateDummyTask()];
                      },
                      data: (s) {
                        isLoading = false;
                        return s.data;
                      },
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
                  buttonText: 'Go to Timer',
                  minHeight: 48,
                  onPressed: () {
                    context.router.push(const TimerRoute());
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
    final isSelected = (index == 0 && calendarType == CalendarType.day) ||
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
}
