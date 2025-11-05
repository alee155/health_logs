import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class MonthScreen extends StatefulWidget {
  const MonthScreen({super.key});

  @override
  State<MonthScreen> createState() => _MonthScreenState();
}

class _MonthScreenState extends State<MonthScreen>
    with TickerProviderStateMixin {
  final List<String> chartTypes = ['Daily', 'Weekly', 'Monthly'];
  final Color chartBgColor = const Color(0xFF010618);
  late AnimationController _headerController;

  late Animation<Offset> _headerOffset;

  @override
  void initState() {
    super.initState();

    _headerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _headerOffset = Tween<Offset>(
      begin: const Offset(0, -0.3),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _headerController, curve: Curves.easeOut),
    );

    _startAnimations();
  }

  void _startAnimations() async {
    await Future.delayed(const Duration(milliseconds: 300));
    _headerController.forward();
    await Future.delayed(const Duration(milliseconds: 300));
  }

  @override
  void dispose() {
    _headerController.dispose();

    super.dispose();
  }

  // Blood Pressure data
  List<ChartData> dailyBP = [
    ChartData('Mon', 120),
    ChartData('Tue', 118),
    ChartData('Wed', 122),
    ChartData('Thu', 117),
    ChartData('Fri', 121),
    ChartData('Sat', 119),
    ChartData('Sun', 123),
  ];

  List<ChartData> weeklyBP = [
    ChartData('W1', 118),
    ChartData('W2', 121),
    ChartData('W3', 120),
    ChartData('W4', 119),
  ];

  List<ChartData> monthlyBP = [
    ChartData('Jan', 120),
    ChartData('Feb', 122),
    ChartData('Mar', 118),
    ChartData('Apr', 121),
  ];

  // Heart Rate data
  List<ChartData> dailyHR = [
    ChartData('Mon', 72),
    ChartData('Tue', 75),
    ChartData('Wed', 70),
    ChartData('Thu', 73),
    ChartData('Fri', 71),
    ChartData('Sat', 76),
    ChartData('Sun', 74),
  ];

  List<ChartData> weeklyHR = [
    ChartData('W1', 74),
    ChartData('W2', 72),
    ChartData('W3', 73),
    ChartData('W4', 75),
  ];

  List<ChartData> monthlyHR = [
    ChartData('Jan', 74),
    ChartData('Feb', 73),
    ChartData('Mar', 75),
    ChartData('Apr', 72),
  ];
  // Steps data
  List<ChartData> dailySteps = [
    ChartData('Walked', 6500),
    ChartData('Remaining', 3500),
  ];

  List<ChartData> weeklySteps = [
    ChartData('Walked', 42000),
    ChartData('Remaining', 28000),
  ];

  List<ChartData> monthlySteps = [
    ChartData('Walked', 180000),
    ChartData('Remaining', 120000),
  ];
  // Sleep data
  List<ChartData> dailyDeepSleep = [
    ChartData('Mon', 4),
    ChartData('Tue', 3.5),
    ChartData('Wed', 4.2),
    ChartData('Thu', 3.8),
    ChartData('Fri', 4.5),
    ChartData('Sat', 5),
    ChartData('Sun', 4.7),
  ];

  List<ChartData> dailyLightSleep = [
    ChartData('Mon', 3),
    ChartData('Tue', 3.2),
    ChartData('Wed', 2.8),
    ChartData('Thu', 3.5),
    ChartData('Fri', 2.5),
    ChartData('Sat', 2),
    ChartData('Sun', 2.3),
  ];

  List<ChartData> weeklyDeepSleep = [
    ChartData('W1', 28),
    ChartData('W2', 30),
    ChartData('W3', 29),
    ChartData('W4', 27),
  ];

  List<ChartData> weeklyLightSleep = [
    ChartData('W1', 20),
    ChartData('W2', 21),
    ChartData('W3', 22),
    ChartData('W4', 19),
  ];

  List<ChartData> monthlyDeepSleep = [
    ChartData('Jan', 120),
    ChartData('Feb', 110),
    ChartData('Mar', 125),
    ChartData('Apr', 115),
  ];

  List<ChartData> monthlyLightSleep = [
    ChartData('Jan', 80),
    ChartData('Feb', 85),
    ChartData('Mar', 75),
    ChartData('Apr', 90),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: chartBgColor,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            100.h.verticalSpace,
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: SlideTransition(
                position: _headerOffset,
                child: Text(
                  'Blood Pressure:',
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            20.h.verticalSpace,
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: SizedBox(
                height: 250.h,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: chartTypes.length,
                  padding: EdgeInsets.zero,
                  itemBuilder: (context, index) {
                    final type = chartTypes[index];
                    return Padding(
                      padding: EdgeInsets.only(right: 22.w),
                      child: Column(
                        children: [
                          Text(
                            '$type Chart',
                            style: GoogleFonts.poppins(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          Expanded(child: _buildBPChart(type)),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
            20.verticalSpace,
            Divider(),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: Text(
                'Heart Rate:',
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            20.h.verticalSpace,
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: SizedBox(
                height: 250.h,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: chartTypes.length,
                  itemBuilder: (context, index) {
                    final type = chartTypes[index];
                    return Padding(
                      padding: EdgeInsets.only(right: 22.w),
                      child: Column(
                        children: [
                          Text(
                            '$type Chart',
                            style: GoogleFonts.poppins(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          Expanded(child: _buildHeartRateChart(type)),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
            Divider(),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: Text(
                'Steps:',
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: SizedBox(
                height: 250.h,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: chartTypes.length,
                  padding: EdgeInsets.zero,
                  itemBuilder: (context, index) {
                    final type = chartTypes[index];
                    return Padding(
                      padding: EdgeInsets.only(right: 22.w),
                      child: Column(
                        children: [
                          Text(
                            '$type Chart',
                            style: GoogleFonts.poppins(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          Expanded(child: _buildStepsPieChart(type)),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
            Divider(),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: Text(
                'Sleep:',
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            20.h.verticalSpace,
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: SizedBox(
                height: 250.h,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: chartTypes.length,
                  padding: EdgeInsets.zero,
                  itemBuilder: (context, index) {
                    final type = chartTypes[index];
                    return Padding(
                      padding: EdgeInsets.only(right: 22.w),
                      child: Column(
                        children: [
                          Text(
                            '$type Chart',
                            style: GoogleFonts.poppins(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          Expanded(child: _buildSleepChart(type)),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSleepChart(String type) {
    List<ChartData> deepSleep;
    List<ChartData> lightSleep;

    switch (type) {
      case 'Daily':
        deepSleep = dailyDeepSleep;
        lightSleep = dailyLightSleep;
        break;
      case 'Weekly':
        deepSleep = weeklyDeepSleep;
        lightSleep = weeklyLightSleep;
        break;
      case 'Monthly':
        deepSleep = monthlyDeepSleep;
        lightSleep = monthlyLightSleep;
        break;
      default:
        deepSleep = [];
        lightSleep = [];
    }

    return SfCartesianChart(
      plotAreaBorderWidth: 0,
      primaryXAxis: CategoryAxis(
        labelStyle: const TextStyle(color: Colors.white),
        majorGridLines: const MajorGridLines(width: 0),
      ),
      primaryYAxis: NumericAxis(
        labelStyle: const TextStyle(color: Colors.white),
        majorGridLines: const MajorGridLines(width: 0.2, color: Colors.grey),
      ),
      legend: Legend(
        isVisible: true,
        textStyle: const TextStyle(color: Colors.white),
        position: LegendPosition.bottom,
      ),
      series: <CartesianSeries<ChartData, String>>[
        StackedBarSeries<ChartData, String>(
          dataSource: deepSleep,
          xValueMapper: (ChartData data, _) => data.label,
          yValueMapper: (ChartData data, _) => data.value,
          color: Colors.deepPurpleAccent,
          name: 'Deep Sleep',
          dataLabelSettings: DataLabelSettings(
            isVisible: true,
            textStyle: GoogleFonts.poppins(color: Colors.white),
          ),
        ),
        StackedBarSeries<ChartData, String>(
          dataSource: lightSleep,
          xValueMapper: (ChartData data, _) => data.label,
          yValueMapper: (ChartData data, _) => data.value,
          color: Colors.indigo,
          name: 'Light Sleep',
          dataLabelSettings: const DataLabelSettings(
            isVisible: true,
            textStyle: TextStyle(color: Colors.white),
          ),
        ),
      ],
    );
  }

  // Blood Pressure - Line Chart
  Widget _buildBPChart(String type) {
    List<ChartData> data;
    switch (type) {
      case 'Daily':
        data = dailyBP;
        break;
      case 'Weekly':
        data = weeklyBP;
        break;
      case 'Monthly':
        data = monthlyBP;
        break;
      default:
        data = [];
    }

    return SfCartesianChart(
      plotAreaBorderWidth: 0,
      primaryXAxis: CategoryAxis(
        labelStyle: GoogleFonts.poppins(
          color: Colors.white,
        ), // ⬅️ White X-axis labels
        majorGridLines: const MajorGridLines(width: 0),
      ),
      primaryYAxis: NumericAxis(
        labelStyle: GoogleFonts.poppins(
          color: Colors.white,
        ), // ⬅️ White Y-axis labels
        majorGridLines: const MajorGridLines(width: 0.2, color: Colors.grey),
      ),
      series: <CartesianSeries>[
        LineSeries<ChartData, String>(
          dataSource: data,
          xValueMapper: (ChartData d, _) => d.label,
          yValueMapper: (ChartData d, _) => d.value,
          color: Colors.blue,
          markerSettings: const MarkerSettings(isVisible: true),
          dataLabelSettings: DataLabelSettings(
            isVisible: true,
            textStyle: GoogleFonts.poppins(
              color: Colors.white,
            ), // ⬅️ White data labels
          ),
        ),
      ],
    );
  }

  Widget _buildStepsPieChart(String type) {
    List<ChartData> data;
    switch (type) {
      case 'Daily':
        data = dailySteps;
        break;
      case 'Weekly':
        data = weeklySteps;
        break;
      case 'Monthly':
        data = monthlySteps;
        break;
      default:
        data = [];
    }

    return SfCircularChart(
      backgroundColor: chartBgColor,
      legend: Legend(
        isVisible: true,
        textStyle: GoogleFonts.poppins(color: Colors.white),
        position: LegendPosition.bottom,
      ),
      series: <PieSeries<ChartData, String>>[
        PieSeries<ChartData, String>(
          dataSource: data,
          xValueMapper: (ChartData d, _) => d.label,
          yValueMapper: (ChartData d, _) => d.value,
          dataLabelMapper: (ChartData d, _) => '${d.label}\n${d.value.toInt()}',
          dataLabelSettings: DataLabelSettings(
            isVisible: true,
            textStyle: GoogleFonts.poppins(color: Colors.white),
          ),
          pointColorMapper:
              (ChartData data, _) =>
                  data.label == 'Walked' ? Colors.greenAccent : Colors.white24,
        ),
      ],
    );
  }

  // Heart Rate - Area Chart
  Widget _buildHeartRateChart(String type) {
    List<ChartData> data;
    switch (type) {
      case 'Daily':
        data = dailyHR;
        break;
      case 'Weekly':
        data = weeklyHR;
        break;
      case 'Monthly':
        data = monthlyHR;
        break;
      default:
        data = [];
    }

    return SfCartesianChart(
      plotAreaBorderWidth: 0,
      primaryXAxis: CategoryAxis(
        labelStyle: GoogleFonts.poppins(
          color: Colors.white,
        ), // ⬅️ White X-axis labels
        majorGridLines: const MajorGridLines(width: 0),
      ),
      primaryYAxis: NumericAxis(
        labelStyle: GoogleFonts.poppins(
          color: Colors.white,
        ), // ⬅️ White Y-axis labels
        majorGridLines: const MajorGridLines(width: 0.2, color: Colors.grey),
      ),
      series: <CartesianSeries>[
        SplineAreaSeries<ChartData, String>(
          dataSource: data,
          xValueMapper: (ChartData d, _) => d.label,
          yValueMapper: (ChartData d, _) => d.value,
          gradient: LinearGradient(
            colors: [
              Colors.redAccent.withOpacity(0.6),
              Colors.red.withOpacity(0.2),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
          markerSettings: const MarkerSettings(isVisible: true),
          dataLabelSettings: DataLabelSettings(
            isVisible: true,
            textStyle: GoogleFonts.poppins(
              color: Colors.white,
            ), // ⬅️ White data labels
          ),
        ),
      ],
    );
  }
}

class ChartData {
  final String label;
  final double value;

  ChartData(this.label, this.value);
}
