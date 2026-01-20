import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_style.dart';
import 'custom_button.dart';

class JobCard extends StatelessWidget {
  const JobCard({
    super.key,
    required this.selectedDay,
    required this.onTap



  });

  final DateTime ? selectedDay;
  final VoidCallback onTap;



  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Card(
        color: Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Posted 4 hours ago",
                    style: AppTextStyle.body_4_10(),
                  ),
                  Text(
                    "3d: 12h: 20m",
                    style: AppTextStyle.body_4_10(
                      color: AppColors.red500,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "VRN:",
                    style:
                    AppTextStyle.sub_h4_16(color: Colors.black),
                  ),
                  Text(
                    "101",
                    style:
                    AppTextStyle.sub_h4_16(color: Colors.black),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "MAKE:",
                    style:
                    AppTextStyle.sub_h4_16(color: Colors.black),
                  ),
                  Text(
                    "BMW",
                    style:
                    AppTextStyle.sub_h4_16(color: Colors.black),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "TECHNICIAN:",
                    style:
                    AppTextStyle.sub_h4_16(color: Colors.black),
                  ),
                  Text(
                    "Imran khan",
                    style:
                    AppTextStyle.sub_h4_16(color: Colors.black),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "LOCATION:",
                    style:
                    AppTextStyle.sub_h4_16(color: Colors.black),
                  ),
                  Text(
                    "demra,dhaka",
                    style:
                    AppTextStyle.sub_h4_16(color: Colors.black),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Job Deadline:",
                    style:
                    AppTextStyle.sub_h4_16(color: Colors.black),
                  ),
                  Text(
                    selectedDay != null
                        ? '${selectedDay!.day}-${selectedDay!.month}-${selectedDay!.year}'
                        : "2-02-26",
                    style: AppTextStyle.sub_h4_16(
                      color: AppColors.red500,
                      //  fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),
              CustomButton(
                text: "View Job",
                height: 37,
                borderRadius: 5,
                onPressed: onTap
              ),
            ],
          ),
        ),
      ),
    );
  }
}