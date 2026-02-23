import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_text_field.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_style.dart';
import '../../../core/utils/date_parser.dart';
import '../../../data/job_payment_history_model.dart';
import '../../../gen/assets.gen.dart';
import '../../../routes/app_routes.dart';
import '../../controllers/ profile/job_payment_history_controller.dart';
import '../../widgets/custom_button.dart';

class JobPaymentHistoryScren extends StatefulWidget {
  const JobPaymentHistoryScren({super.key});

  @override
  State<JobPaymentHistoryScren> createState() => _JobPaymentHistoryScrenState();
}

class _JobPaymentHistoryScrenState extends State<JobPaymentHistoryScren> {
  final JobPaymentHistoryController controller = Get.find<JobPaymentHistoryController>();
  final searchController = TextEditingController();


  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.getPaymentHistory();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Job Payment History"),
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(Icons.arrow_back_ios),
        ),
        centerTitle: true,
      ),
      body: GetBuilder<JobPaymentHistoryController>(
        builder: (controller) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Column(
              children: [
                // Search bar - always visible
                CustomTextField(
                  controller: searchController,
                  hintText: "Search jobs",
                  prefixIcon: const Icon(Icons.search, color: AppColors.red500),

                  suffixIcon: searchController.text.isNotEmpty
                      ? IconButton(
                    icon:  Icon(Icons.cancel, color: AppColors.red500),
                    onPressed: () {
                      searchController.clear(); // Clear the text
                      controller.clearSearch();
                      controller.getPaymentHistory();
                      setState(() {});
                    },
                  )
                      : null,
                  onChanged: (value) {
                    setState(() {}); // Triggers the build to check searchController.text.isNotEmpty
                    controller.onSearchChanged(value);
                  },
                ),
                const SizedBox(height: 16),

                // Content Area
                Expanded(
                  child: _buildContent(controller),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildContent(JobPaymentHistoryController controller) {
    // Loading State
    if (controller.isLoading) {
      return Center(
        child: SpinKitWave(
          color: AppColors.red500,
          size: 20,
        ),
      );
    }

    // Error State
    if (controller.errorMessage != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 60, color: Colors.grey),
            const SizedBox(height: 16),
            Text(
              controller.errorMessage!,
              style: TextStyle(color: Colors.grey[600], fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                controller.getPaymentHistory();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.red500,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
              ),
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    // Empty State
    final items = controller.paymentHistoryResponse?.data?.items ?? [];
    if (items.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.receipt_long_outlined, size: 60, color: Colors.grey),
            const SizedBox(height: 16),
            Text(
              "No payment history found",
              style: TextStyle(color: Colors.grey[600], fontSize: 16),
            ),
          ],
        ),
      );
    }

    // Success State with Data
    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) {
        final payment = items[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: buildInvoiceCard(context, payment),
        );
      },
    );
  }

  Widget buildInvoiceCard(BuildContext context, PaymentHistoryItem payment) {
    final job = payment.job;
    final sender = payment.sender;

    // Format dates using the same helper
    String formatDate(DateTime? date) {
      return DateParserHelper.toFriendlyDate(date);
    }

    return Card(
      color: Colors.white,
      elevation: 3,
      shadowColor: Colors.black12,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// 1. Header Section
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: sender.companyLogo.isNotEmpty
                      ? Image.network(
                    sender.companyLogo,
                    width: 35,
                    height: 35,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const Icon(Icons.business, size: 35),
                  )
                      : const Icon(Icons.business, size: 35),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        sender.companyName,
                        style: AppTextStyle.body_2_14(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        sender.email,
                        style: AppTextStyle.body_3_12(color: Colors.black.withOpacity(0.5)),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),

                // Payment Amount Pill (matching green style from JobStatusCard)
                Expanded(
                  flex: 2,
                  child: Container(
                    height: 50,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.green),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.currency_pound, color: Colors.green, size: 20),
                          const SizedBox(width: 8),
                          Flexible(
                            child: Text(
                              "${payment.mechanicTotal.toStringAsFixed(0)}",
                              style: AppTextStyle.body_3_12(color: Colors.green)
                                  .copyWith(fontWeight: FontWeight.bold),
                              maxLines: 2,
                              textAlign: TextAlign.center,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const Divider(height: 1, thickness: 1),

          /// 2. Info Section
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: _buildLabelValue(
                        "Attend Date",
                        formatDate(job.attendDate),
                        Icons.calendar_today_outlined,
                      ),
                    ),
                    const SizedBox(width: 24),
                    Expanded(
                      child: _buildLabelValue(
                        "Deadline Date",
                        formatDate(job.dateLine),
                        Icons.calendar_today_outlined,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: _buildLabelValue("VRN", job.vrn, Icons.layers_outlined),
                    ),
                    const SizedBox(width: 24),
                    Expanded(
                      child: _buildLabelValue("Make", job.discovered, Icons.directions_car_filled_outlined),
                    ),
                    const SizedBox(width: 24),
                    Expanded(
                      child: _buildLabelValue("Model", job.model, Icons.directions_car_filled_outlined),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const Divider(height: 1, thickness: 1),

          /// 3. Footer Button
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: SizedBox(
              width: double.infinity,
              child: CustomButton(
                backgroundColor: AppColors.green500,
                text: "View Invoice",
                height: 48,
                borderRadius: 8,
                onPressed: () {
                  // -- go to get single invoice
                  Get.toNamed(AppRoutes.jobInvoice, arguments: payment.id);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

// Reusable label-value builder (matching JobStatusCard style)
  Widget _buildLabelValue(String label, String value, IconData icon) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyle.body_3_12().copyWith(fontWeight: FontWeight.bold),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Icon(icon, size: 14, color: Colors.black54),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                value.isEmpty ? "N/A" : value,
                style: AppTextStyle.body_4_10().copyWith(fontSize: 11),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ],
    );
  }
}