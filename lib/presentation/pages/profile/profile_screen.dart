import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:lock_smith_car_service/core/constants/app_colors.dart';
import 'package:lock_smith_car_service/core/constants/app_text_style.dart';
import 'package:lock_smith_car_service/presentation/controllers/%20profile/get_profile_controller.dart';
import 'package:lock_smith_car_service/presentation/controllers/auth/auth_controller.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_button.dart';
import 'package:lock_smith_car_service/routes/app_routes.dart';

import '../../widgets/custom_image_container.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {

  late final profileController=Get.put(GetProfileController());

  List<Map<String, dynamic>> profileItems = [
    {"title": "Personal information", "icon": "assets/icons/user.svg"},

    {"title": "Settings ", "icon": "assets/icons/settings.svg"},

    {"title": "JOB Payment History ", "icon": "assets/icons/paper.svg"},

    {"title": "Logout", "icon": "assets/icons/logout.svg"},
  ];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();


      profileController.getProfile();





  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            toolbarHeight: 70,
            surfaceTintColor: Colors.transparent,
            backgroundColor: AppColors.red100,
            elevation: 0,
            title: Text("Profile"),
            centerTitle: true,
            floating: false,
            snap: false,
          ),

          SliverToBoxAdapter(
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  height: 210,
                  decoration: BoxDecoration(
                    color: AppColors.red100,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(80),
                      bottomRight: Radius.circular(80),
                    ),
                  ),
                  child: Column(
                    children: [
                      GetBuilder<GetProfileController>(builder: (controller){
                        final profileUrl=controller.profileResponse?.data.profileUrl;

                        return CustomCachedImage(

                          imageUrl: profileUrl,
                          isCircle: true,
                          width: 120,
                          height: 120,

                        );
                      })
                    ],
                  ),
                ),
              ],
            ),
          ),

          SliverToBoxAdapter(child: SizedBox(height: 20)),

          // Profile menu items
          SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
              final item = profileItems[index];
              return Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 8,
                ),
                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    leading: SizedBox(
                      width: 24,
                      child: SvgPicture.asset(
                        item['icon'] as String,
                        color: AppColors.red500,
                      ),
                    ),
                    title: Text(
                      item['title'] as String,
                      style: AppTextStyle.body_1_16(color: AppColors.black500),
                    ),
                    trailing: SvgPicture.asset("assets/icons/arrow.svg"),
                    onTap: () {
                      
                      if (item['title'] == "Logout" && index == 3) {
                        _logoutDialog(context);

                      } else {
                        // Navigate to other screens

                        if (index == 0) {
                          Get.toNamed(AppRoutes.personalInfo);
                        } else if (index == 1) {
                          Get.toNamed(AppRoutes.settingScreen);
                        } else {
                          Get.toNamed(AppRoutes.jobPaymentHistory);
                        }
                      }
                    },
                  ),
                ),
              );
            }, childCount: profileItems.length),
          ),
        ],
      ),
    );
  }



  /// logout dialog

  void _logoutDialog(BuildContext context)async{


    showDialog(
      context: context,
      builder: (context) {
        return Dialog(

          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
          backgroundColor: Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title: Logout
                Text(
                  "Logout",
                  style: AppTextStyle.sub_h1_24(),
                ),
                const SizedBox(height: 12),

                // Subtitle: Are you sure...
                Text(
                  "Are You Sure You Want To Logout ?",
                  style: AppTextStyle.body_2_14(color: AppColors.black500),
                ),

                const SizedBox(height: 32),


                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [

                    SizedBox(
                      width: 80,
                      child: OutlinedButton(
                        onPressed: () => Get.back(),
                        style: OutlinedButton.styleFrom(
                          
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          side: const BorderSide(color: Colors.black54, width: 1),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)
                          )
                        ),
                        child: Text(
                          "No",
                          style: AppTextStyle.body_1_16(color: Colors.black87),
                        ),
                      ),
                    ),

                    const SizedBox(width: 12),

                    // "Yes" Button - Solid red pill
                    SizedBox(
                      width: 80,
                      child: ElevatedButton(
                        onPressed: () async{
                          await Get.find<AuthController>().logout();
                          Get.offAllNamed(AppRoutes.login);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.red500, // Specific Red from image
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          elevation: 0,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8)
                            )
                        ),
                        child: Text(
                          "Yes",
                          style: AppTextStyle.body_1_16(color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );



  }





}
