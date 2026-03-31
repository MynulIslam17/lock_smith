import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_style.dart';
import '../../controllers/notification/notification_contoller.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final NotificationController _controller = Get.find<NotificationController>();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _controller.fetchNotifications(); // Initial API call

    // Pagination listener
    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
              _scrollController.position.maxScrollExtent - 100 &&
          !_controller.isMoreLoading &&
          _controller.hasMoreNotifications) {
        _controller.fetchNotifications(isLoadMore: true);
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios,
            color: AppColors.black500,
            size: 20,
          ),
          onPressed: () => Get.back(),
        ),
        title: Text(
          "Notification",
          style: AppTextStyle.h5_20_600(color: AppColors.black500),
        ),
        centerTitle: true,
      ),
      body: GetBuilder<NotificationController>(
        builder: (controller) {
          if (controller.isLoading && !controller.hasNotifications) {
            // Initial loading
            return _buildShimmerNotification();
          }

          if (controller.errorMessage != null && !controller.hasNotifications) {
            // Error message
            return Center(child: Text(controller.errorMessage!));
          }

          return RefreshIndicator(
            color: AppColors.red500,
            onRefresh: () => controller.refreshNotifications(),
            child: ListView.separated(
              controller: _scrollController,
              padding: EdgeInsets.zero,
              itemCount:
                  controller.notifications.length +
                  (controller.isMoreLoading ? 1 : 0),
              separatorBuilder: (context, index) => const Divider(
                color: AppColors.black50,
                thickness: 1,
                height: 1,
              ),
              itemBuilder: (context, index) {
                if (index < controller.notifications.length) {
                  final notification = controller.notifications[index];
                  return _notificationTile(notification);
                } else {
                  // Show loading at bottom when fetching more
                  return const Padding(
                    padding: EdgeInsets.all(16),
                    child:Center(
                      child: SpinKitThreeBounce(
                        color: AppColors.red500,
                        size: 24,
                      ),
                    ),
                  );
                }
              },
            ),
          );
        },
      ),
    );
  }


  /// Notification Tile Widget
  Widget _notificationTile(notification) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Circular Icon
          Container(
            width: 48,
            height: 48,
            decoration: const BoxDecoration(
              color: AppColors.red500,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.notifications,
              color: Colors.white,
              size: 24,
            ),
          ),
          const SizedBox(width: 14),

          // Text Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title: Slightly larger and bold for prominence
                Text(
                  notification.title ?? 'No Title',
                  style: AppTextStyle.sub_h4_16(color: AppColors.black500).copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                    height: 1.2,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),

                // Description: Standard body size with a softer color
                Text(
                  notification.description ?? 'No Description provided',
                  style: AppTextStyle.body_3_12(color: AppColors.black300).copyWith(
                    height: 1.4,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),

                // Time/Date: Smallest and subtle
                Text(
                  notification.published ?? '',
                  style: AppTextStyle.body_4_10(color: AppColors.black200),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// notification shimmer
  Widget _buildShimmerNotification() {
    return ListView.builder(
      itemCount: 10,
      padding: const EdgeInsets.all(16),
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Shimmer.fromColors(
            baseColor: Colors.grey.shade300,
            highlightColor: Colors.grey.shade100,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 120,
                        height: 16,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        width: double.infinity,
                        height: 12,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Container(
                        width: 180,
                        height: 12,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}




