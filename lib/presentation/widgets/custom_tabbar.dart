import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';

class CustomPillTabBar extends StatefulWidget {
  final TabController tabController;

  const CustomPillTabBar({super.key, required this.tabController});

  @override
  State<CustomPillTabBar> createState() => _CustomPillTabBarState();
}

class _CustomPillTabBarState extends State<CustomPillTabBar> {
  late TabController _tabController;

  final tabs = ['Req Pending', 'In progress', 'Completed', "Incomplete", "Rejected"];

  @override
  void initState() {
    super.initState();
    _tabController = widget.tabController;
    // Listen to ANY change in the controller
    _tabController.addListener(_onTabChange);
  }

  void _onTabChange() {
    // Force rebuild EVERY time the tab index changes
    if (!mounted) return;
    setState(() {});
  }

  @override
  void dispose() {
    _tabController.removeListener(_onTabChange);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    print('Rebuilding tab bar... current index: ${_tabController.index}'); // 🔍 Debug line

    return Container(
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.red, width: 1.0),
        ),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: List.generate(tabs.length, (index) {
            bool isSelected = _tabController.index == index;

            return GestureDetector(
              onTap: () {

                _tabController.animateTo(index);
              },
              child: Container(
                margin: const EdgeInsets.only(right: 8),
                padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.red500 : Colors.white,
                  border: Border.all(color: Colors.red, width: 1),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                ),
                child: Text(
                  tabs[index],
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.black87,
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}