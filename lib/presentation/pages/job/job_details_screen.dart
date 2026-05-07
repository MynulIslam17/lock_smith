import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:lock_smith_car_service/core/utils/date_parser.dart';
import 'package:lock_smith_car_service/core/utils/show_snackbar.dart';
import 'package:lock_smith_car_service/presentation/widgets/car_info_card.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_button.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_text_field.dart';
import 'package:lottie/lottie.dart';

import '../../../core/constants/app_url.dart';
import '../../../data/all_jobs_model.dart';
import '../../../gen/assets.gen.dart';
import '../../controllers/common_controller/post_controller.dart';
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
  Job? _job;

  final postController = Get.find<BasePostController>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    var args = Get.arguments;

    if (args is Job) {
      _job = args;
    } else {
      SnackbarService.error("Job data missing. Returning to jobs list");
      Future.delayed(Duration(seconds: 2), () => Get.back());
    }


    print("${_job?.company?.profileUrl}=>>>>>>>>>>>>>>>>>>>>>>>>>>>>");

  }

  @override
  Widget build(BuildContext context) {
    // ✅ HANDLE MISSING JOB

    if (_job == null) {
      /// when no job found this  section will show
      return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: Text("Job Details"),
          leading: IconButton(
            onPressed: () {
              Get.back();
            },
            icon: Icon(Icons.arrow_back_ios),
          ),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error, size: 64, color: Colors.red),
              SizedBox(height: 16),

              Lottie.asset("assets/lottie/empty.json", width: 200, height: 200),
              const SizedBox(height: 10),
              Text(
                "Job not found",
                style: AppTextStyle.sub_h4_16(color: AppColors.red500),
              ),
              SizedBox(height: 8),
              Text(
                "Please go back and select a valid job",
                style: AppTextStyle.body_3_12(color: Colors.black),
              ),
              SizedBox(height: 24),
              CustomButton(
                width: 120,
                height: 49,
                text: "Go Back",
                onPressed: () {
                  Get.back();
                },
              ),
            ],
          ),
        ),
      );
    }

    final job = _job;
    final company = _job?.company;

    return Scaffold(
      /// if job found then show this section
      backgroundColor: Colors.white,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // App Bar
            SliverAppBar(
              title: Text(
                "Job Details",
                style: AppTextStyle.sub_h3_18(color: AppColors.black500),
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
                      name:
                          company?.company_name ??
                          job?.company?.email?.split('@').first ??
                          "Unknown Company",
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
                            value: DateParserHelper.toDisplayDate(job?.createdAt),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: AttendDateField(
                            label: "Deadline Date",
                            value: DateParserHelper.toFriendlyDate(job?.dateLine),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 28),

                    /// Job Details Card
                    CarInfoCard(
                      vrn: job?.vrn ?? "",
                      vin: job?.vin ?? "",
                      make: job?.discovered ?? "",
                      model: job?.model ?? "",
                      jobType: job?.jobType ?? "",
                      keyType: job?.keyType ?? "",
                    ),

                    const SizedBox(height: 20),

                    ///key source
                    KeySourceCard(
                      keySourceValue: job?.keySource ?? "",
                      stockLotNo: job?.stockNo ?? "",
                      poNo: job?.purchaseOrderNo ?? "",
                    ),

                    const SizedBox(height: 28),

                    Text(
                      "Other Details",
                      style: AppTextStyle.sub_h4_16(color: AppColors.black500),
                    ),

                    const SizedBox(height: 12),

                    Container(
                      width: double.infinity,

                      padding: EdgeInsets.symmetric(
                        vertical: 20,
                        horizontal: 10,
                      ),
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
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  ///================= bottom sheet for quatation==============================
  void _bottomSheet(BuildContext context) async {
    final selectedDateTEController = TextEditingController();
    final amountTEController = TextEditingController();
    final formKey = GlobalKey<FormState>();

    DateTime? selectedDate;

    showModalBottomSheet(
      backgroundColor: Colors.white,
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setSheetState) {

            void showCalendar() async {
              DateTime? pickedDate = await showDatePicker(
                context: context,
                initialDate: selectedDate ?? DateTime.now(),
                firstDate: DateTime.now(),
                lastDate: DateTime(2050),
                builder: (context, child) {
                  return Theme(
                    data: Theme.of(context).copyWith(
                      colorScheme: ColorScheme.light(
                        primary: AppColors.red500,
                        onPrimary: Colors.white,
                        onSurface: Colors.black,
                        surface: Colors.white,
                      ),
                      textButtonTheme: TextButtonThemeData(
                        style: TextButton.styleFrom(
                          foregroundColor: AppColors.red500,
                          textStyle: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    child: child!,
                  );
                },
              );

              if (pickedDate != null) {
                setSheetState(() {
                  selectedDate = pickedDate;

                  selectedDateTEController.text = DateParserHelper.toApiDate(pickedDate);
                });
              }
            }

            return SafeArea(
              child: Padding(
                padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    child: Form(
                      key: formKey,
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



                          CustomTextField(
                            controller: amountTEController,
                            title: "Enter Quotation",
                            borderColor: AppColors.black500,
                            hintText: "Enter amount",
                            keyboardType: TextInputType.number,
                            borderRadius: 12,
                            prefixIcon: const Icon(Icons.currency_pound),
                            validator: (value) => (value == null || value.isEmpty) ? "Please enter amount" : null,
                          ),
                          const SizedBox(height: 15),
                          CustomTextField(
                            controller: selectedDateTEController,
                            title: "Job attend date",
                            hintText: "DD-MM-YYYY",
                            readOnly: true,
                            prefixIcon: SvgPicture.asset(Assets.icons.calander),
                            onTap: showCalendar,
                            validator: (value) => (value == null || value.isEmpty) ? "Please select date" : null,
                          ),
                          const SizedBox(height: 24),

                          GetBuilder<BasePostController>(
                            builder: (controller) {
                              return CustomButton(
                                isLoading: controller.isLoading,
                                text: "Confirm",
                                onPressed: () async {
                                  if (formKey.currentState!.validate()) {

                                    String isoDate = selectedDate!.toUtc().toIso8601String();
                                    String amount = amountTEController.text.trim();
                                    String jobId = _job?.id ?? "";

                                    if (jobId.isEmpty) return;

                                    Map<String, dynamic> body = {
                                      "quatation_price": amount,
                                      "attend_date": isoDate,
                                    };

                                    bool result = await controller.postData(
                                      url: AppUrl.jobQuatation(jobId),
                                      body: body,
                                    );

                                    if (result) {
                                      Navigator.of(context).pop();
                                      Get.back();
                                    }
                                  }
                                },
                              );
                            },
                          ),
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
