import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lock_smith_car_service/core/utils/date_parser.dart';
import 'package:lock_smith_car_service/data/all_jobs_model.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_style.dart';
import 'custom_button.dart';

class JobCard extends StatelessWidget {


  const JobCard({
    super.key,

    required this.onTap,
    required this.job,



  });


  final VoidCallback onTap;
  final  Job  job;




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
                    job.postedAgo,
                    style: AppTextStyle.body_4_10(),
                  ),
                  Text(
                    "Time left :${job.countDown}",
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
                    job.vrn,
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
                    job.discovered,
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
                    "Company:",
                    style:
                    AppTextStyle.sub_h4_16(color: Colors.black),
                  ),
                  Text(
                    job.company?.company_name ?? "N/A",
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
                    job.location,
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
                  Text(DateParserHelper.toFriendlyDate(job.dateLine),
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