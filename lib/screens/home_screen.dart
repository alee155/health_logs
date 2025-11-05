import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myhealthlog/screens/choose_record_type_screen.dart';
import 'package:myhealthlog/widgets/add_record_button.dart';
import 'package:myhealthlog/widgets/metric_tile.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late AnimationController _headerController;
  late AnimationController _tilesController;
  late AnimationController _chartController;

  late Animation<Offset> _headerOffset;
  late Animation<double> _tilesFade;
  late Animation<double> _chartFade;
  late List<ChartData> _chartData;

  @override
  void initState() {
    super.initState();
    _chartData = getChartData();
    _headerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _tilesController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _chartController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    _headerOffset = Tween<Offset>(
      begin: const Offset(0, -0.3),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _headerController, curve: Curves.easeOut),
    );

    _tilesFade = CurvedAnimation(
      parent: _tilesController,
      curve: Curves.easeIn,
    );

    _chartFade = CurvedAnimation(
      parent: _chartController,
      curve: Curves.easeInOut,
    );

    _startAnimations();
  }

  void _startAnimations() async {
    await Future.delayed(const Duration(milliseconds: 300));
    _headerController.forward();
    await Future.delayed(const Duration(milliseconds: 300));
    _tilesController.forward();
    await Future.delayed(const Duration(milliseconds: 300));
    _chartController.forward();
  }

  @override
  void dispose() {
    _headerController.dispose();
    _tilesController.dispose();
    _chartController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF010618),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            50.h.verticalSpace,
            // Header Row with Slide Animation
            SlideTransition(
              position: _headerOffset,
              child: Container(
                height: 80.h,
                width: double.infinity,
                color: const Color(0xFF010618),
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'How are you feeling today!',
                          style: GoogleFonts.poppins(
                            color: Colors.grey,
                            fontSize: 14.sp,
                          ),
                        ),
                        Text(
                          'Muhammad Ali',
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 15.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    CircleAvatar(
                      radius: 25.r,
                      backgroundImage: AssetImage('assets/images/ali.jpeg'),
                    ),
                  ],
                ),
              ),
            ),
            20.h.verticalSpace,

            // Metric Rows with Fade Animation
            FadeTransition(
              opacity: _tilesFade,
              child: Column(
                children: [
                  _buildMetricRow([
                    MetricTile(
                      'assets/images/sleep.png',
                      '7 hours',
                      'Sleep duration',
                    ),
                    Spacer(),
                    MetricTile(
                      'assets/images/oxi.png',
                      '83%',
                      'Oxygen saturation',
                    ),
                  ]),
                  20.h.verticalSpace,
                  _buildMetricRow([
                    MetricTile(
                      'assets/images/heart.png',
                      '120 bpm',
                      'Heart rate',
                    ),
                    Spacer(),
                    MetricTile(
                      'assets/images/bp.png',
                      '110/75',
                      'Blood pressure',
                    ),
                  ]),
                ],
              ),
            ),
            20.h.verticalSpace,
            SlideTransition(
              position: _headerOffset,
              child: Text(
                'Your Records:',
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            FadeTransition(
              opacity: _chartFade,
              child: SfCircularChart(
                legend: Legend(
                  isVisible: true,
                  position: LegendPosition.bottom,
                  overflowMode: LegendItemOverflowMode.wrap,
                  toggleSeriesVisibility: true,
                  textStyle: TextStyle(fontSize: 15.sp, color: Colors.white),
                  iconBorderColor: Colors.black45,
                ),
                tooltipBehavior: TooltipBehavior(enable: true),
                series: <RadialBarSeries<ChartData, String>>[
                  RadialBarSeries<ChartData, String>(
                    maximumValue: 100,
                    gap: '10%',
                    radius: '80%',
                    dataSource: _chartData,
                    cornerStyle: CornerStyle.bothCurve,
                    xValueMapper: (ChartData data, _) => data.category,
                    yValueMapper: (ChartData data, _) => data.value,
                    pointColorMapper: (ChartData data, _) => data.color,
                    trackOpacity: 0.5,
                  ),
                ],
              ),
            ),
            10.h.verticalSpace,
            Center(
              child: FadeTransition(
                opacity: _chartFade,
                child: AddRecordButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ChooseRecordTypeScreen(),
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

  Widget _buildMetricRow(List<Widget> tiles) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 10.h),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade800, width: 1),
        ),
      ),
      child: Row(
        children: [
          ...tiles.expand((tile) => [tile, SizedBox(width: 16.w)]).toList()
            ..removeLast(),
        ],
      ),
    );
  }
}

List<ChartData> getChartData() {
  return [
    ChartData('Sleep', 100, Color(0xFF4F90F0)),
    ChartData('BP', 65, Color(0xFFFFC374)),
    ChartData('Heart Rate', 70, Color(0xFF00FA96)),
  ];
}

class ChartData {
  final String category;
  final double value;
  final Color color;

  ChartData(this.category, this.value, this.color);
}
