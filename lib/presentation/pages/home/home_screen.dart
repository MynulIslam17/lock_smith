import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:lock_smith_car_service/presentation/controllers/jobs/all_jobs_controller.dart';

import 'package:lock_smith_car_service/routes/app_routes.dart';
import 'package:lottie/lottie.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:lock_smith_car_service/core/constants/app_colors.dart';
import 'package:lock_smith_car_service/core/constants/app_text_style.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_button.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_text_field.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shimmer/shimmer.dart';

import '../../../core/storage/auth_controller.dart';
import '../../../core/utils/date_parser.dart';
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

  final authController = Get.find<AuthController>();
  final allJobsController = Get.find<AllJobsController>();

  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _selectedDay = DateTime.now(); // Auto-select today

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent * 0.9) {
        final formattedDate = DateParserHelper.toApiDate(_selectedDay);
        allJobsController.fetchAllJobs(
          date: formattedDate.isNotEmpty ? formattedDate : null,
          isLoadMore: true, // Trigger pagination logic
        );
      }
    });

    loadJobsForDate();
  }
  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  ///loads jobs for data

  Future<void> loadJobsForDate() async {
    final formattedDate = DateParserHelper.toApiDate(_selectedDay);

    await allJobsController.fetchAllJobs(
      date: formattedDate.isNotEmpty ? formattedDate : null,

    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: CustomScrollView(
          controller: _scrollController,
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
                  onPressed: () {
                    Get.toNamed(AppRoutes.notification);
                  },
                  style: OutlinedButton.styleFrom(
                    shape: const CircleBorder(),
                    padding: const EdgeInsets.all(16),
                    side: const BorderSide(color: AppColors.red500, width: 1),
                  ),
                  child: const Icon(
                    Icons.notifications,
                    color: AppColors.red500,
                    size: 25,
                  ),
                ),
                const SizedBox(width: 20),
                Padding(
                  padding: const EdgeInsets.only(right: 20),
                  child: CustomCachedImage(
                    imageUrl: authController.userModel?.profileUrl,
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
                        border: Border.all(color: Colors.grey[300]!, width: 1),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _isExpanded ? "Monthly View" : 'Weekly View',
                                style: AppTextStyle.sub_h4_16(
                                  color: Colors.black,
                                ),
                              ),
                              if (_selectedDay != null)
                                Text(
                                  'Selected: ${_selectedDay!.day}/${_selectedDay!.month}/${_selectedDay!.year}',
                                  style: AppTextStyle.body_4_10(
                                    color: AppColors.red500,
                                  ),
                                ),
                            ],
                          ),
                          IconButton(
                            icon: Icon(
                              _isExpanded
                                  ? Icons.expand_less
                                  : Icons.expand_more,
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
                            selectedDayPredicate: (day) =>
                                isSameDay(_selectedDay, day),
                            onDaySelected: (selectedDay, focusedDay) {
                              setState(() {
                                _selectedDay = selectedDay;
                                _focusedDay = focusedDay;

                              });

                              loadJobsForDate(); // ✅ Load new date immediately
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
                              weekendTextStyle: const TextStyle(
                                color: Colors.black54,
                              ),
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
            const SliverToBoxAdapter(child: SizedBox(height: 16)),

            // 🔹 3. Job Cards List → use SliverList
            GetBuilder<AllJobsController>(builder: (controller){


              // LOADING STATE (Initial)
              if (controller.isLoading) {
                return SliverToBoxAdapter(
                  child: Column(
                    children: List.generate(2, (index) => _buildShimmerCard()),
                  ),
                );
              }

              //ERROR STATE
              if (controller.errorMessage != null) {
                return SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        Icon(Icons.error_outline, size: 64, color: Colors.red),
                        const SizedBox(height: 16),
                        Text(
                          'Failed to load jobs',
                          style:AppTextStyle.body_2_14(color: AppColors.red500),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          controller.errorMessage!,
                          style: AppTextStyle.body_4_10(color: Colors.grey),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 24),
                        ElevatedButton(
                          onPressed: loadJobsForDate,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.red500,
                            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                          ),
                          child: const Text('Retry', style: TextStyle(color: Colors.white)),
                        ),
                      ],
                    ),
                  ),
                );
              }

              // Empty STATE
              if(!controller.isLoading && !controller.hasJobs){

                return SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: Column(
                      children: [

                      Lottie.asset(
                      'assets/lottie/empty.json',
                      width: 250,
                      height: 250,
                      fit: BoxFit.fill,
                    ),

                        const SizedBox(height: 20,),


                        Text(
                          'No jobs found',
                          style:AppTextStyle.sub_h4_16(color: AppColors.red500),
                          textAlign: TextAlign.center,
                        ),


                      ],
                    ),
                  ),
                );


              }





              // Success STATE with Pagination Spinner
              return SliverMainAxisGroup(
                slivers: [
                  // 1. The main list of jobs
                  SliverList(
                    delegate: SliverChildBuilderDelegate(
                          (context, index) {
                        final job = controller.jobs[index];
                        return JobCard(
                          job: job,
                          onTap: () {
                            Get.toNamed(AppRoutes.jobDetails, arguments: job);
                          },
                        );
                      },
                      childCount: controller.jobs.length,
                    ),
                  ),

                  // 2. The Pagination Spinner (Appears when fetching page 2, 3, etc.)
                  if (controller.isMoreLoading)
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        child: Center(
                          child: SpinKitThreeBounce(
                            color: AppColors.red500,
                            size: 24,
                          ),
                        ),
                      ),
                    ),

                  // 3. Extra bottom padding to ensure user can scroll past the last card
                  const SliverToBoxAdapter(
                    child: SizedBox(height: 50),
                  ),
                ],
              );




            })
          ],
        ),
      ),
    );
  }


  // ✅ SHIMMER CARD (professional skeleton loader)
  Widget _buildShimmerCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Shimmer.fromColors(
        baseColor: Colors.grey[300]!,
        highlightColor: Colors.grey[100]!,
        child: Container(
          height: 270,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey[200]!, width: 1),
          ),
          child: Row(
            children: [
              Container(
                width: 80,
                height: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: const BorderRadius.horizontal(
                    left: Radius.circular(16),
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 120,
                        height: 16,
                        color: Colors.grey[200],
                      ),
                      const SizedBox(height: 8),
                      Container(
                        width: 80,
                        height: 12,
                        color: Colors.grey[200],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }




}
