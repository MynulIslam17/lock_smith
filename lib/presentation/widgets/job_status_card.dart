import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lock_smith_car_service/core/utils/date_parser.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_style.dart';
import '../../core/utils/status.dart';
import '../../data/my_jobs_model.dart';
import '../../gen/assets.gen.dart';
import 'custom_image_container.dart';
import 'custom_button.dart';

class JobStatusCard extends StatelessWidget {
  const JobStatusCard({
    super.key,
    required this.status,
    required this.onTap,
    this.btnText = "View Details",
    this.job,
  });

  final jobStatus status;
  final VoidCallback onTap;
  final String? btnText;
  final JobModel? job;

  @override
  Widget build(BuildContext context) {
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
                  child: CustomCachedImage(
                    width: 35,
                    height: 35,
                    imageUrl: job?.profileUrl ?? "",
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        job?.companyName ?? "Unknown Company",
                        style: AppTextStyle.body_2_14(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        job?.location ?? "Location N/A",
                        style: AppTextStyle.body_3_12(color: Colors.black.withOpacity(0.5)),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),

                // Conditional Logic for Top Right UI
                if (status == jobStatus.completed) ...[
                  JobStatusPill(
                    text: "${job?.offeredPrice ?? 0}",
                    icon: Icons.currency_pound,
                    textColor: Colors.green,
                    borderColor: Colors.green,
                    flex: 2,
                  ),
                ] else if (status == jobStatus.incompleted) ...[
                  Expanded(
                    flex: 2,
                    child: Center(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "Reason incomplete:",
                            style: AppTextStyle.body_4_10(color: Colors.black)
                                .copyWith(fontWeight: FontWeight.bold, fontSize: 11),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            // Safely access the first issue if it exists
                            job?.uncompletedIssues.isNotEmpty == true
                                ? job!.uncompletedIssues[0].issueType
                                : "N/A",
                            style: AppTextStyle.body_4_10(color: Colors.black54),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ),
                ] else if (status == jobStatus.pending || status == jobStatus.inProgress)...[
                  // Default for Pending, InProgress, and Rejected
                  Expanded(
                    flex: 3,
                    child: Align(
                      alignment: Alignment.topRight,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: AppColors.red500.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          job?.countDown ?? "N/A",
                          style: AppTextStyle.body_3_12(color: AppColors.red500),
                        ),
                      ),
                    ),
                  ),
                ]
              ],
            ),
          ),

          const Divider(height: 1, thickness: 1),

          /// 2. Info Section (API Integrated)
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: _buildLabelValue(
                          "Attend Date",
                          DateParserHelper.toFriendlyDate(job?.attendDate),
                          Icons.calendar_today_outlined
                      ),
                    ),
                    const SizedBox(width: 24),
                    Expanded(
                      child: _buildLabelValue(
                          "Deadline Date",
                          DateParserHelper.toFriendlyDate(job?.deadlineDate),
                          Icons.calendar_today_outlined
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: _buildLabelValue("VRN", job?.vrn ?? "N/A", Icons.layers_outlined),
                    ),
                    const SizedBox(width: 24),
                    Expanded(
                      child: _buildLabelValue("Make", job?.make ?? "N/A", Icons.directions_car_filled_outlined),
                    ),
                    const SizedBox(width: 24),
                    Expanded(
                      child: _buildLabelValue("Model", job?.model ?? "N/A", Icons.directions_car_filled_outlined),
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
                backgroundColor: status == jobStatus.completed ? AppColors.green500 : AppColors.red500,
                text: btnText ?? "View Details",
                height: 48,
                borderRadius: 8,
                onPressed: onTap,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Reusable label-value builder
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



class JobStatusPill extends StatelessWidget {
  final String text;
  final IconData icon;
  final Color textColor;
  final Color borderColor;
  final int flex;

  const JobStatusPill({
    super.key,
    required this.text,
    required this.icon,
    required this.textColor,
    required this.borderColor,
    this.flex = 2,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: flex,
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          border: Border.all(color: borderColor),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: textColor, size: 20),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  text,
                  style: AppTextStyle.body_3_12(color: textColor)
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
    );
  }
}