import 'dart:io';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:lock_smith_car_service/core/constants/app_text_style.dart';
import 'package:lock_smith_car_service/core/constants/app_url.dart';
import 'package:lock_smith_car_service/core/utils/show_snackbar.dart';
import 'package:lock_smith_car_service/presentation/controllers/common_controller/patch_controller.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_button.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_dropdown.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_imagepicker.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_text_field.dart';
import 'package:lock_smith_car_service/routes/app_routes.dart';

import '../../../core/constants/app_colors.dart';
import '../../controllers/common_controller/reusable_multipart_controller.dart';

class OtherInformation extends StatefulWidget {
  const OtherInformation({super.key});

  @override
  State<OtherInformation> createState() => _OtherInformationState();
}

class _OtherInformationState extends State<OtherInformation> {

  final submitController = Get.find<ReusableMultipartController>();


  // --- Data Lists ---
  final List<String> years = ["1", "2", "3", "4", "5", "5+"];
  final List<String> businessType = ["Registered Business", "Sole Trader"];
  final List<int> vatList = [0, 5, 20];

  // --- Form State ---
  String? selectedYears;
  String? selectedType;
  String? selectedVat;
  bool isAgree = false;

  File? licenseFrontImg;
  File? licenseBackImg;

  // --- Current Section State ---
  int currentSection = 0;
  final int totalSections = 3;


  /// Text editingController====================

  final registerNumberTEController=TextEditingController();
  final businessNameTEController=TextEditingController();
  final addressLine1TEController=TextEditingController();
  final addressLine2TEController=TextEditingController();
  final cityTEController=TextEditingController();
  final countyTEController=TextEditingController();//--county=>state
  final postCodeTEController=TextEditingController();
  final bankNameTEController=TextEditingController();
  final bankHolderNameTEController=TextEditingController();
  final sortCodeTEController=TextEditingController();
  final accountNumberTEController=TextEditingController();



  String? selectedCountry;


  /// --- Error State ---

  String? _regNumberError;
  String? _businessNameError;
  String? _address1Error;
  String? _cityError;
  String? _postCodeError;
  String? _bankNameError;
  String? _accountHolderError;
  String? _sortCodeError;
  String? _accountNumberError;
  String? _countyError;

  bool _countryValidationTriggered = false;


/// helper methods ====================

