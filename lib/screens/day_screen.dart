import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';

class DayScreen extends StatefulWidget {
  const DayScreen({super.key});

  @override
  State<DayScreen> createState() => _DayScreenState();
}

class _DayScreenState extends State<DayScreen> {
  List<OxygenData> oxygenLevels = [
    OxygenData('6 AM', 96),
    OxygenData('9 AM', 95),
    OxygenData('12 PM', 97),
    OxygenData('3 PM', 94),
    OxygenData('6 PM', 96),
    OxygenData('9 PM', 95),
  ];

  final Color chartBgColor = const Color(0xFF010618);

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
    return SfCartesianChart(
      title: ChartTitle(
        text: 'Oxygen Level Throughout the Day',
        textStyle: const TextStyle(color: Colors.white),
      ),
      backgroundColor: chartBgColor,
      primaryXAxis: CategoryAxis(
        labelStyle: const TextStyle(color: Colors.white),
        axisLine: const AxisLine(color: Colors.white),
      ),
      primaryYAxis: NumericAxis(
        labelStyle: const TextStyle(color: Colors.white),
        axisLine: const AxisLine(color: Colors.white),
        majorGridLines: const MajorGridLines(color: Colors.white24),
      ),
      series: <CartesianSeries>[
        LineSeries<OxygenData, String>(
          dataSource: oxygenLevels,
          xValueMapper: (OxygenData data, _) => data.time,
          yValueMapper: (OxygenData data, _) => data.level,
          color: Colors.blueAccent,
          markerSettings: const MarkerSettings(isVisible: true),
          dataLabelSettings: const DataLabelSettings(
            isVisible: true,
            textStyle: TextStyle(color: Colors.white),
          ),
        ),
      ],
    );
  }

  Widget _buildBarChart() {
    return SfCartesianChart(
      title: ChartTitle(
        text: 'Oxygen Level Comparison',
        textStyle: const TextStyle(color: Colors.white),
      ),
      backgroundColor: chartBgColor,
      primaryXAxis: CategoryAxis(
        labelStyle: const TextStyle(color: Colors.white),
        axisLine: const AxisLine(color: Colors.white),
      ),
      primaryYAxis: NumericAxis(
        labelStyle: const TextStyle(color: Colors.white),
        axisLine: const AxisLine(color: Colors.white),
        majorGridLines: const MajorGridLines(color: Colors.white24),
      ),
      series: <CartesianSeries>[
        ColumnSeries<OxygenData, String>(
          dataSource: oxygenLevels,
          xValueMapper: (OxygenData data, _) => data.time,
          yValueMapper: (OxygenData data, _) => data.level,
          color: Colors.greenAccent,
          dataLabelSettings: const DataLabelSettings(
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
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: SfRadialGauge(
        title: const GaugeTitle(
          text: 'Current Oxygen Saturation',
          textStyle: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
        ),
        axes: <RadialAxis>[
          RadialAxis(
            minimum: 85,
            maximum: 100,
            ranges: <GaugeRange>[
              GaugeRange(startValue: 85, endValue: 90, color: Colors.red),
              GaugeRange(startValue: 90, endValue: 95, color: Colors.orange),
              GaugeRange(startValue: 95, endValue: 100, color: Colors.green),
            ],
            pointers: const <GaugePointer>[NeedlePointer(value: 96)],
            annotations: const <GaugeAnnotation>[
              GaugeAnnotation(
                widget: Text(
                  '96%',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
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
