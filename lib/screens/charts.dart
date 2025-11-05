import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class EnhancedRadialBarChartScreen extends StatefulWidget {
  const EnhancedRadialBarChartScreen({super.key});

  @override
  _EnhancedRadialBarChartScreenState createState() =>
      _EnhancedRadialBarChartScreenState();
}

class _EnhancedRadialBarChartScreenState
    extends State<EnhancedRadialBarChartScreen> {
  late List<ChartData> _chartData;

  @override
  void initState() {
    _chartData = getChartData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text('Radial Progress Chart'),
        backgroundColor: Colors.deepPurple,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SfCircularChart(
            legend: Legend(
              isVisible: true,
              position: LegendPosition.auto,
              overflowMode: LegendItemOverflowMode.wrap,
              toggleSeriesVisibility: true,
              textStyle: TextStyle(fontSize: 14),
              iconBorderColor: Colors.black45,
            ),
            tooltipBehavior: TooltipBehavior(enable: false),
            series: <RadialBarSeries<ChartData, String>>[
              RadialBarSeries<ChartData, String>(
                maximumValue: 100,
                gap: '10%',
                radius: '50%',
                cornerStyle: CornerStyle.bothCurve, // Rounded bars
                dataSource: _chartData,
                xValueMapper: (ChartData data, _) => data.category,
                yValueMapper: (ChartData data, _) => data.value,
                pointColorMapper: (ChartData data, _) => data.color,
                trackOpacity: 5,
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<ChartData> getChartData() {
    return [
      ChartData('Design', 100, Colors.yellow),
      ChartData('Development', 65, Colors.green),
      ChartData('Testing', 50, Colors.red),
    ];
  }
}

class ChartData {
  final String category;
  final double value;
  final Color color;

  ChartData(this.category, this.value, this.color);
}
// // import 'package:flutter/material.dart';
// // import 'package:syncfusion_flutter_charts/charts.dart';

// // class SimplePieChartScreen extends StatefulWidget {
// //   const SimplePieChartScreen({super.key});

// //   @override
// //   _SimplePieChartScreenState createState() => _SimplePieChartScreenState();
// // }

// // class _SimplePieChartScreenState extends State<SimplePieChartScreen> {
// //   late List<ChartData> _chartData;

// //   @override
// //   void initState() {
// //     _chartData = getChartData();
// //     super.initState();
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: Text('Simple Pie Chart'),
// //         backgroundColor: Colors.teal,
// //       ),
// //       body: Center(
// //         child: Padding(
// //           padding: const EdgeInsets.all(56.0),
// //           child: SfCircularChart(

// //             legend: Legend(
// //               isVisible: true,
// //               position: LegendPosition.bottom,
// //               overflowMode: LegendItemOverflowMode.wrap,
// //             ),
// //             tooltipBehavior: TooltipBehavior(enable: true),
// //             series: <PieSeries<ChartData, String>>[
// //               PieSeries<ChartData, String>(
// //                 dataSource: _chartData,
// //                 xValueMapper: (ChartData data, _) => data.category,
// //                 yValueMapper: (ChartData data, _) => data.value,
// //                 dataLabelMapper:
// //                     (ChartData data, _) => '${data.category} (${data.value}%)',
// //                 dataLabelSettings: DataLabelSettings(
// //                   isVisible: true,
// //                   textStyle: TextStyle(
// //                     fontSize: 12,
// //                     fontWeight: FontWeight.w500,
// //                   ),
// //                 ),
// //                 enableTooltip: true,
// //               ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }

// //   List<ChartData> getChartData() {
// //     return [
// //       ChartData('BP', 35),
// //       ChartData('Sugar', 25),
// //       ChartData('Diabties', 20),
// //       ChartData('Flu', 10),
// //       ChartData('fever', 10),
// //     ];
// //   }
// // }

// // class ChartData {
// //   final String category;
// //   final double value;

// //   ChartData(this.category, this.value);
// // }
// import 'package:flutter/material.dart';
// import 'package:syncfusion_flutter_charts/charts.dart';

// class FunnelChartScreen extends StatefulWidget {
//   const FunnelChartScreen({super.key});

//   @override
//   _FunnelChartScreenState createState() => _FunnelChartScreenState();
// }

// class _FunnelChartScreenState extends State<FunnelChartScreen> {
//   late List<FunnelData> _chartData;

//   @override
//   void initState() {
//     _chartData = getFunnelData();
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Funnel Chart'),
//         backgroundColor: Colors.indigo,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: SfFunnelChart(
//           title: ChartTitle(
//             text: 'Sales Conversion Funnel',
//             textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//           ),
//           tooltipBehavior: TooltipBehavior(enable: true),
//           legend: Legend(
//             isVisible: true,
//             position: LegendPosition.bottom,
//             overflowMode: LegendItemOverflowMode.wrap,
//           ),
//           series: FunnelSeries<FunnelData, String>(
//             dataSource: _chartData,
//             xValueMapper: (FunnelData data, _) => data.stage,
//             yValueMapper: (FunnelData data, _) => data.value,
//             dataLabelSettings: DataLabelSettings(
//               isVisible: true,
//               labelPosition: ChartDataLabelPosition.inside,
//               textStyle: TextStyle(color: Colors.white),
//             ),
//             neckWidth: '15%', // You can adjust this to style the funnel
//             gapRatio: 0,
//           ),
//         ),
//       ),
//     );
//   }

//   List<FunnelData> getFunnelData() {
//     return [
//       FunnelData('Visitors', 10000),
//       FunnelData('Sign-ups', 7000),
//       FunnelData('Activated Users', 4000),
//       FunnelData('Paying Users', 2000),
//       FunnelData('Retained Users', 1000),
//     ];
//   }
// }

// class FunnelData {
//   final String stage;
//   final double value;

//   FunnelData(this.stage, this.value);
// // }
// import 'package:flutter/material.dart';
// import 'package:syncfusion_flutter_charts/charts.dart';

// class CategoryAxisChartScreen extends StatefulWidget {
//   const CategoryAxisChartScreen({super.key});

//   @override
//   _CategoryAxisChartScreenState createState() =>
//       _CategoryAxisChartScreenState();
// }

// class _CategoryAxisChartScreenState extends State<CategoryAxisChartScreen> {
//   late List<CategoryData> _chartData;

//   @override
//   void initState() {
//     _chartData = getChartData();
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Category Axis Chart'),
//         backgroundColor: Colors.deepOrange,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: SfCartesianChart(
//           title: ChartTitle(text: 'Monthly Sales by Department'),
//           legend: Legend(isVisible: true),
//           primaryXAxis: CategoryAxis(
//             title: AxisTitle(text: 'Month'),
//             labelRotation: -45,
//           ),
//           primaryYAxis: NumericAxis(title: AxisTitle(text: 'Sales (in \$k)')),
//           tooltipBehavior: TooltipBehavior(enable: true),
//           series: <CartesianSeries>[
//             ColumnSeries<CategoryData, String>(
//               dataSource: _chartData,
//               xValueMapper: (CategoryData data, _) => data.month,
//               yValueMapper: (CategoryData data, _) => data.electronicsSales,
//               name: 'Electronics',
//               color: Colors.blue,
//               dataLabelSettings: DataLabelSettings(isVisible: true),
//             ),
//             ColumnSeries<CategoryData, String>(
//               dataSource: _chartData,
//               xValueMapper: (CategoryData data, _) => data.month,
//               yValueMapper: (CategoryData data, _) => data.clothingSales,
//               name: 'Clothing',
//               color: Colors.green,
//               dataLabelSettings: DataLabelSettings(isVisible: true),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   List<CategoryData> getChartData() {
//     return [
//       CategoryData('Jan', 25, 18),
//       CategoryData('Feb', 30, 22),
//       CategoryData('Mar', 34, 25),
//       CategoryData('Apr', 40, 28),
//       CategoryData('May', 45, 35),
//       CategoryData('Jun', 38, 30),
//     ];
//   }
// }

// class CategoryData {
//   final String month;
//   final double electronicsSales;
//   final double clothingSales;

//   CategoryData(this.month, this.electronicsSales, this.clothingSales);
// }
