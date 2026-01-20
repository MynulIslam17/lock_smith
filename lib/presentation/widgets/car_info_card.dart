

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lock_smith_car_service/core/constants/app_colors.dart';
import 'package:lock_smith_car_service/core/constants/app_text_style.dart';
import '../../../gen/assets.gen.dart';

class CarInfoCard extends StatelessWidget {
  final String vrn;
  final String vin;
  final String make;
  final String model;
  final String jobType;
  final String keyType;

  const CarInfoCard({
    super.key,
    required this.vrn,
    required this.vin,
    required this.make,
    required this.model,
    required this.jobType,
    required this.keyType,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Card(
        color: AppColors.red50,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: AppColors.red100,
            width: 0.8,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // VRN
              _buildDetailRow(title: "VRN", icon: Assets.icons.vrn, value: vrn),
              const SizedBox(height: 20),

              // VIN
              _buildDetailRow(title: "VIN", icon: Assets.icons.vrn, value: vin),
              const SizedBox(height: 20),

              // Make & Model
              Row(
                children: [
                  Expanded(
                    child: _buildDetailColumn(
                      title: "Make",
                      icon: Assets.icons.car,
                      value: make,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildDetailColumn(
                      title: "Model",
                      icon: Assets.icons.car,
                      value: model,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Job Type & Key Type
              Row(
                children: [
                  Expanded(
                    child: _buildDetailColumn(
                      title: "Job Type",
                      icon: Assets.icons.key,
                      value: jobType,
                      iconSize: 16,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildDetailColumn(
                      title: "Key Type",
                      icon: Assets.icons.key,
                      value: keyType,
                      iconSize: 16,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow({
    required String title,
    required String value,
    required String icon,
    double iconSize = 20,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTextStyle.sub_h4_16(
            color: AppColors.black500,
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            SvgPicture.asset(
              icon,
              color: AppColors.black500,
              width: iconSize,
              height: iconSize,
            ),
            const SizedBox(width: 8),
            Text(
              value,
              style: AppTextStyle.body_2_14(
                color: AppColors.black300,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDetailColumn({
    required String title,
    required String value,
    required String icon,
    double iconSize = 30,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTextStyle.sub_h4_16(
            color: AppColors.black500,
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            SvgPicture.asset(
              icon,
              color: AppColors.black500,
              width: iconSize,
              height: iconSize,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                value,
                style: AppTextStyle.body_2_14(
                  color: AppColors.black300,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ],
    );
  }
}