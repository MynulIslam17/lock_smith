import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lock_smith_car_service/core/constants/app_colors.dart';
import 'package:lock_smith_car_service/core/constants/app_text_style.dart';
import 'package:lock_smith_car_service/core/constants/app_url.dart';
import 'package:lock_smith_car_service/core/utils/date_parser.dart';
import 'package:lock_smith_car_service/core/utils/show_snackbar.dart';
import 'package:lock_smith_car_service/core/utils/status.dart';
import 'package:lock_smith_car_service/data/my_jobs_model.dart';
import 'package:lock_smith_car_service/presentation/controllers/common_controller/patch_controller.dart';
import 'package:lock_smith_car_service/presentation/controllers/common_controller/reusable_multipart_controller.dart';
import 'package:lock_smith_car_service/presentation/controllers/jobs/my_jobs_controller.dart';
import 'package:lock_smith_car_service/presentation/widgets/attend_date_field.dart';
import 'package:lock_smith_car_service/presentation/widgets/car_info_card.dart';
import 'package:lock_smith_car_service/presentation/widgets/client_info.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_button.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_image_container.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_imagepicker.dart';
import 'package:shimmer/shimmer.dart';

import '../../controllers/jobs/attend_job_details_controller.dart';
import '../../widgets/key_source_card.dart';

class MyAttemptJobDetails extends StatefulWidget {
  const MyAttemptJobDetails({super.key});

  @override
  State<MyAttemptJobDetails> createState() => _MyAttemptJobDetailsState();
}

class _MyAttemptJobDetailsState extends State<MyAttemptJobDetails> {


  final incompleteController=Get.find<BasePatchController>();
  final completeController=Get.find<ReusableMultipartController>();


  /// drop down reason for incomplete
  List<String> _incompleteReason = [
    "Unable to Complete (Main Dealer)",
    "Unable to Complete (Don't have tools/equipment)",
    "Unable to Complete (Electrical fault)",
    "Other",
  ];

  Map<String, File?> images = {
    'front': null,
    'back': null,
    'interior': null,
    'key': null,
    'others': null,
  };

  String? selectedReason;

  final ImagePicker picker = ImagePicker();

  late final JobDetailsController _controller = Get.put(JobDetailsController());
  jobStatus? status;

  @override
  void initState() {
    super.initState();

    var args = Get.arguments as Map<String, dynamic>?;
    if (args != null) {
      status = args["status"] as jobStatus;
      final job = args['job'] as JobModel?;
      if (job != null) {
        _controller.reset();
        _controller.setCachedJob(job);
      }
    }
  }

  /// Helper method to get images in correct order
  List<String> _getJobImages(JobModel job) {
    return [
      job.frontVehicleImage ?? "",
      job.backVehicleImage ?? "",
      job.keyImage ?? "",
      job.interiorVehicleImage ??
          "", // Note: dashboard photo should be interior
      job.otherImage ?? "",
    ];
  }

  /// Helper method to get image titles
  List<String> _getImageTitles() {
    return [
      "Photo of the front of the vehicle.",
      "Photo of the side view of the vehicle.",
      "Photo of the key/fob with the blade taken out.",
      "Photo of the dashboard while the vehicle is running.",
      "Other photo.",
    ];
  }

