// lib/presentation/widgets/key_source_card.dart

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lock_smith_car_service/core/constants/app_colors.dart';
import 'package:lock_smith_car_service/core/constants/app_text_style.dart';
import '../../../gen/assets.gen.dart';

class KeySourceCard extends StatelessWidget {
  final String keySourceValue;
  final String stockLotNo;
  final String poNo;

  const KeySourceCard({
    super.key,
    required this.keySourceValue,
    required this.stockLotNo,
    required this.poNo,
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
              Text(
                "Key Source",
                style: AppTextStyle.sub_h4_16(
                  color: AppColors.black500,
                ),
              ),
              const SizedBox(height: 14),
              _buildKeyValueRow(
                icon: Assets.icons.danger,
                value: keySourceValue,
                iconSize: 22,
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: _buildDetailsColumn(
                      title: "Stock/Lot No",
                      value: stockLotNo,
                      icon: Assets.icons.work,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildDetailsColumn(
                      title: "PO No",
                      value: poNo,
                      icon: Assets.icons.work,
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

  Widget _buildKeyValueRow({
    required String icon,
    required String value,
    double iconSize = 25,
  }) {
    return Row(
      children: [
        SvgPicture.asset(
          icon,
          color: AppColors.black500,
          width: iconSize,
          height: iconSize,
        ),
        const SizedBox(width: 10),
        Text(
          value,
          style: AppTextStyle.body_2_14(
            color: AppColors.black300,
          ),
        ),
      ],
    );
  }

  Widget _buildDetailsColumn({
    required String title,
    required String value,
    required String icon,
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
              width: 18,
              height: 18,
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