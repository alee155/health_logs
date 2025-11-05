import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myhealthlog/auth/login_screen.dart';
import 'package:page_transition/page_transition.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  bool _visible = false;

  @override
  void initState() {
    super.initState();

    // Start animation after slight delay
    Future.delayed(const Duration(milliseconds: 300), () {
      setState(() => _visible = true);
    });

    // Navigate to Login after 2 seconds
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        PageTransition(
          type: PageTransitionType.rightToLeft,
          child: const LoginScreen(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF010618),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedSlide(
              offset: _visible ? Offset.zero : const Offset(0, 0.2),
              duration: const Duration(milliseconds: 1400),
              curve: Curves.easeOut,
              child: AnimatedOpacity(
                opacity: _visible ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 1200),
                curve: Curves.easeIn,
                child: Image.asset(
                  'assets/images/logo.png',
                  width: 150.w,
                  height: 150.h,
                ),
              ),
            ),
            SizedBox(height: 20.h),
            AnimatedSlide(
              offset: _visible ? Offset.zero : const Offset(0, 0.3),
              duration: const Duration(milliseconds: 1000),
              curve: Curves.easeOut,
              child: AnimatedOpacity(
                opacity: _visible ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 1000),
                curve: Curves.easeIn,
                child: Text(
                  'My Health Log',
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 24.sp,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
