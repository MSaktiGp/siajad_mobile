import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:siajad_mobile/core/color_values.dart';
import 'package:siajad_mobile/core/styles.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class FocusChart extends StatelessWidget {
  const FocusChart({super.key});

  @override
  Widget build(BuildContext context) {
    final List<ChartData> chartData = [
      ChartData(DateTime(2025, 3, 4), 2.5),
      ChartData(DateTime(2025, 3, 5), 4.0),
      ChartData(DateTime(2025, 3, 6), 6.5),
      ChartData(DateTime(2025, 3, 7), 4.5),
      ChartData(DateTime(2025, 3, 8), 3.5),
      ChartData(DateTime(2025, 3, 9), 5.25),
      ChartData(DateTime(2025, 3, 10), 4.5),
    ];

    return Container(
      padding: const EdgeInsets.symmetric(vertical: Styles.xlPadding, horizontal: Styles.mdPadding),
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
          dateFormat: DateFormat('dd/MM'),
          intervalType: DateTimeIntervalType.days,
          interval: 1,
          majorGridLines: const MajorGridLines(width: 0),
          axisLine: const AxisLine(width: 0),
          majorTickLines: const MajorTickLines(size: 0),
          labelStyle: const TextStyle(
            color: Color(0xFF9E9E9E),
            fontSize: 12,
          ),
        ),
        primaryYAxis: NumericAxis(
          minimum: 0,
          maximum: 10,
          interval: 1.5,
          majorGridLines: const MajorGridLines(
            width: 1,
            color: Color(0xFFF5F5F5),
          ),
          axisLine: const AxisLine(width: 0),
          majorTickLines: const MajorTickLines(size: 0),
          labelFormat: '{value}h{value}m',
          labelStyle: const TextStyle(
            color: Color(0xFF9E9E9E),
            fontSize: 12,
          ),
          axisLabelFormatter: (AxisLabelRenderDetails args) {
            int hours = args.value.toInt();
            int minutes = ((args.value - hours) * 60).toInt();
            return ChartAxisLabel(
              '${hours}h${minutes.toString().padLeft(2, '0')}m',
              const TextStyle(color: Color(0xFF9E9E9E), fontSize: 12),
            );
          },
        ),
        series: [
          AreaSeries<ChartData, DateTime>(
            dataSource: [
              ChartData(DateTime(2025, 3, 5, 12), 0),
              ChartData(DateTime(2025, 3, 5, 12), 10),
              ChartData(DateTime(2025, 3, 6, 12), 10),
              ChartData(DateTime(2025, 3, 6, 12), 0),
            ],
            xValueMapper: (ChartData data, _) => data.date,
            yValueMapper: (ChartData data, _) => data.value,
            color: const Color(0xFFD6E9F0),
            borderWidth: 0,
          ),
          // Line series
          LineSeries<ChartData, DateTime>(
            dataSource: chartData,
            xValueMapper: (ChartData data, _) => data.date,
            yValueMapper: (ChartData data, _) => data.value,
            color: const Color(0xFF1A5F7A),
            width: 3,
            markerSettings: const MarkerSettings(
              isVisible: true,
              shape: DataMarkerType.circle,
              color: Colors.white,
              borderColor: Color(0xFF1A5F7A),
              borderWidth: 3,
              width: 12,
              height: 12,
            ),
            dataLabelSettings: const DataLabelSettings(
              isVisible: false,
            ),
          ),
        ],
      ),
    );
  }
}

class ChartData {
  ChartData(this.date, this.value);
  final DateTime date;
  final double value;
}