  void _handleSubmit() async {
    // 1. Client-side validation
    if (!_validateSection()) return;




    // 2. Build text fields (strings only)
    final fields = {
      'work_experience': selectedYears ?? '',
      'work_vehicle': registerNumberTEController.text.trim(),
      'business_type': selectedType ?? '',
      'trader_name': businessNameTEController.text.trim(),
      'vat_rate': selectedVat ?? '',
      'address_line1': addressLine1TEController.text.trim(),
      'address_line2': addressLine2TEController.text.trim(),
      'city': cityTEController.text.trim(),
       "state":countyTEController.text.trim(),
      'country': selectedCountry ?? "",
      'postal_code': postCodeTEController.text.trim(),
      'bank_name': bankNameTEController.text.trim(),
      'account_name': bankHolderNameTEController.text.trim(),
      'bank_code': sortCodeTEController.text.trim().replaceAll(RegExp(r'\D'), ''),
      'account_number': accountNumberTEController.text.trim().replaceAll(RegExp(r'\D'), ''),
    };

    // 3. Build files map (only if images exist)
    final files = <String, File>{};
    if (licenseFrontImg != null) {
      files['front_photo'] = licenseFrontImg!;
    }
    if (licenseBackImg != null) {
      files['back_photo'] = licenseBackImg!;
    }

    // 4. Send multipart request
    final isSuccess = await submitController.sendMultipartRequest(
      url: AppUrl.updateProfile,
      fields: fields,
      files: files,
      method: 'PATCH',
    );

    // 5. Handle response
    if (isSuccess) {

      Get.toNamed(AppRoutes.location);
    } else {
      SnackbarService.error(submitController.errorMessage ??"Submit failed");

    }

  }

// ADD THIS METHOD
  bool _validateSection() {
    bool isValid = true;

    // Always clear text field errors first (they'll be re-set if invalid)
    setState(() {
      _regNumberError = null;
      _businessNameError = null;
      _address1Error = null;
      _cityError = null;
      _postCodeError = null;
      _bankNameError = null;
      _accountHolderError = null;
      _sortCodeError = null;
      _accountNumberError = null;
    });

    switch (currentSection) {
      case 0: // Business Details
      // Dropdowns → SnackBar immediately
        if (selectedYears == null) {
          SnackbarService.error("Please select years of experience");

          return false;
        }
        if (selectedType == null) {
          SnackbarService.error("Please select business type");
          return false;
        }
        if (selectedVat == null) {
          SnackbarService.error("Please select VAT rate");
          return false;
        }

        // Text fields → inline errors
        final regNum = registerNumberTEController.text.trim();
        if (regNum.isEmpty) {
          setState(() => _regNumberError = "Required");
          isValid = false;
        }

        final businessName = businessNameTEController.text.trim();
        if (businessName.isEmpty) {
          setState(() => _businessNameError = "Required");
          isValid = false;
        }
        break;

      case 1: // Address & Verification
      // Text fields → inline errors
        if (addressLine1TEController.text.trim().isEmpty) {
          setState(() => _address1Error = "Required");
          isValid = false;
        }
        if (cityTEController.text.trim().isEmpty) {
          setState(() => _cityError = "Required");
          isValid = false;
        }

        if (countyTEController.text.trim().isEmpty) {
          setState(() => _countyError = "Required");
          isValid = false;
        }


        if (postCodeTEController.text.trim().isEmpty) {
          setState(() => _postCodeError = "Required");
          isValid = false;
        }
        /// Country validation WITH trigger flag
        if (selectedCountry == null || selectedCountry!.trim().isEmpty) {
          setState(() {
            _countryValidationTriggered = true; ///← ONLY set when validation fails on submit
          });
          SnackbarService.error("Please select your country");
          return false;
        } else {
          // Reset trigger when valid
          setState(() => _countryValidationTriggered = false);
        }

        // Images → SnackBar immediately
        if (licenseFrontImg == null) {
          SnackbarService.error("Please upload front of driving license");
          return false;
        }
        if (licenseBackImg == null) {
          SnackbarService.error("Please upload back of driving license");
          return false;
        }
        break;

      case 2: // Payment & Terms
      // Text fields → inline errors
        if (bankNameTEController.text.trim().isEmpty) {
          setState(() => _bankNameError = "Required");
          isValid = false;
        }
        if (bankHolderNameTEController.text.trim().isEmpty) {
          setState(() => _accountHolderError = "Required");
          isValid = false;
        }

        final sortCode = sortCodeTEController.text.trim().replaceAll(RegExp(r'\D'), '');
        if (sortCode.length != 6) { // ← Correct length check BUT...
          setState(() => _sortCodeError = "Enter 6 digits");
          isValid = false;
        }

        final accountNum = accountNumberTEController.text.trim().replaceAll(RegExp(r'\D'), '');
        if (accountNum.length != 12) {
          setState(() => _accountNumberError = "Enter 12 digits");
          isValid = false;
        }

        // Checkbox → SnackBar immediately
        if (!isAgree) {
          SnackbarService.error("Please accept Terms & Conditions");
          return false;
        }
        break;
    }

    return isValid;
  }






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
                            margin: EdgeInsets.only(
                              right: index < totalSections - 1 ? 8 : 0,
                            ),
                            decoration: const BoxDecoration(
                              color: Colors
                                  .transparent, // Keeps the clickable area invisible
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
                    child: GetBuilder<ReusableMultipartController>(builder: (controller){
                      return CustomButton(
                        text: currentSection == totalSections - 1
                            ? "Submit Information"
                            : "Next",
                       isLoading: controller.isLoading,
                        onPressed: () {
                          if (!_validateSection()) return; //VALIDATION FIRST

                          if (currentSection == totalSections - 1) {
                            _handleSubmit();
                          } else {
                            setState(() => currentSection++);
                          }
                        },
                      );
                    })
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
          items: years
              .map((e) => DropdownMenuItem(value: e, child: Text("$e Years")))
              .toList(),
          onChanged: (val) => setState(() => selectedYears = val),
        ),
        const SizedBox(height: 16),

        CustomTextField(
          controller: registerNumberTEController,
          title: "Vehicle Registration Number",
          hintText: "e.g. AB12 CDE",
          textInputAction: TextInputAction.next,
          errorText: _regNumberError,
          onChanged: (value)=>setState(() {
            _regNumberError=null;
          }),


        ),
        const SizedBox(height: 16),

        CustomDropdown<String>(

          title: "Business Type",
          hintText: "Select business type",
          value: selectedType,
          items: businessType
              .map((item) => DropdownMenuItem(value: item, child: Text(item)))
              .toList(),
          onChanged: (val) => setState(() => selectedType = val),
        ),
        const SizedBox(height: 16),

        CustomTextField(
          controller: businessNameTEController,
          title: "Business / Trading Name",
          hintText: "Enter registered name",
          textInputAction: TextInputAction.next,
          errorText: _businessNameError,
          onChanged: (value)=>setState(() {
            _businessNameError=null;
          }),
        ),
        const SizedBox(height: 16),

