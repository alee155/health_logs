import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final List<Map<String, String>> notifications = [
    {
      'title': 'Improve Oxygen Level',
      'subtitle': 'Tap to view details',
      'type': 'oxygen',
    },
    {
      'title': 'Drink Water Reminder',
      'subtitle': 'Stay hydrated for better health',
      'type': 'water',
    },
    {
      'title': 'Take a Walk',
      'subtitle': 'Time for your daily steps',
      'type': 'steps',
    },
    {
      'title': 'Heart Rate Alert',
      'subtitle': 'Unusual activity detected',
      'type': 'heart',
    },
    {
      'title': 'Sleep Tracker',
      'subtitle': 'Check last night\'s sleep quality',
      'type': 'sleep',
    },
  ];

  // Helper to map notification types to colors

  Color getColorByHealthMetric(String type) {
    switch (type) {
      case 'oxygen':
        return const Color(0xFF0077B6); // Calm Blue
      case 'water':
        return const Color(0xFF48CAE4); // Aqua
      case 'steps':
        return const Color(0xFF80ED99); // Fresh Green
      case 'heart':
        return const Color(0xFFFF595E); // Alert Red
      case 'sleep':
        return const Color(0xFF6A4C93); // Deep Purple
      default:
        return const Color(0xFF1A1F2E); // Fallback
    }
  }

  void _onTapNotification(String title) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text("Opening \"$title\"")));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF010618),
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: const Color(0xFF010618),
        elevation: 0,
        foregroundColor: Colors.white,
        title: Text(
          "Notifications",
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 20.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child:
            notifications.isEmpty
                ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.notifications_off,
                      color: Colors.grey,
                      size: 60.r,
                    ),
                    SizedBox(height: 12.h),
                    Text(
                      "You're all caught up!",
                      style: GoogleFonts.poppins(
                        color: Colors.white70,
                        fontSize: 16.sp,
                      ),
                    ),
                  ],
                )
                : ListView.separated(
                  itemCount: notifications.length,
                  separatorBuilder: (_, __) => SizedBox(height: 10.h),
                  itemBuilder: (context, index) {
                    final item = notifications[index];
                    final color = getColorByHealthMetric(item['type'] ?? '');

                    return Dismissible(
                      key: Key(item['title']!),
                      direction: DismissDirection.endToStart,
                      onDismissed: (_) {
                        setState(() => notifications.removeAt(index));
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('${item['title']} dismissed'),
                            behavior: SnackBarBehavior.floating,
                            backgroundColor: Colors.redAccent,
                          ),
                        );
                      },
                      background: Container(
                        alignment: Alignment.centerRight,
                        padding: EdgeInsets.symmetric(horizontal: 20.w),
                        decoration: BoxDecoration(
                          color: Colors.redAccent,
                          borderRadius: BorderRadius.circular(14.r),
                        ),
                        child: const Icon(Icons.delete, color: Colors.white),
                      ),
                      child: Material(
                        color: color,
                        borderRadius: BorderRadius.circular(14.r),
                        child: InkWell(
                          onTap: () => _onTapNotification(item['title']!),
                          borderRadius: BorderRadius.circular(14.r),
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: 12.h,
                              horizontal: 16.w,
                            ),
                            child: Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8.r),
                                  child: Image.asset(
                                    "assets/images/logo.png",
                                    height: 30.h,
                                    width: 30.h,
                                    fit: BoxFit.cover,
                                  ),
                                ),

                                SizedBox(width: 14.w),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item['title']!,
                                        style: GoogleFonts.poppins(
                                          color: Colors.white,
                                          fontSize: 15.sp,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      SizedBox(height: 4.h),
                                      Text(
                                        item['subtitle']!,
                                        style: GoogleFonts.poppins(
                                          color: Colors.white70,
                                          fontSize: 13.sp,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Icon(
                                  Icons.chevron_right,
                                  color: Colors.white60,
                                  size: 22.r,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
      ),
    );
  }
}
