import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart' as charts;
import 'package:syncfusion_flutter_gauges/gauges.dart' as gauges;

class WeeklyScreen extends StatefulWidget {
  const WeeklyScreen({super.key});

  @override
  State<WeeklyScreen> createState() => _WeeklyScreenState();
}

class _WeeklyScreenState extends State<WeeklyScreen> {
  final List<OxygenData> weeklyOxygen = [
    OxygenData('Mon', 95),
    OxygenData('Tue', 96),
    OxygenData('Wed', 94),
    OxygenData('Thu', 97),
    OxygenData('Fri', 95),
    OxygenData('Sat', 96),
    OxygenData('Sun', 95),
  ];

  final Color chartBgColor = const Color(0xFF010618);

  double get weeklyAverage {
    double total = weeklyOxygen.fold(0, (sum, item) => sum + item.level);
    return total / weeklyOxygen.length;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: chartBgColor,

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildLineChart(),
            const SizedBox(height: 24),
            _buildBarChart(),
            const SizedBox(height: 24),
            _buildRadialGauge(),
          ],
        ),
      ),
    );
  }

  Widget _buildLineChart() {
    return charts.SfCartesianChart(
      title: charts.ChartTitle(
        text: 'Oxygen Levels This Week',
        textStyle: const TextStyle(color: Colors.white),
      ),
      backgroundColor: chartBgColor,
      primaryXAxis: charts.CategoryAxis(
        labelStyle: const TextStyle(color: Colors.white),
        axisLine: const charts.AxisLine(color: Colors.white),
      ),
      primaryYAxis: charts.NumericAxis(
        labelStyle: const TextStyle(color: Colors.white),
        axisLine: const charts.AxisLine(color: Colors.white),
        majorGridLines: const charts.MajorGridLines(color: Colors.white24),
      ),
      series: <charts.CartesianSeries>[
        charts.LineSeries<OxygenData, String>(
          dataSource: weeklyOxygen,
          xValueMapper: (OxygenData data, _) => data.time,
          yValueMapper: (OxygenData data, _) => data.level,
          color: Colors.cyanAccent,
          markerSettings: const charts.MarkerSettings(isVisible: true),
          dataLabelSettings: const charts.DataLabelSettings(
            isVisible: true,
            textStyle: TextStyle(color: Colors.white),
          ),
        ),
      ],
    );
  }

  Widget _buildBarChart() {
    return charts.SfCartesianChart(
      title: charts.ChartTitle(
        text: 'Daily Oxygen Comparison',
        textStyle: const TextStyle(color: Colors.white),
      ),
      backgroundColor: chartBgColor,
      primaryXAxis: charts.CategoryAxis(
        labelStyle: const TextStyle(color: Colors.white),
        axisLine: const charts.AxisLine(color: Colors.white),
      ),
      primaryYAxis: charts.NumericAxis(
        labelStyle: const TextStyle(color: Colors.white),
        axisLine: const charts.AxisLine(color: Colors.white),
        majorGridLines: const charts.MajorGridLines(color: Colors.white24),
      ),
      series: <charts.CartesianSeries>[
        charts.ColumnSeries<OxygenData, String>(
          dataSource: weeklyOxygen,
          xValueMapper: (OxygenData data, _) => data.time,
          yValueMapper: (OxygenData data, _) => data.level,
          color: Colors.tealAccent,
          dataLabelSettings: const charts.DataLabelSettings(
            isVisible: true,
            textStyle: TextStyle(color: Colors.white),
          ),
        ),
      ],
    );
  }

  Widget _buildRadialGauge() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: chartBgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: gauges.SfRadialGauge(
        title: gauges.GaugeTitle(
          text: 'Weekly Avg Oxygen Saturation',
          textStyle: const TextStyle(
            fontSize: 18.0,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        axes: <gauges.RadialAxis>[
          gauges.RadialAxis(
            minimum: 85,
            maximum: 100,
            showTicks: false,
            showLabels: false,
            axisLineStyle: const gauges.AxisLineStyle(
              thickness: 0.15,
              cornerStyle: gauges.CornerStyle.bothCurve,
              color: Colors.white24,
              thicknessUnit: gauges.GaugeSizeUnit.factor,
            ),
            ranges: <gauges.GaugeRange>[
              gauges.GaugeRange(
                startValue: 85,
                endValue: 90,
                color: Colors.red,
                startWidth: 10,
                endWidth: 10,
              ),
              gauges.GaugeRange(
                startValue: 90,
                endValue: 95,
                color: Colors.orange,
                startWidth: 10,
                endWidth: 10,
              ),
              gauges.GaugeRange(
                startValue: 95,
                endValue: 100,
                color: Colors.green,
                startWidth: 10,
                endWidth: 10,
              ),
            ],
            pointers: <gauges.GaugePointer>[
              gauges.NeedlePointer(value: weeklyAverage),
            ],
            annotations: <gauges.GaugeAnnotation>[
              gauges.GaugeAnnotation(
                widget: Text(
                  '${weeklyAverage.toStringAsFixed(1)}%',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                angle: 90,
                positionFactor: 0.5,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class OxygenData {
  final String time;
  final double level;

  OxygenData(this.time, this.level);
}
