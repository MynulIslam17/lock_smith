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
import '../../../core/utils/validators.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  late final BasePostController baseController;
  final authController = Get.find<AuthController>();

  final oldPassTEController = TextEditingController();
  final newPassController = TextEditingController();
  final confirmPassController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  bool get _isFormValid =>
      oldPassTEController.text.trim().isNotEmpty &&
          newPassController.text.trim().isNotEmpty &&
          confirmPassController.text.trim().isNotEmpty &&
          newPassController.text == confirmPassController.text;
  @override
  void initState() {
    super.initState();

    if (!Get.isRegistered<BasePostController>(tag: "change_password")) {
      Get.put(BasePostController(), tag: "change_password");
    }

    baseController = Get.find<BasePostController>(tag: "change_password");

    oldPassTEController.addListener(() => setState(() {}));
    newPassController.addListener(() => setState(() {}));
    confirmPassController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    Get.delete<BasePostController>(tag: "change_password");

    oldPassTEController.dispose();
    newPassController.dispose();
    confirmPassController.dispose();
    super.dispose();
  }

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

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
          child: Form(

            key: _formKey,
            child: Column(
              children: [
                CustomTextField(
                  controller: oldPassTEController,
                  title: 'Old Password',
                  hintText: "Enter password",
                  isPassword: true,
                  isObscureText: true,
                  autoValidateMode: AutovalidateMode.onUserInteraction,
                  validator: validatePassword,

                ),

                const SizedBox(height: 16),
                CustomTextField(
                  controller: newPassController,
                  title: 'Set New Password',
                  hintText: "Enter password",
                  isPassword: true,
                  isObscureText: true,
                  validator: validatePassword,
                  autoValidateMode: AutovalidateMode.onUserInteraction,
                ),

                const SizedBox(height: 16),
                CustomTextField(
                  controller: confirmPassController,
                  title: 'Re-enter new Password',
                  hintText: "Enter password",
                  isPassword: true,
                  isObscureText: true,
                  autoValidateMode: AutovalidateMode.onUserInteraction,
                  validator: (value) => validateConfirmPassword(value, newPassController.text),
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
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                ),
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
                                        SnackbarService.success(
                                          "OTP sent successfully",
                                        );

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

                GetBuilder<BasePostController>(
                  tag: "change_password",
                  builder: (controller) {
                    return CustomButton(
                      isLoading: controller.isLoading,
                      text: "Reset Password",
                      onPressed: _isFormValid ? _resetHandler : null,
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _resetHandler() async {

    if (!_formKey.currentState!.validate()) return;

    bool result = await baseController.postData(
      url: AppUrl.changePass,
      body: {"oldPassword":oldPassTEController.text,
        "newPassword":newPassController.text,
        "confirmPassword":confirmPassController.text

      },
    );

    if (result) {
      oldPassTEController.clear();
      newPassController.clear();
      confirmPassController.clear();
      SnackbarService.success("Password updated successfully!");
      Get.back();
    } else {
      SnackbarService.error(
        baseController.errorMessage ?? "Something Went wrong",
      );
    }
  }
}
