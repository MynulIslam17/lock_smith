import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:intl/intl.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:intl_phone_field/phone_number.dart';

import 'package:lock_smith_car_service/core/constants/app_colors.dart';
import 'package:lock_smith_car_service/core/constants/app_url.dart';
import 'package:lock_smith_car_service/core/utils/show_snackbar.dart';
import 'package:lock_smith_car_service/presentation/controllers/common_controller/post_controller.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_button.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_rich_text.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_text_field.dart';
import 'package:logger/logger.dart';

import '../../../core/constants/app_text_style.dart';
import '../../../core/utils/validators.dart';
import '../../../gen/assets.gen.dart';
import '../../../routes/app_routes.dart';
import '../../widgets/tittle_subtitle.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final signupController = Get.find<BasePostController>();

  final _formKey = GlobalKey<FormState>();

  PhoneNumber? _phoneNumber;

  bool _isSelected = false;

  /// for checkbox

  final firstNameTEController = TextEditingController();
  final lastNameTEController = TextEditingController();
  final emailTEController = TextEditingController();
  final phoneTEController = TextEditingController();
  final passwordTEController = TextEditingController();
  final dateTEController = TextEditingController();

  DateTime? _selectedDate;

  Future<void> _selectBirthDate() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,

      initialDate: DateTime.now().subtract(
        const Duration(days: 365 * 25),
      ), // ~25 years ago,
      firstDate: DateTime(1920),
      lastDate: DateTime.now(),

      // ✅ RED THEME CONFIGURATION
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: AppColors.red500, // Header background
              onPrimary: Colors.white, // Header text/icons
              onSurface: Colors.black, // Calendar numbers
              surface: Colors.white, // Background
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: AppColors.red500, // Cancel/OK button color
                textStyle: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            dialogBackgroundColor: Colors.white,
          ),
          child: child!,
        );
      },
    );

    if (pickedDate != null) {
      setState(() {
        _selectedDate = pickedDate;
        dateTEController.text = DateFormat('dd-MM-yyyy').format(pickedDate);
      });
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: LayoutBuilder(
        builder: (context, constraint) {
          return SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraint.maxHeight),
                  child: IntrinsicHeight(
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          buildTitleSubTitle(
                            "Sign up to your account",
                            "Welcome Back! Please enter your details.",
                          ),

                          const SizedBox(height: 24),

                          /// name section
                          Row(
                            children: [
                              Expanded(
                                child: CustomTextField(
                                  controller: firstNameTEController,

                                  title: "First Name",
                                  hintText: "Enter Name",

                                  borderRadius: 8,

                                  validator: (value) =>
                                      validateFirstName(value),
                                ),
                              ),

                              const SizedBox(width: 16),

                              Expanded(
                                child: CustomTextField(
                                  controller: lastNameTEController,
                                  title: "Last Name",
                                  hintText: "Enter Name",

                                  borderRadius: 8,

                                  validator: (value) => validateLastName(value),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 16),

                          CustomTextField(
                            controller: emailTEController,
                            title: "Email",
                            hintText: "Enter Email",
                            prefixIcon: SvgPicture.asset(Assets.icons.icon),
                            validator: (value) => validateEmail(value),
                            autoValidateMode:
                                AutovalidateMode.onUserInteraction,
                          ),

                          const SizedBox(height: 16),

                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Phone",
                                style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black,
                                  fontSize: 16,
                                ),
                              ),
                              const SizedBox(height: 8),
                              IntlPhoneField(
                                controller: phoneTEController,
                                initialCountryCode: 'BD', // Bangladesh default
                                dropdownIconPosition: IconPosition.trailing,
                                showDropdownIcon: true,
                                dropdownIcon: Icon(
                                  Icons.arrow_drop_down,
                                  color: Colors.grey.shade700,
                                ),
                                decoration: InputDecoration(
                                  hintText: "Enter Phone Number",
                                  hintStyle: TextStyle(
                                    color: Colors.grey.shade500,
                                  ),
                                  prefixIcon: Padding(
                                    padding: EdgeInsets.all(8.0),
                                    child: SvgPicture.asset(
                                      Assets.icons.device,
                                    ),
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    borderSide: BorderSide(
                                      color: Colors.grey.shade300,
                                    ),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    borderSide: BorderSide(
                                      color: Colors.grey.shade300,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(8),
                                    borderSide: BorderSide(
                                      color: AppColors.red500,
                                      width: 2,
                                    ),
                                  ),
                                  contentPadding: const EdgeInsets.symmetric(
                                    vertical: 16,
                                    horizontal: 12,
                                  ),
                                ),
                                onChanged: (PhoneNumber number) {
                                  // Optional: real-time access
                                  print(
                                    'Phone changed: ${number.completeNumber}',
                                  );
                                },
                                onSaved: (PhoneNumber? number) {
                                  _phoneNumber = number;
                                },
                                validator: (PhoneNumber? number) {
                                  if (number == null || number.number.isEmpty) {
                                    return 'Please enter a phone number';
                                  }
                                  // Optional: Check if valid length (typically 10-11 digits for most countries)
                                  if (number.number.length < 10) {
                                    return 'Please enter a valid phone number';
                                  }
                                  return null;
                                },
                                autovalidateMode:
                                    AutovalidateMode.onUserInteraction,
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),

                          CustomTextField(
                            controller: dateTEController,
                            title: "Date of Birth",
                            readOnly: true,
                            onTap: _selectBirthDate,
                            hintText: "DD-MM-YYYY",
                            prefixIcon: SvgPicture.asset(Assets.icons.calander),
                            suffixIcon: _selectedDate != null
                                ? IconButton(
                                    icon: const Icon(
                                      Icons.clear,
                                      size: 18,
                                      color: Colors.red,
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        _selectedDate = null;
                                        dateTEController.clear();
                                      });
                                    },
                                    padding: EdgeInsets.zero,
                                  )
                                : null,
                            // ✅ FIXED VALIDATOR - Use your new validation function
                            validator: (value) => validateDateOfBirth(
                              value,
                              minAge: 13,
                            ), // or 18 if needed
                          ),
                          const SizedBox(height: 16),

                          CustomTextField(
                            controller: passwordTEController,
                            title: "Password",
                            hintText: "Enter password",
                            isObscureText: true,
                            isPassword: true,
                            prefixIcon: SvgPicture.asset(Assets.icons.lock),
                            validator: (value) => validatePassword(value),
                            autoValidateMode:
                                AutovalidateMode.onUserInteraction,
                          ),
                          const SizedBox(height: 32),

                          Row(
                            children: [
                              Checkbox(
                                value: _isSelected,
                                activeColor: AppColors.red500,
                                onChanged: (value) {
                                  setState(() {
                                    _isSelected = value!;
                                  });
                                },
                              ),

                              Expanded(
                                child: Text(
                                  "By creating an account, I accept the Terms & Conditions & Privacy Policy.",
                                  style: TextStyle(color: AppColors.green400),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 32),

                          GetBuilder<BasePostController>(
                            builder: (controller) {
                              return CustomButton(
                                isLoading: controller.isLoading,
                                text: "Sign Up",
                                onPressed: _signupHandler,
                              );
                            },
                          ),

                          const SizedBox(height: 32),

                          Align(
                            alignment: Alignment.center,
                            child: CustomRichText(
                              parts: [
                                TextPart(
                                  text: "Already have an account?",
                                  style: AppTextStyle.body_2_14(),
                                ),

                                TextPart(
                                  text: " Sign in",
                                  style: AppTextStyle.body_2_14(
                                    color: AppColors.red500,
                                  ),
                                  onTap: () {
                                    Get.offAllNamed(AppRoutes.login);
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  /// helper method

  void _signupHandler() async {
    /// Get.toNamed(AppRoutes.otherInformation);

    if (_formKey.currentState!.validate()) {
      /// if all the filed validate

      if (!_isSelected) {
        /// if user not accept the terms and conditions
        return SnackbarService.error('Please accept Terms & Conditions');
      }

      /// if everything ok the execute

      Map<String, dynamic> body = {
        "first_name": firstNameTEController.text.trim(),
        "last_name": lastNameTEController.text.trim(),
        "email": emailTEController.text.trim(),
        "password": passwordTEController.text,
        "date_of_birth": dateTEController.text.trim(),
        "phone_number": phoneTEController.text.trim(),
        "role": "mechanic",
      };

      bool success = await signupController.postData(
        url: AppUrl.registerMechanic,
        body: body,
      );

      if (success) {
        Get.offAllNamed(AppRoutes.login);
      } else {
        SnackbarService.error(
          signupController.errorMessage ?? "Something went wrong",
        );
      }
    }
  }
}
