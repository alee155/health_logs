import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myhealthlog/screens/discovery_screen.dart';
import 'package:myhealthlog/screens/home_screen.dart';
import 'package:myhealthlog/screens/month_screen.dart';
import 'package:myhealthlog/screens/profile_screen.dart';

class BottomNavScreen extends StatefulWidget {
  const BottomNavScreen({super.key});

  @override
  State<BottomNavScreen> createState() => _BottomNavScreenState();
}

class _BottomNavScreenState extends State<BottomNavScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = const [
    HomeScreen(),
    DiscoveryScreen(),
    MonthScreen(),
    ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  BottomNavigationBarItem _buildBarItem(
    String iconPath,
    String label,
    bool isSelected,
  ) {
    return BottomNavigationBarItem(
      icon: SvgPicture.asset(
        iconPath,
        color: isSelected ? Colors.blue : Colors.grey,
        width: 24,
      ),
      label: label,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF0A0E21),
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        selectedLabelStyle: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        unselectedLabelStyle: GoogleFonts.poppins(
          fontWeight: FontWeight.normal,
        ),
        items: [
          _buildBarItem("assets/icons/home.svg", "Home", _selectedIndex == 0),
          _buildBarItem(
            "assets/icons/discovery.svg",
            "Discovery",
            _selectedIndex == 1,
          ),
          _buildBarItem(
            "assets/icons/statics.svg",
            "Statistics",
            _selectedIndex == 2,
          ),
          _buildBarItem(
            "assets/icons/profile.svg",
            "Profile",
            _selectedIndex == 3,
          ),
        ],
      ),
    );
  }
}