  // Show dialog to choose camera or gallery
  void showImageSourceDialog(String imageKey) {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Camera option
            ListTile(
              leading: Icon(Icons.camera_alt, color: AppColors.red500),
              title: Text('Camera'),
              onTap: () {
                Navigator.pop(context);
                pickImage(imageKey, ImageSource.camera);
              },
            ),
            // Gallery option
            ListTile(
              leading: Icon(Icons.photo_library, color: AppColors.red500),
              title: Text('Gallery'),
              onTap: () {
                Navigator.pop(context);
                pickImage(imageKey, ImageSource.gallery);
              },
            ),
            SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Future<void> pickImage(String imageKey, ImageSource source) async {
    final XFile? pickedFile = await picker.pickImage(
      source: source,
      maxWidth: 1920,
      maxHeight: 1080,
      imageQuality: 85,
    );

    if (pickedFile != null) {
      setState(() {
        images[imageKey] = File(pickedFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<JobDetailsController>(
      builder: (controller) {
        /// gives cache jobs(what i passed ) if fresh job is null
        final job = controller.job;

        /// check if jobs is null
        if (job == null) {
          return Scaffold(
            body: Center(
              child: CircularProgressIndicator(color: AppColors.red500),
            ),
          );
        }

        List<String> jobImages = _getJobImages(job);
        List<String> imageTitle = _getImageTitles();

        return Scaffold(
          backgroundColor: Colors.white,
          body: SafeArea(
            child: CustomScrollView(
              slivers: [
                SliverAppBar(
                  title: Text("Details"),
                  centerTitle: true,
                  pinned: false,
                  floating: true,
                  snap: false,
                  surfaceTintColor: Colors.transparent,
                  backgroundColor: Colors.white,
                  leading: IconButton(
                    onPressed: () {
                      Get.back();
                    },
                    icon: Icon(Icons.arrow_back_ios),
                  ),
                ),
                SliverPadding(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                  sliver: SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// profile section
                        ClientInfo(
                          name: job.companyName ?? "N/A",
                          address: job.location ?? "N/A",
                          imageUrl: job.profileUrl ?? "",
                          isBidded: true,
                          providerBidPrice: job.quatationPrice.toString() ?? "0",
                          biddedColor: status == jobStatus.completed
                              ? AppColors.green400
                              : null,
                        ),
                        const SizedBox(height: 24),

                        ///==================================================
                        // this section will show if status rejected
                        ///================================================
                        if (status == jobStatus.rejected) ...[
                          Text(
                            "Winning Quotation",
                            style: AppTextStyle.h5_20_600().copyWith(
                              fontSize: 18,
                            ),
                          ),
                          const SizedBox(height: 10),
                          ElevatedButton.icon(
                            onPressed: (){},
                            style: ElevatedButton.styleFrom(
                              fixedSize: Size(120, 50),
                              backgroundColor: AppColors.red500,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            label: Text(
                              job.offeredPrice.toString(),
                              style: AppTextStyle.h5_20_500(
                                color: Colors.white,
                              ).copyWith(fontSize: 17),
                            ),
                            icon: Icon(
                              Icons.currency_pound,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 24),
                        ],

                        ///==================================================
                        // this section will show if status incompleted
                        ///================================================
                        if (status == jobStatus.incompleted) ...[
                          Text(
                            "Reason incomplete",
                            style: AppTextStyle.h5_20_600().copyWith(
                              fontSize: 18,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            job.uncompletedIssues.isNotEmpty
                                ? job.uncompletedIssues[0].issueType
                                : "N/A",
                            style: AppTextStyle.body_2_14(
                              color: AppColors.black300,
                            ),
                          ),
                          const SizedBox(height: 24),
                        ],

                        Row(
                          children: [
                            Expanded(
                              child: AttendDateField(
                                label: "Attend Date",
                                value: DateParserHelper.toFriendlyDate(
                                  job.attendDate,
                                ),
                              ),
                            ),
                            const SizedBox(width: 15),
                            Expanded(
                              child: AttendDateField(
                                label: "Deadline Date",
                                value: DateParserHelper.toFriendlyDate(
                                  job.deadlineDate,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),

                        CarInfoCard(
                          vrn: job.vrn ?? "N/A",
                          vin: job.vin ?? "N/A",
                          make: job.make ?? "N/A",
                          model: job.model ?? "N/A",
                          jobType: job.jobType ?? "N/A",
                          keyType: job.keyType ?? "N/A",
                        ),
                        const SizedBox(height: 16),

                        KeySourceCard(
                          keySourceValue: job.keySource ?? "N/A",
                          stockLotNo: job.stockNo ?? "N/A",
                          poNo: job.purchaseOrderNo ?? "N/A",
                        ),
                        const SizedBox(height: 16),

                        Text(
                          "Other Details",
                          style: AppTextStyle.sub_h4_16(
                            color: AppColors.black500,
                          ),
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
                            job.description ?? "N/A",
                            style: AppTextStyle.body_2_14(
                              color: AppColors.black400,
                            ),
                          ),
                        ),
                        const SizedBox(height: 30),

                        /// =====================================================================
                        // this section will changes based on the status
                        /// ====================================================================

                        /// input filed of images will show if status (inProgress)
                        if (status == jobStatus.inProgress) ...[
                          _buildDashedContainer(
                            imageKey: 'front',
                            text:
                            " Take a clear photo of the front of the vehicle.",
                          ),
                          const SizedBox(height: 20),
                          _buildDashedContainer(
                            imageKey: 'back',
                            text:
                            "Take a clear photo of the side view of the vehicle.",
                          ),
                          const SizedBox(height: 20),
                          _buildDashedContainer(
                            imageKey: 'key',
                            text:
                            "Take a clear photo of the key/fob with the blade taken out.",
                          ),
                          const SizedBox(height: 20),
                          _buildDashedContainer(
                            imageKey: 'interior',
                            text:
                            "Start the car and take a clear dashboard photo",
                          ),
                          const SizedBox(height: 20),
                          _buildDashedContainer(imageKey: 'others', text: "Other photo."),
                          const SizedBox(height: 24),

                          /// incomplete dropdown section
                          Row(
                            children: [
                              Expanded(
                                child: DropdownButtonFormField<String>(
                                  dropdownColor: AppColors.white300,
                                  decoration: InputDecoration(
                                    filled: true,
                                    fillColor: AppColors.red50,
                                    contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 30,
                                    ),
                                    hintText: selectedReason == null
                                        ? 'Select reason if unable to complete'
                                        : 'Reason selected: $selectedReason',
                                    hintStyle: AppTextStyle.body_1_16()
                                        .copyWith(
                                      color: selectedReason == null
                                          ? AppColors.red400
                                          : AppColors.green400,
                                    ),
                                    suffixIcon: selectedReason != null
                                        ? IconButton(
                                      icon: const Icon(
                                        Icons.clear,
                                        size: 20,
                                        color: AppColors.red500,
                                      ),
                                      color: Colors.grey,
                                      onPressed: () => setState(
                                            () => selectedReason = null,
                                      ),
                                    )
                                        : const Icon(
                                      Icons.arrow_drop_down,
                                      color: AppColors.red500,
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: const BorderSide(
                                        color: AppColors.red500,
                                        width: 1.5,
                                      ),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: const BorderSide(
                                        color: AppColors.red500,
                                        width: 1.5,
                                      ),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: const BorderSide(
                                        color: AppColors.red700,
                                        width: 2.0,
                                      ),
                                    ),
                                  ),
                                  value: selectedReason,
                                  isExpanded: true,
                                  items: _incompleteReason.map((reason) {
                                    return DropdownMenuItem<String>(
                                      value: reason,
                                      child: Row(
                                        children: [
                                          CircleAvatar(
                                            radius: 6,
                                            backgroundColor: AppColors.red500,
                                          ),
                                          const SizedBox(width: 7),
                                          Expanded(
                                            child: Text(
                                              reason,
                                              style: AppTextStyle.body_1_16(),
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  }).toList(),
                                  onChanged: (String? value) {
                                    setState(() => selectedReason = value);
                                  },
                                  validator: (value) => null,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 24),

                          GetBuilder<ReusableMultipartController>(builder: (controller){
                            return   CustomButton(
                              isLoading: controller.isLoading,
                              text: "Complete Job",
                              onPressed: selectedReason != null ? null : () => _completeJobHandler(job),
                            );

                          }),

                          const SizedBox(height: 10),

                          GetBuilder<BasePatchController>(builder: (controller){

                            return   Visibility(
                              visible: selectedReason != null,
                              child: CustomButton(
                                isLoading:controller.isLoading ,
                                text: "Mark as incompleted",
                                onPressed: () async {

                                  _showIncompleteConfirmationDialog(selectedReason!,job);



                                },
                              ),
                            );

                          })


                        ]
                        /// images of car section will show if status (completed)
                        /// ✅ WILL AUTO-UPDATE WHEN API RETURNS IMAGES (frontVehicleImage, etc.)
                        else if (status == jobStatus.completed) ...[
                          ...List.generate(
                            imageTitle.length,
                                (index) => Padding(
                              padding: const EdgeInsets.symmetric(vertical: 20),
                              child: _buildServiceImageSection(
                                imageTitle[index],
                                jobImages[index],
                                controller.isLoading,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDashedContainer({
    required String imageKey,
    double height = 100,
    required String text,
    String btnText = "Upload image",
    Color borderColor = AppColors.red500,
    Color btnColor = AppColors.red500,
  }) {
    return DottedBorder(
      borderType: BorderType.RRect,
      radius: const Radius.circular(8),
      dashPattern: const [6, 4],
      strokeWidth: 2,
      color: borderColor,
      child: Container(
        constraints: BoxConstraints(minHeight: height),
        width: double.infinity,
        child: images[imageKey] != null
            ? Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.file(
                images[imageKey]!,
                width: double.infinity,
                height: 200,
                fit: BoxFit.cover,
              ),
            ),
            Positioned(
              top: 8,
              right: 8,
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    images[imageKey] = null;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.close,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
              ),
            ),
          ],
        )
            : Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                text,
                style: AppTextStyle.body_2_14(),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton.icon(
              onPressed: () => showImageSourceDialog(imageKey),
              label: Text(btnText),
              icon: const Icon(Icons.add),
              style: ElevatedButton.styleFrom(
                backgroundColor: btnColor,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  Widget _buildServiceImageSection(
      String title,
      String imageUrl,
      bool isLoading,
      ) {
    final trimmedUrl = imageUrl.trim();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: AppTextStyle.h5_20_600().copyWith(fontSize: 18)),
        const SizedBox(height: 15),

        if (isLoading && trimmedUrl.isEmpty)
          _buildShimmerPlaceholder()
        else
          CustomCachedImage(
            height: 200,
            width: double.infinity,
            imageUrl: trimmedUrl.isNotEmpty
                ? trimmedUrl
                : "assets/images/place_holder.jpg",
          ),
      ],
    );
  }

  // Reusable shimmer placeholder
  Widget _buildShimmerPlaceholder() {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      direction: ShimmerDirection.rtl,
      child: Container(
        height: 200,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  void _showIncompleteConfirmationDialog(String reason,JobModel job) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          "Mark as Incomplete?",
          style: TextStyle(
            color: AppColors.red600,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
          textAlign: TextAlign.center,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.warning_amber_rounded,
              size: 48,
              color: AppColors.red300,
            ),
            const SizedBox(height: 16),
            Text(
              "Reason: $reason",
              style: TextStyle(
                color: AppColors.red700,
                fontWeight: FontWeight.w500,
                fontSize: 16,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              "This action cannot be undone",
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 14,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(
              "CANCEL",
              style: TextStyle(
                color: AppColors.red500,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(width: 16),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.red500,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
            child: Text(
              "CONFIRM",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
        ],
        actionsPadding: const EdgeInsets.all(16),
      ),
    ).then((confirmed) {
      if (confirmed == true)  {

        _incompleteJobHandler(job);

      }
    });
  }



  /// incomplete handler submit button
  void _incompleteJobHandler(JobModel job) async {
    if (selectedReason == null) return;
    final reasonToSend = selectedReason!.trim();

    try {
      bool result = await incompleteController.patchData(
          url: AppUrl.jobIncomplete(job.id),
          body: {"issue_type": reasonToSend}
      );

      if (result) {

        await Get.find<MyJobsController>().fetchJobs(getJobStatus(jobStatus.inProgress)); /// update the my jobs list from this class

        SnackbarService.success("Job marked as incomplete");

        /// hide the incomplete button again
        setState(() {
          selectedReason=null;
        });
        Navigator.of(context).pop();

      } else {

        SnackbarService.error("Failed to mark job incomplete. Please try again.");
      }

    } catch (e) {

      SnackbarService.error("Network error. Please check your connection.");
    }
  }

  /// complete handler submit button
  void _completeJobHandler(JobModel job) async {

    bool allImageSelected = images.values.every((image) => image != null);

    if(!allImageSelected){
      SnackbarService.error("Please upload all 5 required photos before completing");
      return;
    }

    /// api call part
    final files = <String, File>{};

    images.forEach((key, value) {
      if (value != null) {
        files[key] = value;
      }
    });

    try {
      bool result = await completeController.sendMultipartRequest(
          url: AppUrl.jobComplete(job.id),
          files: files,
          method: 'PATCH',
          fields: {}  // Empty map since you have no additional text fields
      );

      if (result) {
        await Get.find<MyJobsController>().fetchJobs(getJobStatus(jobStatus.completed));

        SnackbarService.success("Job completed successfully");

        // Clear images - FIXED: Use same keys as declaration
        setState(() {
          images = {
            'front': null,
            'back': null,
            'interior': null,
            'key': null,
            'others': null,
          };
        });

        Navigator.of(context).pop();
      } else {
        SnackbarService.error("Failed to complete job. Please try again.");
      }
    } catch (e) {
      SnackbarService.error("Network error. Please check your connection.");
    }
  }


}