// lib/screens/signup_screen.dart

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myhealthlog/auth/login_screen.dart';
import 'package:page_transition/page_transition.dart';

import '../widgets/login_widgets.dart';
import '../widgets/signup_widgets.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background
          Positioned.fill(
            child: Image.asset('assets/images/authbg.png', fit: BoxFit.cover),
          ),

          // Sign up container
          Positioned(
            top: 150.h,
            left: 20.w,
            right: 20.w,
            child: Container(
              padding: EdgeInsets.all(20.r),
              decoration: BoxDecoration(
                color: const Color(0x14FFFFFF),
                borderRadius: BorderRadius.circular(20.r),
                border: Border.all(color: const Color(0x54FFFFFF), width: 1.5),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Logo
                  Image.asset(
                    'assets/images/logo.png',
                    width: 50.w,
                    height: 50.h,
                  ),
                  SizedBox(height: 20.h),

                  // Title
                  Text(
                    'Create Your New Account',
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 30.h),

                  const CustomTextField(label: 'Full Name', icon: Icons.person),
                  SizedBox(height: 20.h),

                  const CustomTextField(
                    label: 'Email',
                    icon: Icons.email_outlined,
                  ),
                  SizedBox(height: 20.h),

                  const CustomPasswordField(
                    label: 'Password',
                    icon: Icons.lock_outline,
                  ),
                  SizedBox(height: 20.h),

                  const CustomPasswordField(
                    label: 'Confirm Password',
                    icon: Icons.lock,
                  ),
                  SizedBox(height: 30.h),

                  SizedBox(
                    width: double.infinity,
                    height: 50.h,
                    child: ElevatedButton(
                      onPressed: () {
                        // Handle registration logic
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF024ACA),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                      ),
                      child: Text(
                        'Register',
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20.h),

                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      text: "Already have an account? ",
                      style: GoogleFonts.poppins(
                        color: Colors.white70,
                        fontSize: 14.sp,
                      ),
                      children: [
                        TextSpan(
                          text: "Login Here...",
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 14.sp,
                          ),
                          recognizer:
                              TapGestureRecognizer()
                                ..onTap = () {
                                  Navigator.push(
                                    context,
                                    PageTransition(
                                      type: PageTransitionType.rightToLeft,
                                      child: const LoginScreen(),
                                    ),
                                  );
                                },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
