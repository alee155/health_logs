import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OldageTabScreen extends StatefulWidget {
  const OldageTabScreen({super.key});

  @override
  State<OldageTabScreen> createState() => _OldageTabScreenState();
}

class _OldageTabScreenState extends State<OldageTabScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  final List<Map<String, String>> items = [
    {
      'image': 'assets/images/holiday2.png',
      'title': 'Holiday Recover',
      'subtitle': '7 videos • 60min',
    },
    {
      'image': 'assets/images/holiday3.png',
      'title': 'Meditation',
      'subtitle': '5 videos • 45min',
    },
    {
      'image': 'assets/images/holiday5.png',
      'title': 'Stretching',
      'subtitle': '4 videos • 30min',
    },
    {
      'image': 'assets/images/holiday6.png',
      'title': 'Yoga Relax',
      'subtitle': '6 videos • 50min',
    },
    {
      'image': 'assets/images/holidayRecover.png',
      'title': 'Sleep Better',
      'subtitle': '8 videos • 70min',
    },
    {
      'image': 'assets/images/holiday4.png',
      'title': 'Morning Boost',
      'subtitle': '3 videos • 25min',
    },
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 1200),
    )..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget flipAnimatedItem(BuildContext context, int index) {
    final item = items[index];
    final Animation<double> animation = Tween<double>(
      begin: pi,
      end: 0,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(index / items.length, 1.0, curve: Curves.easeOut),
      ),
    );

    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        final isVisible = animation.value < (pi / 2);
        return Transform(
          transform: Matrix4.rotationY(animation.value),
          alignment: Alignment.center,
          child: Opacity(opacity: isVisible ? 1.0 : 0.0, child: child),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF010618),
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
              child: Image.asset(
                item['image']!,
                height: 120.h,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 10.h),
            Text(
              item['title']!,
              style: TextStyle(
                color: Colors.white,
                fontSize: 13.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              item['subtitle']!,
              style: TextStyle(color: Colors.grey, fontSize: 12.sp),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF010618),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w),
        child: GridView.builder(
          itemCount: items.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12.w,
            mainAxisSpacing: 8.h,
            childAspectRatio: 0.75,
          ),
          itemBuilder: flipAnimatedItem,
        ),
      ),
    );
  }
}