        CustomDropdown<int>(
          title: "VAT Rate",
          hintText: "Select applicable VAT",
          items: vatList
              .map(
                (item) => DropdownMenuItem(value: item, child: Text("$item%")),
              )
              .toList(),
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
                controller: addressLine1TEController,
                title: "Address Line 1",
                hintText: "House/Building No.",
                borderRadius: 8,
                errorText: _address1Error,
                onChanged: (value)=>setState(() {
                  _address1Error=null;
                }),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: CustomTextField(
                controller: addressLine2TEController,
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
                controller: cityTEController,
                title: "City / Town",
                hintText: "Enter city",
                borderRadius: 8,
                errorText: _cityError,
                onChanged: (value)=>setState(() {
                  _cityError=null;
                }),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: CustomTextField(
                controller: postCodeTEController,
                title: "Post Code",
                hintText: "Enter post code",
                borderRadius: 8,
                errorText: _postCodeError,
                onChanged: (value)=>setState(() {
                  _postCodeError=null;
                }),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        Row(
          children: [
            Expanded(
              child: CustomTextField(
                controller: countyTEController,
                title: "County",
                hintText: "Enter County",
                borderRadius: 8,
                errorText: _postCodeError,
                onChanged: (value)=>setState(() {
                  _postCodeError=null;
                }),
              ),
            ),

            const SizedBox(width: 16),

            Expanded(
              child: GestureDetector(
                onTap: () {
                  showCountryPicker(
                    context: context,
                    showPhoneCode: false,
                    onSelect: (Country country) {
                      setState(() {
                        selectedCountry = country.name;
                        _countryValidationTriggered = false; // Clear error on selection
                      });
                    },
                    countryListTheme: CountryListThemeData(
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(20),
                        topRight: Radius.circular(20),
                      ),
                      inputDecoration: InputDecoration(
                        hintText: 'Search country',
                        prefixIcon: const Icon(Icons.search),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  );
                },
                child: AbsorbPointer(
                  child: CustomTextField(
                    title: "Country", // ← Label stays BLACK (never turns red)
                    hintText: selectedCountry ?? "Select Country",
                    prefixIcon: const Icon(Icons.public_rounded),
                    suffixIcon: Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: _countryValidationTriggered &&
                          (selectedCountry == null || selectedCountry!.trim().isEmpty)
                          ? Colors.red
                          : Colors.grey,
                    ),
              
                    errorText: _countryValidationTriggered &&
                        (selectedCountry == null || selectedCountry!.trim().isEmpty)
                        ? "Country is required"
                        : null,
                  ),
                ),
              ),
            ),

          ],
        ),

        const SizedBox(height: 16),



        _buildSectionTitle("Identity Verification"),

        CustomImagePicker(

          title: "Driving License (Front)",
          selectedImage: licenseFrontImg,
          onImageSelected: (File image) =>
              setState(() => licenseFrontImg = image),
        ),
        const SizedBox(height: 16),

        CustomImagePicker(
          title: "Driving License (Back)",
          selectedImage: licenseBackImg,
          onImageSelected: (File image) =>
              setState(() => licenseBackImg = image),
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
            controller:bankNameTEController,
            title: "Bank Name", hintText: "e.g. Barclays, HSBC",
          errorText: _bankNameError,
          onChanged: (value)=>setState(() {
            _bankNameError=null;
          }),
        ),
        const SizedBox(height: 16),
        CustomTextField(
          controller: bankHolderNameTEController,
          title: "Account Holder Name",
          hintText: "Name on account",
          errorText: _accountHolderError,
          onChanged: (value)=>setState(() {
            _accountHolderError=null;
          }),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              flex: 2,
              child: CustomTextField(
                controller: sortCodeTEController,
                title: "Sort Code",
                hintText: "00-00-00",
                keyboardType: TextInputType.number,
                errorText: _sortCodeError,
                onChanged: (value)=>setState(() {
                  _sortCodeError=null;
                }),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              flex: 3,
              child: CustomTextField(
                controller: accountNumberTEController,
                title: "Account Number",
                hintText: "8-digit number",
                keyboardType: TextInputType.number,
                errorText: _accountNumberError,
                onChanged: (value)=>setState(() {
                  _accountNumberError=null;
                }),
              ),
            ),
          ],
        ),

        const SizedBox(height: 32),

        Row(
          children: [
            Checkbox(
              value: isAgree,
              activeColor: AppColors.red500,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              onChanged: (value) => setState(() => isAgree = value!),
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
      child: Text(title.toUpperCase(), style: AppTextStyle.sub_h4_16()),
    );
  }


}
