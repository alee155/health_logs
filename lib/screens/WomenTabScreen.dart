import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Womentabscreen extends StatefulWidget {
  const Womentabscreen({super.key});

  @override
  State<Womentabscreen> createState() => _WomentabscreenState();
}

class _WomentabscreenState extends State<Womentabscreen>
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
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    )..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget animatedItem(BuildContext context, int index) {
    final item = items[index];
    final animation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(index / items.length, 1.0, curve: Curves.easeOutBack),
      ),
    );

    return AnimatedBuilder(
      animation: _controller,
      builder:
          (context, child) => Opacity(
            opacity: _controller.value >= (index / items.length) ? 1 : 0,
            child: Transform.scale(scale: animation.value, child: child),
          ),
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
          itemBuilder: animatedItem,
        ),
      ),
    );
  }
}
