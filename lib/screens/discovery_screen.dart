import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myhealthlog/screens/AllTabScreen.dart';
import 'package:myhealthlog/screens/ChildrenTabScreen.dart';
import 'package:myhealthlog/screens/MenTabScreen.dart';
import 'package:myhealthlog/screens/OldageTabScreen.dart';
import 'package:myhealthlog/screens/WomenTabScreen.dart';

class DiscoveryScreen extends StatefulWidget {
  const DiscoveryScreen({super.key});

  @override
  State<DiscoveryScreen> createState() => _DiscoveryScreenState();
}

class _DiscoveryScreenState extends State<DiscoveryScreen>
    with TickerProviderStateMixin {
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

  final List<String> _tabs = ['All', 'Women', 'Children', 'Men', 'Oldage'];
  int _selectedIndex = 0;

  Widget _buildTab(int index) {
    final isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
        margin: EdgeInsets.only(right: 10.w),
        decoration: BoxDecoration(
          color: isSelected ? Colors.blue : Colors.grey[300],
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Center(
          child: Text(
            _tabs[index],
            style: GoogleFonts.poppins(
              color: isSelected ? Colors.white : Colors.black,
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTabContent(int index) {
    switch (index) {
      case 0:
        return const Alltabscreen();
      case 1:
        return const Womentabscreen();
      case 2:
        return const Childrentabscreen();
      case 3:
        return const Mentabscreen();
      case 4:
        return const OldageTabScreen();
      default:
        return const Center(
          child: Text('Unknown Tab', style: TextStyle(color: Colors.white)),
        );
    }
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
            SlideTransition(
              position: _headerOffset,
              child: Text(
                'Discover videos to maintain',
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            20.h.verticalSpace,
            SlideTransition(
              position: _headerOffset,
              child: SizedBox(
                height: 45.h,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _tabs.length,
                  padding: EdgeInsets.zero,
                  itemBuilder: (context, index) => _buildTab(index),
                ),
              ),
            ),

            Expanded(child: _buildTabContent(_selectedIndex)),
          ],
        ),
      ),
    );
  }
}
