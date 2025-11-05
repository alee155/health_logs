import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myhealthlog/screens/notifications_screen.dart';
import 'package:myhealthlog/screens/reminder_screen.dart';
import 'package:myhealthlog/utils/logout_dialog.dart';
import 'package:page_transition/page_transition.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with TickerProviderStateMixin {
  late AnimationController _headerController;
  late AnimationController _infoController;
  late AnimationController _settingsController;

  late Animation<Offset> _headerOffset;
  late Animation<double> _infoFade;
  late Animation<double> _settingsFade;

  @override
  void initState() {
    super.initState();

    _headerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _infoController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _settingsController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _headerOffset = Tween<Offset>(
      begin: const Offset(0, -0.2),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _headerController, curve: Curves.easeOut),
    );

    _infoFade = CurvedAnimation(parent: _infoController, curve: Curves.easeIn);

    _settingsFade = CurvedAnimation(
      parent: _settingsController,
      curve: Curves.easeIn,
    );

    _startAnimations();
  }

  void _startAnimations() async {
    await Future.delayed(const Duration(milliseconds: 200));
    _headerController.forward();
    await Future.delayed(const Duration(milliseconds: 200));
    _infoController.forward();
    await Future.delayed(const Duration(milliseconds: 200));
    _settingsController.forward();
  }

  @override
  void dispose() {
    _headerController.dispose();
    _infoController.dispose();
    _settingsController.dispose();
    super.dispose();
  }

  Widget buildInfoRow(String iconPath, String label) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(vertical: 12.h),
          child: Row(
            children: [
              SvgPicture.asset(iconPath, height: 20.h, width: 20.w),
              12.w.horizontalSpace,
              Expanded(
                child: Text(
                  label,
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 15.sp,
                  ),
                ),
              ),
            ],
          ),
        ),
        Divider(color: Colors.white12, thickness: 1, height: 1),
      ],
    );
  }

  Widget buildSettingRow(String iconPath, String label, String subLabel) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(vertical: 12.h),
          child: Row(
            children: [
              SvgPicture.asset(iconPath, height: 20.h, width: 20.w),
              12.w.horizontalSpace,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    4.h.verticalSpace,
                    Text(
                      subLabel,
                      style: GoogleFonts.poppins(
                        color: Colors.white60,
                        fontSize: 12.sp,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios, size: 16.sp, color: Colors.grey),
            ],
          ),
        ),
        Divider(color: Colors.white12, thickness: 1, height: 1),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF010618),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            50.h.verticalSpace,

            // Header with slide animation
            SlideTransition(
              position: _headerOffset,
              child: Row(
                children: [
                  Text(
                    'Profile',
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 25.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  CircleAvatar(
                    radius: 25.r,
                    backgroundImage: const AssetImage('assets/images/ali.jpeg'),
                  ),
                ],
              ),
            ),

            30.h.verticalSpace,

            // Personal Info with fade
            FadeTransition(
              opacity: _infoFade,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        'Personal Information',
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 20.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        'Edit',
                        style: GoogleFonts.poppins(
                          color: Colors.blue,
                          fontSize: 15.sp,
                        ),
                      ),
                      Icon(
                        Icons.arrow_forward_ios,
                        size: 16.sp,
                        color: Colors.grey,
                      ),
                    ],
                  ),
                  10.h.verticalSpace,
                  buildInfoRow(
                    'assets/icons/profile.svg',
                    'Muhammad Ali Tahir',
                  ),
                  buildInfoRow('assets/icons/call.svg', '03377452385'),
                  buildInfoRow('assets/icons/bd.svg', '4/18/2000'),
                  buildInfoRow('assets/icons/home.svg', 'Lahore, Pakistan'),
                ],
              ),
            ),

            20.h.verticalSpace,

            // Settings with fade
            FadeTransition(
              opacity: _settingsFade,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Settings',
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  GestureDetector(
                    onTap: () {
                      // TODO: Navigate to Premium screen
                      print('Get Premium tapped');
                    },
                    child: buildSettingRow(
                      'assets/icons/premium.svg',
                      'Get Premium',
                      'Unlock all features',
                    ),
                  ),

                  GestureDetector(
                    onTap: () {
                      // TODO: Navigate to Privacy Policy
                      print('Privacy Policy tapped');
                    },
                    child: buildSettingRow(
                      'assets/icons/policy.svg',
                      'Privacy Policy',
                      'Review our terms and data usage',
                    ),
                  ),

                  GestureDetector(
                    onTap: () {
                      // TODO: Handle app rating
                      print('Rate Us tapped');
                    },
                    child: buildSettingRow(
                      'assets/icons/rate.svg',
                      'Rate Us',
                      'Let us know what you think',
                    ),
                  ),

                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        PageTransition(
                          type: PageTransitionType.rightToLeft,
                          child: const ReminderScreen(),
                        ),
                      );
                      // Navigator.push(context, MaterialPageRoute(builder: (_) => ReminderScreen()));
                    },
                    child: buildSettingRow(
                      'assets/icons/calenda.svg',
                      'Reminder',
                      'Set reminder',
                    ),
                  ),

                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        PageTransition(
                          type: PageTransitionType.rightToLeft,
                          child: const NotificationsScreen(),
                        ),
                      );
                    },
                    child: buildSettingRow(
                      'assets/icons/notificationbell.svg',
                      'Notifications',
                      'Notifications',
                    ),
                  ),

                  GestureDetector(
                    onTap: () {
                      showLogoutDialog(context);
                    },
                    child: buildSettingRow(
                      'assets/icons/logoutarrows.svg',
                      'Logout',
                      'Leave the app',
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
