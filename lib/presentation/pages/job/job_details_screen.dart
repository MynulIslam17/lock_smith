import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:lock_smith_car_service/core/utils/date_parser.dart';
import 'package:lock_smith_car_service/core/utils/show_snackbar.dart';
import 'package:lock_smith_car_service/presentation/widgets/car_info_card.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_button.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_text_field.dart';
import 'package:lottie/lottie.dart';

import '../../../data/all_jobs_model.dart';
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


  Job ? _job;


  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    var args=Get.arguments;

    if(args is Job){
      _job=args;
    }else{
      SnackbarService.error("Job data missing. Returning to jobs list");
      Future.delayed(Duration(seconds: 2),()=>Get.back());
    }



  }

  @override
  Widget build(BuildContext context) {

    // ✅ HANDLE MISSING JOB


    if(_job==null){ /// when no job found this  section will show
      return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: Text("Job Details"),
          leading:IconButton(onPressed: (){Get.back();}, icon: Icon(Icons.arrow_back_ios)
        ),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error, size: 64, color: Colors.red),
              SizedBox(height: 16),

              Lottie.asset(
                "assets/lottie/empty.json",
                width: 200,
                height: 200
              ),
              const SizedBox(height: 10,),
              Text(
                "Job not found",
                style: AppTextStyle.sub_h4_16(color: AppColors.red500),
              ),
              SizedBox(height: 8),
              Text("Please go back and select a valid job",style: AppTextStyle.body_3_12(color: Colors.black),),
              SizedBox(height: 24),
              CustomButton(
                width: 120,
                height: 49,
                text: "Go Back",
                onPressed: (){

                  Get.back();
                },
              )
            ],
          ),
        ),


      );
    }


    final job=_job;
    final company=_job?.company;

    return Scaffold(  /// if job found then show this section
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
                      name: job?.company?.company_name ?? job?.company?.email?.split('@').first ?? "Unknown Company",
                      address: job?.location ?? "Unknown",
                      imageUrl: job?.company?.profileUrl ?? "",
                      providerBidPrice: "1000",
                    ),
                    const SizedBox(height: 28),

                    /// Attend & Deadline Dates
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: AttendDateField(
                            label: "Post Date",
                            value:job?.postedAgo ?? "",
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
                      vrn: job?.vrn ?? "",
                      vin: job?.vin ?? "",
                      make:job?.discovered ?? "",
                      model: job?.model ?? "",
                      jobType: job?.jobType ?? "",
                      keyType: job?.keyType ?? "",
                    ),

                    const SizedBox(height: 20),

                    ///key source
                    KeySourceCard(
                      keySourceValue: job?.keySource ?? "",
                      stockLotNo: job?.stockNo ?? "" ,
                      poNo: job?.purchaseOrderNo ?? "",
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
                      width: double.infinity,

                        padding: EdgeInsets.symmetric(vertical: 20,horizontal: 10),
                      decoration: BoxDecoration(
                        color: Colors.grey.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: Colors.grey.withOpacity(0.2),
                          width: 0.8,
                        ),
                      ),
                      child: Text(

                         "N/A",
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




