import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:lock_smith_car_service/core/constants/app_text_style.dart';
import 'package:lock_smith_car_service/core/utils/status.dart';
import 'package:lock_smith_car_service/presentation/controllers/jobs/my_jobs_controller.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_text_field.dart';
import 'package:lock_smith_car_service/routes/app_routes.dart';
import 'package:lottie/lottie.dart';
import '../../../core/constants/app_colors.dart';
import '../../widgets/custom_tabbar.dart';
import '../../widgets/job_status_card.dart';

class MyJobsScreen extends StatefulWidget {
  const MyJobsScreen({super.key});

  @override
  State<MyJobsScreen> createState() => _MyJobsScreenState();
}

class _MyJobsScreenState extends State<MyJobsScreen>
    with TickerProviderStateMixin {
  final myJobsController = Get.find<MyJobsController>();
  late TabController _tabController;
  final searchControler = TextEditingController();

  final ScrollController _scrollController = ScrollController();

  // SINGLE SOURCE OF TRUTH: Define tabs ONCE using your enum
  static const List<jobStatus> _tabs = [
    jobStatus.pending,
    jobStatus.inProgress,
    jobStatus.completed,
    jobStatus.incompleted,
    jobStatus.rejected,
  ];

  // Helper: Get display label for tab bar pills
  String _getTabLabel(jobStatus status) {
    switch (status) {
      case jobStatus.pending:
        return 'Req Pending';
      case jobStatus.inProgress:
        return 'In progress';
      case jobStatus.completed:
        return 'Completed';
      case jobStatus.incompleted:
        return 'Incomplete';
      case jobStatus.rejected:
        return 'Rejected';
    }
  }

  // ✅ Helper: Get header label for job count
  String _getHeaderLabel(jobStatus status) {
    switch (status) {
      case jobStatus.pending:
        return 'Total Req Pending';
      case jobStatus.inProgress:
        return 'Total In progress';
      case jobStatus.completed:
        return 'Total Completed';
      case jobStatus.incompleted:
        return 'Total Incomplete';
      case jobStatus.rejected:
        return 'Total Req Rejected';
    }
  }

  // Helper: Convert API status string → enum
  jobStatus _mapStatusStringToEnum(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return jobStatus.pending;
      case 'in_progress':
        return jobStatus.inProgress;
      case 'completed':
        return jobStatus.completed;
      case 'incomplete':
      case 'in_completed':
        return jobStatus.incompleted;
      case 'rejected':
        return jobStatus.rejected;
      default:
        return jobStatus.pending;
    }
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabs.length, vsync: this);


    // Pagination Listener
    _scrollController.addListener(() {
      // If user scrolls to 90% of the content height
      if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent * 0.9) {
        final currentStatus = _tabs[_tabController.index];
        // Trigger load more
        myJobsController.fetchJobs(getJobStatus(currentStatus), isLoadMore: true);
      }
    });


    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        searchControler.clear();
        _fetchJobsForTab(_tabController.index);
        // Reset scroll position when switching tabs
        if (_scrollController.hasClients) {
          _scrollController.jumpTo(0);
        }
        setState(() {});
      }
    });
    _fetchJobsForTab(0); // Initial load
  }

  @override
  void dispose() {
    _tabController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _fetchJobsForTab(int index) {
    final status = _tabs[index];
    myJobsController.fetchJobs(getJobStatus(status));
  }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) => [
            SliverAppBar(
              title: const Text('My Jobs'),
              centerTitle: true,
              pinned: false,
              floating: true,
              backgroundColor: Colors.white,
              surfaceTintColor: Colors.transparent,
              expandedHeight: 60,
            ),
            SliverPersistentHeader(
              pinned: true,
              delegate: _SliverTabBarDelegate(
                child: Container(
                  color: Colors.white,
                  child: CustomPillTabBar(
                    tabController: _tabController,
                    tabs: _tabs.map((status) => _getTabLabel(status)).toList(),
                  ),
                ),
              ),
            ),
          ],

          body: Builder(
            builder: (context) {
              // Get current status based on tab index
              final currentStatus = _tabs[_tabController.index];
              final headerLabel = _getHeaderLabel(currentStatus);

              return RefreshIndicator(
                color: AppColors.red500,
                onRefresh: () async {
                  // Use the currentStatus derived above
                  await myJobsController.fetchJobs(getJobStatus(currentStatus));
                },
                child: _buildJobList(currentStatus, headerLabel),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildJobList(jobStatus status, String label) {
    return GetBuilder<MyJobsController>(
      builder: (controller) {
        final jobs = controller.myJobs;
        final totalJobs = controller.pagination?.totalResults;

        return CustomScrollView(
          controller: _scrollController,
          slivers: [
            // Header (always visible)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "$label (${controller.isLoading ? "_" : totalJobs})",
                      style: AppTextStyle.sub_h3_18(),
                    ),
                    const SizedBox(height: 16),
                    CustomTextField(
                      controller: searchControler,
                      hintText: "Search jobs",
                      prefixIcon: const Icon(Icons.search, color: AppColors.red500),
                      onChanged: (value) {
                        setState(() {});
                        controller.onSearchChanged(value, getJobStatus(status));
                      },
                      suffixIcon: searchControler.text.isEmpty
                          ? null
                          : IconButton(
                              onPressed: () {
                                searchControler.clear();

                                controller.clearSearch();

                                controller.fetchJobs(getJobStatus(status));

                                setState(() {});
                              },
                              icon: Icon(Icons.cancel, color: AppColors.red500),
                            ),
                    ),
                  ],
                ),
              ),
            ),

            // Content area states
            if (controller.isLoading) ...[
              SliverFillRemaining(
                child: Center(child: SpinKitWave(color: Colors.red, size: 20)),
              ),
            ] else if (!controller.isLoading && !controller.hasJobs) ...[
              SliverFillRemaining(
                hasScrollBody: false,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Lottie.asset(
                        'assets/lottie/empty.json',
                        width: 250,
                        height: 250,
                      ),
                      const SizedBox(height: 20),
                      Text(
                        'No jobs found',
                        style: AppTextStyle.sub_h4_16(color: AppColors.red500),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
            ] else if (controller.errorMessage != null) ...[
              SliverFillRemaining(
                hasScrollBody: false,
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.error_outline, size: 64, color: Colors.red),
                      const SizedBox(height: 16),
                      Text(
                        'Failed to load jobs',
                        style: AppTextStyle.body_2_14(color: AppColors.red500),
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
                        onPressed: () => _fetchJobsForTab(_tabController.index),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.red500,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 32,
                            vertical: 12,
                          ),
                        ),
                        child: const Text(
                          'Retry',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ] else ...[
              // 1. Existing list of jobs
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate((context, index) {
                    final job = jobs[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: JobStatusCard(
                        job: job,
                        status: _mapStatusStringToEnum(job.status),
                        onTap: () {
                          if (status == jobStatus.pending) {
                            Get.toNamed(
                              AppRoutes.myAttemptJobDetails,
                              arguments: {
                                "job": job,
                                "status": jobStatus.pending,
                              },
                            );
                          } else if (status == jobStatus.inProgress) {
                            Get.toNamed(
                              AppRoutes.myAttemptJobDetails,
                              arguments: {
                                "job": job,
                                "status": jobStatus.inProgress,
                              },
                            );
                          } else if (status == jobStatus.completed) {
                            Get.toNamed(
                              AppRoutes.myAttemptJobDetails,
                              arguments: {
                                "job": job,
                                "status": jobStatus.completed,
                              },
                            );
                          } else if (status == jobStatus.incompleted) {
                            Get.toNamed(
                              AppRoutes.myAttemptJobDetails,
                              arguments: {
                                "job": job,
                                "status": jobStatus.incompleted,
                              },
                            );
                          } else {
                            Get.toNamed(
                              AppRoutes.myAttemptJobDetails,
                              arguments: {
                                "job": job,
                                "status": jobStatus.rejected,
                              },
                            );
                          }
                        },
                      ),
                    );
                  }, childCount: jobs.length),
                ),
              ),

              // 2. Pagination Loader (Appears at the very bottom)
              if (controller.isMoreLoading)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    child: Center(
                      child: SpinKitThreeBounce(
                        color: AppColors.red500,
                        size: 20,
                      ),
                    ),
                  ),
                ),

              // 3. Bottom spacing so the last card doesn't touch the edge
              const SliverToBoxAdapter(
                child: SizedBox(height: 30),
              ),
            ],
          ],
        );
      },
    );
  }
}

class _SliverTabBarDelegate extends SliverPersistentHeaderDelegate {
  final Widget child;
  final double height;

  _SliverTabBarDelegate({required this.child, this.height = 55});

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) => SizedBox.expand(child: child);

  @override
  double get maxExtent => height;
  @override
  double get minExtent => height;
  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) =>
      false;
}
