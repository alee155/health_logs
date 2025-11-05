import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myhealthlog/screens/add_blood_pressure_screen.dart';
import 'package:myhealthlog/screens/add_heartrate_screen.dart';
import 'package:myhealthlog/screens/add_oxygen_screen.dart';
import 'package:myhealthlog/screens/add_sleep_screen.dart';
import 'package:myhealthlog/screens/add_steps_screen.dart';

class ChooseRecordTypeScreen extends StatelessWidget {
  const ChooseRecordTypeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<_RecordOption> options = [
      _RecordOption('Steps', Icons.directions_walk, Colors.orange),
      _RecordOption('Sleep', Icons.bedtime, Colors.purple),
      _RecordOption('Heart Rate', Icons.favorite, Colors.red),
      _RecordOption('Blood Pressure', Icons.monitor_heart, Colors.blue),
      _RecordOption('Oxygen', Icons.water_drop_outlined, Colors.cyan),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF010618),
        title: Text(
          'Select Record Type',
          style: GoogleFonts.poppins(color: Colors.white, fontSize: 22.sp),
        ),
      ),
      backgroundColor: const Color(0xFF010618),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: ListView.builder(
          itemCount: options.length,
          itemBuilder: (context, index) {
            final option = options[index];
            return TweenAnimationBuilder<double>(
              tween: Tween<double>(begin: 0, end: 1),
              duration: Duration(milliseconds: 1500 + (index * 500)),
              curve: Curves.easeOut,
              builder: (context, value, child) {
                return Opacity(
                  opacity: value,
                  child: Transform.translate(
                    offset: Offset(0, (1 - value) * 20),
                    child: child,
                  ),
                );
              },
              child: Card(
                color: const Color(0xFF0A0E23),
                margin: EdgeInsets.only(bottom: 12.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: ListTile(
                  leading: Icon(option.icon, color: option.color),
                  title: Text(
                    option.title,
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  trailing: const Icon(
                    Icons.arrow_forward_ios,
                    color: Colors.white38,
                    size: 16,
                  ),
                  onTap: () {
                    Widget screen;
                    switch (option.title) {
                      case 'Steps':
                        screen = const AddStepsScreen();
                        break;
                      case 'Sleep':
                        screen = const AddSleepScreen();
                        break;
                      case 'Heart Rate':
                        screen = const AddHeartRateScreen();
                        break;
                      case 'Oxygen':
                        screen = const AddOxygenScreen();
                        break;
                      case 'Blood Pressure':
                        screen = const AddBPScreen();
                        break;
                      default:
                        return;
                    }
                    Navigator.push(
                      context,
                      PageRouteBuilder(
                        pageBuilder: (_, __, ___) => screen,
                        transitionsBuilder: (_, anim, __, child) {
                          return FadeTransition(opacity: anim, child: child);
                        },
                        transitionDuration: const Duration(milliseconds: 300),
                      ),
                    );
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _RecordOption {
  final String title;
  final IconData icon;
  final Color color;

  _RecordOption(this.title, this.icon, this.color);
}
