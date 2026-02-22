import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:lock_smith_car_service/core/constants/app_text_style.dart';
import 'package:lock_smith_car_service/core/constants/app_url.dart';
import 'package:lock_smith_car_service/core/utils/show_snackbar.dart';
import 'package:lock_smith_car_service/presentation/controllers/auth/auth_controller.dart';
import 'package:lock_smith_car_service/presentation/controllers/common_controller/post_controller.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_button.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_rich_text.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_text_field.dart';
import 'package:lock_smith_car_service/routes/app_routes.dart';

import '../../../core/constants/app_colors.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final baseController = Get.find<BasePostController>();
  final authController = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Change Password"),
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(Icons.arrow_back_ios),
        ),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
        child: Column(
          children: [
            CustomTextField(
              title: 'Old Password',
              hintText: "Enter password",
              isPassword: true,
              isObscureText: true,
            ),

            const SizedBox(height: 16),
            CustomTextField(
              title: 'Set New Password',
              hintText: "Enter password",
              isPassword: true,
              isObscureText: true,
            ),

            const SizedBox(height: 16),
            CustomTextField(
              title: 'Re-enter new Password',
              hintText: "Enter password",
              isPassword: true,
              isObscureText: true,
              suffixIcon: SvgPicture.asset("assets/icons/lock.svg"),
            ),

            const SizedBox(height: 10),

            GetBuilder<BasePostController>(
              builder: (controller) {
                return controller.isLoading
                    ? Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: SpinKitCircle(
                              color: AppColors.red500,
                              size: 30,
                            ),
                          ),
                        ],
                      )
                    : Align(
                        alignment: Alignment.topRight,
                        child: CustomRichText(
                          parts: [
                            TextPart(
                              text: "Forgot password?",
                              style: AppTextStyle.body_3_12(),
                              onTap: () async {
                                if (authController.userModel?.email != null) {
                                  bool result = await controller
                                      .postWithTempToken(
                                        url: AppUrl.forgetPass,
                                        body: {
                                          "email":
                                              authController.userModel!.email,
                                        },
                                      );

                                  if (result) {

                                    SnackbarService.success("OTP sent successfully");

                                    String? token = controller.getToken!;

                                    Get.toNamed(
                                      AppRoutes.pinCode,
                                      arguments: {
                                        "tempToken": token,
                                        "email":
                                            authController.userModel?.email,
                                      },
                                    );
                                  } else {
                                    SnackbarService.error(
                                      controller.errorMessage ??
                                          "Something went wrong",
                                    );
                                  }
                                }
                              },
                            ),
                          ],
                        ),
                      );
              },
            ),
            const SizedBox(height: 32),

            CustomButton(text: "Reset Password", onPressed: () {}),
          ],
        ),
      ),
    );
  }
}
