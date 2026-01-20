import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:lock_smith_car_service/core/constants/app_text_style.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_button.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_dropdown.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_imagepicker.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_text_field.dart';
import 'package:lock_smith_car_service/routes/app_routes.dart';

import '../../../core/constants/app_colors.dart';

class OtherInformation extends StatefulWidget {
  const OtherInformation({super.key});

  @override
  State<OtherInformation> createState() => _OtherInformationState();
}

class _OtherInformationState extends State<OtherInformation> {
  // --- Data Lists ---
  final List<String> years = ["1", "2", "3", "4", "5", "5+"];
  final List<String> businessType = ["Registered Business", "Sole Trader"];
  final List<int> vatList = [0, 5, 20];

  // --- Form State ---
  String? selectedYears;
  String? selectedType;
  String? selectedVat;
  bool isChecked = false;

  File? licenseFrontImg;
  File? licenseBackImg;

  // --- Current Section State ---
  int currentSection = 0;
  final int totalSections = 3;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [

            // Progress Indicator
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Other information", style: AppTextStyle.sub_h1_24()),
                  const SizedBox(height: 16),
                  Row(
                    children: List.generate(totalSections, (index) {
                      return Expanded(
                        child: GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () {
                            setState(() {
                              currentSection = index;
                            });
                          },
                          child: Container(

                            padding: const EdgeInsets.symmetric(vertical: 26),
                            margin: EdgeInsets.only(right: index < totalSections - 1 ? 8 : 0),
                            decoration: const BoxDecoration(
                              color: Colors.transparent, // Keeps the clickable area invisible
                            ),
                            child: Container(
                              height: 6, // Visual line height
                              decoration: BoxDecoration(
                                color: index <= currentSection
                                    ? AppColors.red500
                                    : Colors.grey.shade300,
                                borderRadius: BorderRadius.circular(3),
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                  ),

                  const SizedBox(height: 0),
                  Text(
                    "Step ${currentSection + 1} of $totalSections",
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                  ),
                ],
              ),
            ),

            // Form Content
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: _buildCurrentSection(),
                ),
              ),
            ),

            // Navigation Buttons
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  if (currentSection > 0)
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          setState(() {
                            currentSection--;
                          });
                        },
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          side: BorderSide(color: AppColors.red500),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Text(
                          "Back",
                          style: TextStyle(
                            color: AppColors.red500,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  if (currentSection > 0) const SizedBox(width: 16),
                  Expanded(
                    child: CustomButton(
                      text: currentSection == totalSections - 1 ? "Submit Information" : "Next",
                      onPressed: () {
                        if (currentSection == totalSections - 1) {
                          // Submit logic here
                          _handleSubmit();
                        } else {
                          setState(() {
                            currentSection++;
                          });
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCurrentSection() {
    switch (currentSection) {
      case 0:
        return _buildBusinessDetailsSection();
      case 1:
        return _buildAddressAndVerificationSection();
      case 2:
        return _buildPaymentAndTermsSection();
      default:
        return const SizedBox.shrink();
    }
  }

  // ==========================================
  // SECTION 1: BUSINESS DETAILS
  // ==========================================
  Widget _buildBusinessDetailsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle("Business Details"),

        CustomDropdown<String>(
          title: "Years of Experience",
          hintText: "Select experience",
          value: selectedYears,
          items: years.map((e) => DropdownMenuItem(value: e, child: Text("$e Years"))).toList(),
          onChanged: (val) => setState(() => selectedYears = val),
        ),
        const SizedBox(height: 16),

        CustomTextField(
          title: "Vehicle Registration Number",
          hintText: "e.g. AB12 CDE",
          textInputAction: TextInputAction.next,
        ),
        const SizedBox(height: 16),

        CustomDropdown<String>(
          title: "Business Type",
          hintText: "Select business type",
          value: selectedType,
          items: businessType.map((item) => DropdownMenuItem(value: item, child: Text(item))).toList(),
          onChanged: (val) => setState(() => selectedType = val),
        ),
        const SizedBox(height: 16),

        CustomTextField(
          title: "Business / Trading Name",
          hintText: "Enter registered name",
          textInputAction: TextInputAction.next,
        ),
        const SizedBox(height: 16),

        CustomDropdown<int>(
          title: "VAT Rate",
          hintText: "Select applicable VAT",
          items: vatList.map((item) => DropdownMenuItem(value: item, child: Text("$item%"))).toList(),
          onChanged: (value) => setState(() => selectedVat = value.toString()),
        ),

        const SizedBox(height: 20),
      ],
    );
  }

  // ==========================================
  // SECTION 2: ADDRESS & VERIFICATION
  // ==========================================
  Widget _buildAddressAndVerificationSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle("Service Address"),

        Row(
          children: [
            Expanded(
              child: CustomTextField(
                title: "Address Line 1",
                hintText: "House/Building No.",
                borderRadius: 8,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: CustomTextField(
                title: "Address Line 2",
                hintText: "Street name",
                borderRadius: 8,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        Row(
          children: [
            Expanded(
              child: CustomTextField(
                title: "City / Town",
                hintText: "Enter city",
                borderRadius: 8,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: CustomTextField(
                title: "County",
                hintText: "Enter county",
                borderRadius: 8,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        Row(
          children: [
            Expanded(
              child: CustomTextField(
                title: "Country",
                hintText: "United Kingdom",
                borderRadius: 8,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: CustomTextField(
                title: "Post Code",
                hintText: "e.g. SW1A 1AA",
                borderRadius: 8,
              ),
            ),
          ],
        ),

        const SizedBox(height: 32),

        _buildSectionTitle("Identity Verification"),

        CustomImagePicker(
          title: "Driving License (Front)",
          selectedImage: licenseFrontImg,
          onImageSelected: (File image) => setState(() => licenseFrontImg = image),
        ),
        const SizedBox(height: 16),

        CustomImagePicker(
          title: "Driving License (Back)",
          selectedImage: licenseBackImg,
          onImageSelected: (File image) => setState(() => licenseBackImg = image),
        ),

        const SizedBox(height: 20),
      ],
    );
  }

  // ==========================================
  // SECTION 3: PAYMENT & TERMS
  // ==========================================
  Widget _buildPaymentAndTermsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle("Payment Information"),

        CustomTextField(
          title: "Bank Name",
          hintText: "e.g. Barclays, HSBC",
        ),
        const SizedBox(height: 16),
        CustomTextField(
          title: "Account Holder Name",
          hintText: "Name on account",
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              flex: 2,
              child: CustomTextField(
                title: "Sort Code",
                hintText: "00-00-00",
                keyboardType: TextInputType.number,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              flex: 3,
              child: CustomTextField(
                title: "Account Number",
                hintText: "8-digit number",
                keyboardType: TextInputType.number,
              ),
            ),
          ],
        ),

        const SizedBox(height: 32),

        Row(
          children: [
            Checkbox(
              value: isChecked,
              activeColor: AppColors.red500,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              onChanged: (value) => setState(() => isChecked = value!),
            ),
            Expanded(
              child: Text(
                "By creating an account, I accept the Terms & Conditions & Privacy Policy.",
              ),
            ),
          ],
        ),

        const SizedBox(height: 20),
      ],
    );
  }

  // Helper to keep section headings consistent
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Text(
        title.toUpperCase(),
        style: AppTextStyle.sub_h4_16(),
      ),
    );
  }

  void _handleSubmit() {
    if (!isChecked) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please accept the Terms & Conditions to proceed"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }
    else{

      Get.toNamed(AppRoutes.location);
    }

    // Add your submit logic here
    print("Form submitted!");
  }
}