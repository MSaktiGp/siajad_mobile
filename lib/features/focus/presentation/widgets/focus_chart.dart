import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:siajad_mobile/core/async_value.dart';
import 'package:siajad_mobile/core/color_values.dart';
import 'package:siajad_mobile/core/db_helper.dart';
import 'package:siajad_mobile/core/styles.dart';
import 'package:siajad_mobile/features/focus/presentation/cubit/focus_cubit.dart';
import 'package:siajad_mobile/util/extensions.dart';
import 'package:syncfusion_flutter_charts/charts.dart';


class FocusChart extends StatelessWidget {
  const FocusChart({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FocusCubit, FocusState>(
      buildWhen: (prev, curr) => prev.currentSessions != curr.currentSessions,
      builder: (context, state) {
        var chartData = <ChartData>[];
        final calendarType = state.calendarType.maybeMap(
          orElse: () => CalendarType.week,
          data: (s) => s.data,
        );
        state.currentSessions.maybeMap(
          orElse: () => null,
          data: (s) {
            chartData = s.data
                .map((e) => ChartData(e.date, e.focusedSeconds / 3600))
                .toList();
          },
        );

        if (chartData.isEmpty) {
          return const SizedBox(); // nothing to show
        }

        // Determine first date
        final firstDate = chartData.first.date;

        // Determine visible range based on calendar type
        final visibleMin = firstDate;
        DateTime visibleMax;
        switch (calendarType) {
          case CalendarType.day:
            visibleMax = firstDate.add(const Duration(days: 6)); // 1 week
            break;
          case CalendarType.week:
            visibleMax = firstDate.add(const Duration(days: 30)); // ~1 month
            break;
          case CalendarType.month:
            visibleMax = DateTime(firstDate.year + 1, firstDate.month, firstDate.day); // 1 year
            break;
        }

        return Container(
          padding: const EdgeInsets.symmetric(
              vertical: Styles.xlPadding, horizontal: Styles.mdPadding),
          decoration: BoxDecoration(
              color: ColorValues.white,
              borderRadius: BorderRadius.circular(Styles.mdRadius),
              boxShadow: [
                BoxShadow(
                  color: ColorValues.primary50.withAlpha(15),
                  blurRadius: 10,
                  offset: const Offset(4, 4),
                )
              ]
          ),
          child: SfCartesianChart(
            plotAreaBorderWidth: 0,
            primaryXAxis: DateTimeAxis(
              minimum: visibleMin,
              maximum: visibleMax,
              dateFormat: DateFormat('dd/MM'),
              intervalType: DateTimeIntervalType.days,
              interval: 1,
              labelRotation: -12,
              majorGridLines: const MajorGridLines(width: 0),
              axisLine: const AxisLine(width: 0),
              majorTickLines: const MajorTickLines(size: 0),
              labelStyle: context.textTheme.labelLarge?.copyWith(
                color: ColorValues.base70,
              ),
            ),
            primaryYAxis: NumericAxis(
              minimum: 0,
              maximum: 10,
              interval: 1.5,
              majorGridLines: MajorGridLines(
                width: 1,
                color: ColorValues.black.withAlpha(5),
              ),
              axisLine: const AxisLine(width: 0),
              majorTickLines: const MajorTickLines(size: 0),
              axisLabelFormatter: (AxisLabelRenderDetails args) {
                final hours = args.value.toInt();
                final minutes = ((args.value - hours) * 60).toInt();
                return ChartAxisLabel(
                  '${hours}h${minutes.toString().padLeft(2, '0')}m',
                  context.textTheme.labelLarge?.copyWith(
                    color: ColorValues.base70,
                  ),
                );
              },
            ),
            series: [
              LineSeries<ChartData, DateTime>(
                dataSource: chartData,
                xValueMapper: (ChartData data, _) => data.date,
                yValueMapper: (ChartData data, _) => data.value,
                color: ColorValues.primary70,
                width: 3,
              ),
            ],
          ),
        );
      },
    );
  }
}

class ChartData {
  ChartData(this.date, this.value);

  final DateTime date;
  final double value;
}