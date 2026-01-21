import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_button.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_style.dart';

class JobInvoiceScreen extends StatelessWidget {
  const JobInvoiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Invoice", style: AppTextStyle.sub_h2_20()),
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: const Icon(Icons.arrow_back_ios),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// ======================== Header Section ========================
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "FROM",
                    style: AppTextStyle.body_3_12(color: AppColors.black400),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Technician Sole Trader or Business Name",
                    style: AppTextStyle.sub_h4_16(color: AppColors.black500),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "Alex Tom",
                    style: AppTextStyle.body_2_14(color: AppColors.black500),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Driftwood Property St. 100 Smart Street, LA, USA",
                    style: AppTextStyle.body_2_14(color: AppColors.black400),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            /// ======================== Logo & Invoice Details ========================
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Logo
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  decoration: BoxDecoration(
                    color: AppColors.red500,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    "Qeyys.",
                    style: AppTextStyle.h4_24_600(color: Colors.white),
                  ),
                ),

                // Invoice Details
                Flexible(
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade50,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.grey.shade200),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _buildInfoRow("DATE", "01.11.2025"),
                        const SizedBox(height: 6),
                        _buildInfoRow("INVOICE NO", "TK6690"),
                        const SizedBox(height: 6),
                        _buildInfoRow("PO. NO", "000000"),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 32),

            /// ======================== Invoice Table ========================
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  // Table Header
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFEBEE),
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(8),
                        topRight: Radius.circular(8),
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Text(
                            "JOB TYPE",
                            style: AppTextStyle.body_3_12(color: AppColors.black500),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(
                            "VRN",
                            style: AppTextStyle.body_3_12(color: AppColors.black500),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(
                            "LOT/STOCK",
                            style: AppTextStyle.body_3_12(color: AppColors.black500),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(
                            "Total (£)",
                            style: AppTextStyle.body_3_12(color: AppColors.black500),
                            textAlign: TextAlign.right,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Table Content
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Text(
                            "Spare Key",
                            style: AppTextStyle.body_2_14(color: AppColors.black500),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(
                            "AB000ER",
                            style: AppTextStyle.body_2_14(color: AppColors.black500),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(
                            "65420099",
                            style: AppTextStyle.body_2_14(color: AppColors.black500),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(
                            "£100.00",
                            style: AppTextStyle.body_2_14(color: AppColors.black500),
                            textAlign: TextAlign.right,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            /// ======================== Pricing Summary ========================
            Row(
              children: [
                const Spacer(),
                Flexible(
                  flex: 3,
                  child: Container(
                    constraints: BoxConstraints(
                      minWidth: MediaQuery.of(context).size.width * 0.5,
                    ),
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade50,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.grey.shade200),
                    ),
                    child: Column(
                      children: [
                        _buildPriceRow("Subtotal (excl. VAT)", "£100.00"),
                        const SizedBox(height: 12),
                        _buildPriceRow("VAT (20%)", "£20.00"),
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 12),
                          child: Divider(thickness: 1, color: Colors.black26),
                        ),
                        _buildPriceRow("TOTAL AMOUNT DUE", "£120.00", isTotal: true),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 40),

            /// ======================== Payment Terms ========================
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.blue.shade100),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.info_outline, color: Colors.blue.shade700, size: 20),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      "Payment due within 30 days. Please include invoice number with payment.",
                      style: AppTextStyle.body_3_12(color: Colors.blue.shade900),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            /// ======================== Action Buttons ========================

                CustomButton(
                  onPressed: () {
                    // Download PDF
                  },
                  text: "Download PDF",
                ),


            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          "$label: ",
          style: AppTextStyle.body_4_10(color: AppColors.black400),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        Flexible(
          child: Text(
            value,
            style: AppTextStyle.body_3_12(color: AppColors.black500),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _buildPriceRow(String label, String price, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            label,
            style: isTotal
                ? AppTextStyle.sub_h4_16(color: AppColors.black500)
                : AppTextStyle.body_2_14(color: AppColors.black400),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        const SizedBox(width: 16),
        Text(
          price,
          style: isTotal
              ? AppTextStyle.sub_h4_16(color: AppColors.black500)
              : AppTextStyle.body_2_14(color: AppColors.black500),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}