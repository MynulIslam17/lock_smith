import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:lock_smith_car_service/routes/app_routes.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:lock_smith_car_service/core/constants/app_colors.dart';
import 'package:lock_smith_car_service/core/constants/app_text_style.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_button.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_text_field.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shimmer/shimmer.dart';

import '../../../gen/assets.gen.dart';
import '../../widgets/custom_image_container.dart';
import '../../widgets/job_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  CalendarFormat _calendarFormat = CalendarFormat.week;
  bool _isExpanded = false;

  @override
  void initState() {
    super.initState();
    _selectedDay = DateTime.now(); // Auto-select today
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: CustomScrollView(
        
          slivers: [
            SliverAppBar(
              toolbarHeight: 70,
              surfaceTintColor: Colors.transparent,
              backgroundColor: Colors.white,
              elevation: 0,
              title: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: Image.asset(
                      "assets/images/logo.png",
                      width: 100,
                      height: 46,
                      fit: BoxFit.cover,
                    ),
                  ),
        
                ],
              ),
              centerTitle: false,
              leading: null,
              actions: [
                OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    shape: const CircleBorder(),
                    padding: const EdgeInsets.all(16),
                    side: const BorderSide(color: AppColors.red500, width: 1),
                  ),
                  child: const Icon(Icons.notifications, color: AppColors.red500
                      , size: 25),
                ),
                const SizedBox(width: 20),
                Padding(
                  padding: const EdgeInsets.only(right: 20),
                  child: CustomCachedImage(
                    imageUrl: "https://static.vecteezy.com/system/resources/previews/002/002/403/large_2x/man-with-beard-avatar-character-isolated-icon-free-vector.jpg",
                    height: 60,
                    width: 60,
                    isCircle: true,
                  ),
                ),
              ],
              floating: true,
              snap: false,
            ),
        
        
        
        
        // 🔹 1. Calendar Section → wrapped in SliverToBoxAdapter
            SliverToBoxAdapter(
              child: Container(
                color: Colors.white,
                margin: const EdgeInsets.all(8),
                child: Column(
                  children: [
                    // Calendar Header with Expand/Collapse Button
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: Colors.grey[300]!,
                          width: 1,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _isExpanded ? "Monthly View" : 'Weekly View',
                                style: AppTextStyle.sub_h4_16(color: Colors.black),
                              ),
                              if (_selectedDay != null)
                                Text(
                                  'Selected: ${_selectedDay!.day}/${_selectedDay!.month}/${_selectedDay!.year}',
                                  style: AppTextStyle.body_4_10(color: AppColors.red500),
                                ),
                            ],
                          ),
                          IconButton(
                            icon: Icon(
                              _isExpanded ? Icons.expand_less : Icons.expand_more,
                              color: AppColors.red500,
                              size: 28,
                            ),
                            onPressed: () {
                              setState(() {
                                _isExpanded = !_isExpanded;
                                _calendarFormat = _isExpanded
                                    ? CalendarFormat.month
                                    : CalendarFormat.week;
                              });
                            },
                          ),
                        ],
                      ),
                    ),
        
                    const SizedBox(height: 8),
        
                    // Animated Calendar Container
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeIn,
                      height: _isExpanded ? 340 : 100,
                      child: SingleChildScrollView(
                        physics: const NeverScrollableScrollPhysics(),
                        child: Container(
                          color: Colors.white,
                          padding: const EdgeInsets.all(8),
                          child: TableCalendar(
                            firstDay: DateTime(2024, 1, 1),
                            lastDay: DateTime(2030, 12, 31),
                            focusedDay: _focusedDay,
                            calendarFormat: _calendarFormat,
                            selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                            onDaySelected: (selectedDay, focusedDay) {
                              setState(() {
                                _selectedDay = selectedDay;
                                _focusedDay = focusedDay;
                              });
                            },
                            onFormatChanged: (format) {
                              setState(() => _calendarFormat = format);
                            },
                            onPageChanged: (focusedDay) {
                              _focusedDay = focusedDay;
                            },
                            daysOfWeekVisible: _isExpanded,
                            headerStyle: HeaderStyle(
                              formatButtonVisible: false,
                              titleCentered: !_isExpanded,
                              titleTextStyle: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                              leftChevronIcon: _isExpanded
                                  ? const Icon(Icons.chevron_left)
                                  : const SizedBox.shrink(),
                              rightChevronIcon: _isExpanded
                                  ? const Icon(Icons.chevron_right)
                                  : const SizedBox.shrink(),
                            ),
                            calendarStyle: CalendarStyle(
                              selectedDecoration: BoxDecoration(
                                color: AppColors.red500,
                                shape: BoxShape.circle,
                              ),
                              todayDecoration: BoxDecoration(
                                color: AppColors.red500.withOpacity(0.3),
                                shape: BoxShape.circle,
                              ),
                              outsideDaysVisible: false,
                              weekendTextStyle: const TextStyle(color: Colors.black54),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        
            // 🔹 2. Spacing between sections
            const SliverToBoxAdapter(
              child: SizedBox(height: 16),
            ),
        
            // 🔹 3. Job Cards List → use SliverList
            SliverList(
              delegate: SliverChildBuilderDelegate(
                    (context, index) {
                  return JobCard(
                    selectedDay: _selectedDay,
                    onTap: () {
                      Get.toNamed(AppRoutes.jobDetails);
                    },
                  );
                },
                childCount: 4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

