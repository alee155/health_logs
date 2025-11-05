import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Childrentabscreen extends StatefulWidget {
  const Childrentabscreen({super.key});

  @override
  State<Childrentabscreen> createState() => _ChildrentabscreenState();
}

class _ChildrentabscreenState extends State<Childrentabscreen>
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
      duration: const Duration(milliseconds: 1200),
    )..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget animatedCard(BuildContext context, int index) {
    final item = items[index];

    final Animation<double> scaleAnim = Tween<double>(
      begin: 0.7,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(
          index / items.length,
          1.0,
          curve: Curves.elasticOut, // gives bounce effect
        ),
      ),
    );

    final Animation<Offset> slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(index / items.length, 1.0, curve: Curves.easeOut),
      ),
    );

    return SlideTransition(
      position: slideAnim,
      child: ScaleTransition(
        scale: scaleAnim,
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
          itemBuilder: animatedCard,
        ),
      ),
    );
  }
}
