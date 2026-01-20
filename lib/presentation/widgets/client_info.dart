import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_style.dart';
import 'custom_image_container.dart';

class ClientInfo extends StatelessWidget {
  const ClientInfo({
    super.key,
    required this.name,
    required this.address,
    required this.imageUrl,
    this.providerBidPrice,
    this.isBidded = false,
    this. biddedColor
  });

  final String name;
  final String address;
  final String imageUrl;
  final String? providerBidPrice;
  final bool isBidded;
  final Color? biddedColor;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Posted 4 hours ago",
          style: AppTextStyle.body_3_12(
            color: AppColors.black300,
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            // Avatar with subtle shadow
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.06),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: CustomCachedImage(
                imageUrl: imageUrl,
                width: 56,
                height: 56,
              ),
            ),

            const SizedBox(width: 12),

            // Business info
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: AppTextStyle.sub_h4_16(
                      color: AppColors.black500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    address,
                    style: AppTextStyle.body_3_12(
                      color: AppColors.black300,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),

            // 💰 Bid Price Button — ONLY if bidded
            if (isBidded) ...[
              const SizedBox(width: 12),
              _buildBidButton(providerBidPrice ?? "0"),
            ],
          ],
        ),
      ],
    );
  }

  Widget _buildBidButton(String price) {
    return Container(
      decoration: BoxDecoration(
        color: biddedColor ?? AppColors.red400,
        border: Border.all(color: AppColors.black500),
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: AppColors.red400.withOpacity(0.2),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {},
          borderRadius: BorderRadius.circular(10),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 10,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.currency_pound,
                  size: 14,
                  color: Colors.white,
                ),
                const SizedBox(width: 4),
                ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: 70,
                  ),
                  child: Text(
                    price,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: AppTextStyle.body_2_14(
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}