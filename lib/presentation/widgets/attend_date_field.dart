import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_style.dart';

class AttendDateField extends StatelessWidget {
  const AttendDateField({
    super.key,
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label
        Text(
          label,
          style: AppTextStyle.sub_h4_16(
            color: AppColors.black500,
          ),
        ),

        const SizedBox(height: 10),

        // Value Container
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.grey.withOpacity(0.2),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: Colors.grey.withOpacity(0.2),
              width: 0.8,
            ),
          ),
          child: Row(
            children: [
              Icon(
                Icons.calendar_month,
                size: 18,
                color: AppColors.black400,
              ),
              const SizedBox(width: 8),
              Text(
                value,
                style: AppTextStyle.body_4_10(
                  color: AppColors.black300,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}