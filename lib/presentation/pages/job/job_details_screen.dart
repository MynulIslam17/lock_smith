import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:lock_smith_car_service/presentation/widgets/car_info_card.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_button.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_text_field.dart';

import '../../../gen/assets.gen.dart';
import '../../widgets/attend_date_field.dart';
import '../../widgets/client_info.dart';
import 'package:lock_smith_car_service/core/constants/app_colors.dart';
import 'package:lock_smith_car_service/core/constants/app_text_style.dart';

import '../../widgets/key_source_card.dart';

class JobDetailsScreen extends StatefulWidget {
  const JobDetailsScreen({super.key});

  @override
  State<JobDetailsScreen> createState() => _JobDetailsScreenState();
}

class _JobDetailsScreenState extends State<JobDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // App Bar
            SliverAppBar(
              title: Text(
                "Job Details",
                style: AppTextStyle.sub_h3_18(
                  color: AppColors.black500,
                ),
              ),
              surfaceTintColor: Colors.transparent,
              backgroundColor: Colors.white,
              centerTitle: true,
              elevation: 0,
              leading: IconButton(
                onPressed: () => Get.back(),
                icon: Icon(
                  Icons.arrow_back_ios,
                  color: AppColors.black500,
                  size: 20,
                ),
                padding: EdgeInsets.zero,
              ),
              floating: true,
              snap: false,
              pinned: false,
            ),

            // Main Content
            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              sliver: SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Client Info
                    ClientInfo(
                      name: "Toyota Romford",
                      address: "Rangpur BD",
                      imageUrl: "assets/images/profile.jpg",
                      providerBidPrice: "1000",
                    ),
                    const SizedBox(height: 28),

                    /// Attend & Deadline Dates
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: AttendDateField(
                            label: "Attend Date",
                            value: '12 Jan 2025',
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: AttendDateField(
                            label: "Deadline Date",
                            value: '15 Jan 2025',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 28),

                    /// Job Details Card
                    CarInfoCard(
                      vrn: "Api",
                      vin: "Api",
                      make: "value",
                      model: "value",
                      jobType: "Spare Key Job",
                      keyType: "Standard Key",
                    ),

                    const SizedBox(height: 20),

                    ///key source
                    KeySourceCard(
                      keySourceValue: "101",
                      stockLotNo: "404",
                      poNo: "404",
                    ),

                    const SizedBox(height: 28),

                    Text(
                      "Other Details",
                      style: AppTextStyle.sub_h4_16(
                        color: AppColors.black500,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Container(
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.grey.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: Colors.grey.withOpacity(0.2),
                          width: 0.8,
                        ),
                      ),
                      child: Text(
                        "will be distracted by the readable content of a page when looking at its layout. Normal distribution of letters..will be distracted by the readable content of a page when looking at its layout. Normal distribution of letterwill be distracted by the readable content of a page when looking at its layout. Normal distribution of letterwill be distracted by the readable content of a page when looking at its layout. Normal distribution of letter",
                        style: AppTextStyle.body_2_14(
                          color: AppColors.black400,
                        ),
                      ),
                    ),
                    const SizedBox(height: 28),

                    CustomButton(
                      text: "Enter Quotation",
                      onPressed: () {

                        _bottomSheet(context);
                      },
                    )


                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }



  void _bottomSheet(BuildContext context) async {
    showModalBottomSheet(
      backgroundColor: Colors.white,
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (BuildContext context) {
        return SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.only(
                left: 24,
                right: 24,
                top: 12,
                bottom: MediaQuery.of(context).viewInsets.bottom + 24,
              ),
              child: SizedBox(
                width: double.infinity,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Drag Handle
                    Container(
                      width: 48,
                      height: 5,
                      decoration: BoxDecoration(
                        color: AppColors.red500,
                        borderRadius: BorderRadius.circular(2.5),
                      ),
                    ),
                    const SizedBox(height: 20),
          
                    // Icon with gradient circle
                    SizedBox(
                      width: 120,
                      height: 120,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          // Outer circle
                          Container(
                            width: 120,
                            height: 120,
                            decoration: BoxDecoration(
                              color: AppColors.red100.withOpacity(0.3),
                              shape: BoxShape.circle,
                            ),
                          ),
                          // Inner circle
                          Container(
                            width: 80,
                            height: 80,
                            decoration: const BoxDecoration(
                              color: AppColors.red500,
                              shape: BoxShape.circle,
                            ),
                            child: const Center(
                              child: Icon(
                                Icons.currency_pound,
                                color: Colors.white,
                                size: 40,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
          
                    // Title
                    Text(
                      "Enter Quotation",
                      style: AppTextStyle.sub_h2_20(
                        color: AppColors.black500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 6),
          
                    // Subtitle
                    Text(
                      "VAT automatically added",
                      style: AppTextStyle.body_2_14(
                        color: AppColors.black300,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
          
                    // Info Box
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.red50,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: AppColors.red100,
                          width: 0.8,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.info_outline,
                            size: 18,
                            color: AppColors.red500,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              "Enter 0 if unable to complete job or if main dealer job",
                              textAlign: TextAlign.left,
                              style: AppTextStyle.body_3_12(
                                color: AppColors.red500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
          
                    const SizedBox(height: 20),
          
                    // Text Field
                    CustomTextField(
                      borderColor: AppColors.black500,
                      hintText: "Enter amount",
                        keyboardType: TextInputType.number,
                      borderRadius: 12,
                      prefixIcon: const Icon(Icons.currency_pound),
                    ),
          
                    const SizedBox(height: 24),
          
                    // Confirm Button
                    CustomButton(
                      text: "Confirm",
                      borderRadius: 12,
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }











}




