import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:lock_smith_car_service/core/constants/app_colors.dart';
import 'package:lock_smith_car_service/presentation/controllers/auth/bottom_nav_controller.dart';
import 'package:lock_smith_car_service/presentation/pages/home/home_screen.dart';
import 'package:lock_smith_car_service/presentation/pages/job/my_jobs_screen.dart';
import 'package:lock_smith_car_service/presentation/pages/profile/profile_screen.dart';

class MainBottomNav extends StatefulWidget {
  const MainBottomNav({super.key});

  @override
  State<MainBottomNav> createState() => _MainBottomNavState();
}

// ... existing imports

class _MainBottomNavState extends State<MainBottomNav> {
  final navController = Get.find<BottomNavController>();





  final List<Map<String, String>> navItems = [
    {'icon': 'assets/icons/home.svg', 'label': 'Home'},
    {'icon': 'assets/icons/bag.svg', 'label': 'My Jobs'},
    {'icon': 'assets/icons/user.svg', 'label': 'Profile'},
  ];

  @override
  Widget build(BuildContext context) {

    return GetBuilder<BottomNavController>(


      builder: (controller) {


        final List<Widget> _screens = [
          HomeScreen(),
          MyJobsScreen(),
          ProfileScreen(),
        ];

        return Scaffold(
          backgroundColor: Colors.white,
          body: _screens[controller.currentIndex], // Using controller here
          bottomNavigationBar: AnimatedBottomNavigationBar.builder(
            itemCount: _screens.length,
            height: 68,
            tabBuilder: (int index, bool isActive) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: isActive ? Colors.white : Colors.transparent,
                      shape: BoxShape.circle,
                    ),
                    child: SvgPicture.asset(
                      navItems[index]['icon']!,
                      height: 19,
                      colorFilter: ColorFilter.mode(
                        isActive ? AppColors.red500 : Colors.white.withOpacity(0.8),
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    navItems[index]['label']!,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
                      height: 1.0,
                    ),
                  ),
                  const SizedBox(height: 4),
                ],
              );
            },
            backgroundColor: AppColors.red500,
            // FIX: Use controller.currentIndex instead of _bottomNavIndex
            activeIndex: controller.currentIndex,
            gapLocation: GapLocation.none,
            leftCornerRadius: 32,
            rightCornerRadius: 32,
            onTap: (index) {

              controller.changeIndex(index);
            },
          ),
        );
      },
    );
  }
}