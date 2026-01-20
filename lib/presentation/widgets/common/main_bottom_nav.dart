import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lock_smith_car_service/core/constants/app_colors.dart';
import 'package:lock_smith_car_service/presentation/pages/home/home_screen.dart';
import 'package:lock_smith_car_service/presentation/pages/job/my_jobs_screen.dart';
import 'package:lock_smith_car_service/presentation/pages/profile/profile_screen.dart';

class MainBottomNav extends StatefulWidget {
  const MainBottomNav({super.key});

  @override
  State<MainBottomNav> createState() => _MainBottomNavState();
}

class _MainBottomNavState extends State<MainBottomNav> {
  int _bottomNavIndex = 0;


  final List<Widget>_screens=[
    HomeScreen(),
    MyJobsScreen(),
    ProfileScreen()

  ];


  final List<Map<String, String>> navItems = [
    {'icon': 'assets/icons/home.svg', 'label': 'Home'},
    {'icon': 'assets/icons/bag.svg', 'label': 'My Jobs'},
    {'icon': 'assets/icons/user.svg', 'label': 'Profile'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: _screens[_bottomNavIndex],
      bottomNavigationBar: AnimatedBottomNavigationBar.builder(
        itemCount: _screens.length,
        height: 80,
        tabBuilder: (int index, bool isActive) {
          return Padding(
            padding: const EdgeInsets.only(top: 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // 1. ICON SECTION
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: isActive ? Colors.white : Colors.transparent,
                    shape: BoxShape.circle,
                  ),

                  transform: Matrix4.translationValues(0, isActive ? -7 : 0, 0),
                  child: SvgPicture.asset(
                    navItems[index]['icon']!,
                    height: 27,
                    colorFilter: ColorFilter.mode(
                      isActive ? Colors.red : Colors.white,
                      BlendMode.srcIn,
                    ),
                  ),
                ),

                // 2. LABEL SECTION

                Transform.translate(
                  offset: const Offset(0, -5),
                  child: Text(
                    navItems[index]['label']!,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
        backgroundColor: AppColors.red500,
        activeIndex: _bottomNavIndex,
        gapLocation: GapLocation.none,
        leftCornerRadius: 40,
        rightCornerRadius: 40,
        onTap: (index) => setState(() => _bottomNavIndex = index),
      ),
    );
  }
}