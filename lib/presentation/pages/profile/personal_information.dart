import 'dart:io';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:lock_smith_car_service/core/constants/app_colors.dart';
import 'package:lock_smith_car_service/core/constants/app_text_style.dart';
import 'package:lock_smith_car_service/core/constants/app_url.dart';
import 'package:lock_smith_car_service/core/utils/date_parser.dart';
import 'package:lock_smith_car_service/core/utils/show_snackbar.dart';
import 'package:lock_smith_car_service/gen/assets.gen.dart';
import 'package:lock_smith_car_service/presentation/controllers/common_controller/reusable_multipart_controller.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_button.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_dropdown.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_image_container.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_imagepicker.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_text_field.dart';

import '../../controllers/ profile/get_profile_controller.dart';

class PersonalInformation extends StatefulWidget {
  const PersonalInformation({super.key});

  @override
  State<PersonalInformation> createState() => _PersonalInformationState();
}

class _PersonalInformationState extends State<PersonalInformation> {
  final profileController = Get.find<GetProfileController>();
  final updateController = Get.find<ReusableMultipartController>();

  /// textEditing Controller========================
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _dobController = TextEditingController();
  final TextEditingController _workVehicleController = TextEditingController();
  final TextEditingController _businessNameController = TextEditingController();
  final TextEditingController _addressLine1Controller = TextEditingController();
  final TextEditingController _addressLine2Controller = TextEditingController();
  final TextEditingController _addressLine3Controller = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _stateController = TextEditingController();
  final TextEditingController _postalCodeController = TextEditingController();
  final TextEditingController _bankNameController = TextEditingController();
  final TextEditingController _accountNameController = TextEditingController();
  final TextEditingController _sortCodeController = TextEditingController();
  final TextEditingController _accountNumberController = TextEditingController();

  /// drop down variable
  String? selectedYears;
  String? selectedType;
  String? selectedVat;
  String? selectedCountry;

  // ---  Image states ---
  File? licenseFrontImg;
  File? licenseBackImg;
  File? profileImage;

  // --- Data Lists ---
  final List<String> years = ["1", "2", "3", "4", "5", "5+"];
  final List<String> businessType = ["Registered Business", "Sole Trader"];
  final List<String> vatList = ["0%", "5%", "20%"];

  final ImagePicker picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    if(profileController.profileResponse==null){
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _fetchProfileData();
      });
    }else{
      // Data already loaded, just populate fields
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _populateFieldsFromExistingData();
      });
    }

  }

  Future<void> _fetchProfileData() async {
    bool success = await profileController.getProfile();
    if (success && profileController.profileResponse != null) {
      _populateFieldsFromExistingData();
    }
  }



  void _populateFieldsFromExistingData() {
    final data = profileController.profileResponse!.data;

    // Map API data to Controllers
    _firstNameController.text = data.firstName;
    _lastNameController.text = data.lastName;
    _emailController.text = data.email;
    _phoneController.text = data.phoneNumber;
    _workVehicleController.text = data.workVehicle;
    _businessNameController.text = data.traderName;
    _addressLine1Controller.text = data.addressLine1;
    _addressLine2Controller.text = data.addressLine2;
    _addressLine3Controller.text = data.addressLine3;
    _cityController.text = data.city;
    _stateController.text = data.state;
    _postalCodeController.text = data.postalCode;

    if (data.dateOfBirth != null) {
      _dobController.text = data.dateOfBirth ?? "N/A";
    }

    // Payment Info
    if (data.paymentInfo != null) {
      _bankNameController.text = data.paymentInfo!.bankName;
      _accountNameController.text = data.paymentInfo!.accountName;
      _sortCodeController.text = data.paymentInfo!.bankCode;
      _accountNumberController.text = data.paymentInfo!.accountNumber;
    }

    // Map Dropdowns
    setState(() {
      selectedYears = years.contains(data.workExperience) ? data.workExperience : null;
      selectedType = businessType.contains(data.businessType) ? data.businessType : null;
      String vatString = "${data.vatRate.toInt()}%";
      selectedVat = vatList.contains(vatString) ? vatString : null;
      selectedCountry = data.country.isNotEmpty ? data.country : null;
    });
  }





  Future<void> _pickImage(ImageSource source) async {
    final XFile? pickedImage = await picker.pickImage(source: source);
    if (pickedImage != null) {
      setState(() {
        profileImage = File(pickedImage.path);
      });
    }
  }

  void _showPickerOptions(BuildContext context) {
    showModalBottomSheet(
      backgroundColor: Colors.white,
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt, color: AppColors.red500),
              title: const Text('Take a Photo'),
              onTap: () {
                Navigator.of(context).pop();
                _pickImage(ImageSource.camera);
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_library, color: AppColors.red500),
              title: const Text('Choose from Gallery'),
              onTap: () {
                Navigator.of(context).pop();
                _pickImage(ImageSource.gallery);
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: GetBuilder<GetProfileController>(builder: (controller) {
        return SafeArea(
          child: Stack(
            children: [
              if (controller.isLoading)
                Container(
                  color: Colors.black12,
                  child: const Center(child: SpinKitWave(color: AppColors.red500, size: 20)),
                ),
              CustomScrollView(
                slivers: [
                  SliverAppBar(
                    title: const Text("Personal information"),
                    leading: IconButton(
                      onPressed: () => Get.back(),
                      icon: const Icon(Icons.arrow_back_ios),
                    ),
                    centerTitle: true,
                    snap: true,
                    floating: true,
                    surfaceTintColor: AppColors.white300,
                  ),


                  if (controller.errorMessage != null)
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Center(child: Text(controller.errorMessage!, style: const TextStyle(color: Colors.red))),
                      ),
                    ),
                  SliverList(
                    delegate: SliverChildBuilderDelegate(
                          (context, index) {
                        switch (index) {
                          case 0: return _buildProfileHeader();
                          case 1: return const SizedBox(height: 16);
                          case 2: return _buildNameSection();
                          case 3: return const SizedBox(height: 16);
                          case 4: return _buildContactSection();
                          case 5: return const SizedBox(height: 16);
                          case 6: return _buildExperienceSection();
                          case 7: return const SizedBox(height: 16);
                          case 8: return _buildBusinessSection();
                          case 9: return const SizedBox(height: 16);
                          case 10: return _buildAddressSection();
                          case 11: return const SizedBox(height: 16);
                          case 12: return _buildDocumentSection(controller);
                          case 13: return const SizedBox(height: 16);
                          case 14: return _buildPaymentSection();
                          case 15: return const SizedBox(height: 24);
                          case 16: return _buildActionButton();
                          case 17: return const SizedBox(height: 40);
                          default: return const SizedBox();
                        }
                      },
                      childCount: 18,
                    ),
                  ),
                ],
              ),

            ],
          ),
        );
      }),
    );
  }

  // ====== Section Builders ======

  Widget _buildProfileHeader() {
    final data = profileController.profileResponse?.data;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: Row(
        children: [
          Stack(
            children: [
              CustomCachedImage(
                imageUrl: profileImage == null ? data?.profileUrl : null,
                imageFile: profileImage,
                isCircle: true,
                height: 130,
                width: 130,
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: GestureDetector(
                  onTap: () => _showPickerOptions(context),
                  child: Padding(
                    padding: const EdgeInsets.all(7),
                    child: SvgPicture.asset(
                      Assets.icons.pen,
                      width: 25,
                      height: 25,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Text(
              "${data?.firstName ?? ""} ${data?.lastName ?? ""}",
              style: AppTextStyle.sub_h2_20(),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNameSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Expanded(
            child: CustomTextField(
              controller: _firstNameController,
              title: "First Name",
              hintText: "Enter Name",
              prefixIcon: SvgPicture.asset(Assets.icons.user),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: CustomTextField(
              controller: _lastNameController,
              title: "Last Name",
              hintText: "Enter Name",
              prefixIcon: SvgPicture.asset(Assets.icons.user),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          CustomTextField(
            controller: _emailController,
            title: "Email",
            hintText: "Enter Email",
            prefixIcon: SvgPicture.asset(Assets.icons.icon),
          ),
          const SizedBox(height: 16),
          CustomTextField(
            controller: _phoneController,
            title: "Phone number",
            hintText: "Enter Phone Number",
            prefixIcon: SvgPicture.asset(Assets.icons.device),
          ),
          const SizedBox(height: 16),
          CustomTextField(
            controller: _dobController,
            title: "Date of Birth",
            hintText: "DD-MM-YYYY",
            prefixIcon: const Icon(Icons.calendar_month_outlined, color: AppColors.black400),
          ),
        ],
      ),
    );
  }

  Widget _buildExperienceSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          CustomDropdown<String>(
            hintText: "Select experience",
            prefixIcon: const Icon(Icons.history_edu_outlined),
            title: "How many years experience",
            value: selectedYears,
            items: years.map((year) => DropdownMenuItem(value: year, child: Text("$year ${year=="1" ? "Year" : "Years"}"))).toList(),
            onChanged: (value) => setState(() => selectedYears = value),
          ),
          const SizedBox(height: 16),
          CustomTextField(
            controller: _workVehicleController,
            title: "Work Vehicle Registration",
            hintText: "Enter Registration",
            prefixIcon: const Icon(Icons.local_shipping_outlined),
          ),
        ],
      ),
    );
  }

  Widget _buildBusinessSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          CustomDropdown<String>(
            title: "Business Type",
            hintText: "Select business type",
            prefixIcon: const Icon(Icons.business_center_outlined),
            value: selectedType,
            items: businessType.map((item) => DropdownMenuItem(value: item, child: Text(item))).toList(),
            onChanged: (val) => setState(() => selectedType = val),
          ),
          const SizedBox(height: 16),
          CustomTextField(
            controller: _businessNameController,
            title: "Business/Sole Trader Name",
            hintText: "Enter Name",
            prefixIcon: const Icon(Icons.storefront_outlined),
          ),
          const SizedBox(height: 16),
          CustomDropdown<String>(
            title: "VAT Rate",
            hintText: "Select",
            prefixIcon: const Icon(Icons.percent_rounded),
            value: selectedVat,
            items: vatList.map((item) => DropdownMenuItem(value: item, child: Text(item))).toList(),
            onChanged: (val) => setState(() => selectedVat = val),
          ),
        ],
      ),
    );
  }

  Widget _buildAddressSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: CustomTextField(
                  controller: _addressLine1Controller,
                  title: "Address Line 1",
                  hintText: "Enter Address",
                  prefixIcon: const Icon(Icons.location_on_outlined),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: CustomTextField(
                  controller: _addressLine2Controller,
                  title: "Address Line 2",
                  hintText: "Enter Address",
                  prefixIcon: const Icon(Icons.location_on_outlined),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: CustomTextField(
                  controller: _cityController,
                  title: "City/Town",
                  hintText: "Enter City",
                  prefixIcon: const Icon(Icons.map_outlined),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: CustomTextField(
                  controller: _stateController,
                  title: "County",
                  hintText: "Enter County",
                  prefixIcon: const Icon(Icons.layers_outlined, color: AppColors.black400),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: CustomTextField(
                  controller: _postalCodeController,
                  title: "Post Code",
                  hintText: "Enter Post Code",
                  prefixIcon: const Icon(Icons.markunread_mailbox_outlined),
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
                      title: "Country",
                      hintText: selectedCountry ?? "Select",
                      prefixIcon: const Icon(Icons.public_rounded),
                      suffixIcon: const Icon(Icons.keyboard_arrow_down_rounded, color: Colors.grey),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDocumentSection(GetProfileController controller) {
    final license = controller.profileResponse?.data.license;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          CustomImagePicker(
            imageUrl: license?.frontImage, /// if image from url
            selectedImage: licenseFrontImg,
            title: "Upload driving license(front)",
            onImageSelected: (File image) => setState(() => licenseFrontImg = image),
          ),
          const SizedBox(height: 16),
          CustomImagePicker(
            imageUrl: license?.backImage,/// if image from url
            selectedImage: licenseBackImg,
            title: "Upload driving license(back)",
            onImageSelected: (File image) => setState(() => licenseBackImg = image),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Payment Information", style: AppTextStyle.sub_h2_20()),
          const SizedBox(height: 16),
          CustomTextField(
            controller: _bankNameController,
            title: "Bank Name",
            hintText: "Enter Bank Name",
            prefixIcon: const Icon(Icons.account_balance_outlined, color: AppColors.black400),
          ),
          const SizedBox(height: 16),
          CustomTextField(
            controller: _accountNameController,
            title: "Account Name",
            hintText: "Enter Account Name",
            prefixIcon: const Icon(Icons.badge_outlined, color: AppColors.black400),
          ),
          const SizedBox(height: 16),
          CustomTextField(
            controller: _sortCodeController,
            title: "Sort Code",
            hintText: "Enter Sort Code",
            prefixIcon: const Icon(Icons.pin_outlined, color: AppColors.black400),
          ),
          const SizedBox(height: 16),
          CustomTextField(
            controller: _accountNumberController,
            title: "Account No",
            hintText: "Enter Account Number",
            prefixIcon: const Icon(Icons.numbers_rounded, color: AppColors.black400),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
      child: GetBuilder<ReusableMultipartController>(builder: (updateController) {
        return CustomButton(

          isLoading: updateController.isLoading,
          onPressed: () => _handleUpdateProfile(),
          text: "Update profile",
        );
      }),
    );
  }

  Future<void> _handleUpdateProfile() async {
    /// 1. Sanitize the dropdown values to match API expectations
    // Removes the '%' and converts "5%" -> "5"
    final String cleanVat = selectedVat?.replaceAll('%', '') ?? '0';

    // /2. Prepare text fields
    final Map<String, String> body = {
      'first_name': _firstNameController.text.trim(),
      'last_name': _lastNameController.text.trim(),
      'phone_number': _phoneController.text.trim(),
      'date_of_birth': _dobController.text.trim(),

      // API expects "2", not "2 Years"
      'work_experience': selectedYears ?? '',

      'work_vehicle': _workVehicleController.text.trim(),
      'business_type': selectedType ?? '',
      'trader_name': _businessNameController.text.trim(),

      // API expects 5, not "5%"
      'vat_rate': cleanVat,

      'address_line1': _addressLine1Controller.text.trim(),
      'address_line2': _addressLine2Controller.text.trim(),
      'address_line3': _addressLine3Controller.text.trim(),
      'city': _cityController.text.trim(),
      'state': _stateController.text.trim(),
      'country': selectedCountry ?? "",
      'postal_code': _postalCodeController.text.trim(),
      'bank_name': _bankNameController.text.trim(),
      'account_name': _accountNameController.text.trim(),
      'bank_code': _sortCodeController.text.trim().replaceAll(RegExp(r'\D'), ''),
      'account_number': _accountNumberController.text.trim().replaceAll(RegExp(r'\D'), ''),
    };

    // 3. Prepare files map
    final Map<String, File> files = {};
    if (profileImage != null) files['profile'] = profileImage!;
    if (licenseFrontImg != null) files['front_photo'] = licenseFrontImg!;
    if (licenseBackImg != null) files['back_photo'] = licenseBackImg!;

    // 4. Execute Request
    bool isSuccess = await updateController.sendMultipartRequest(
         url:  AppUrl.updateProfile,
         method: "PATCH",
          fields: body,
          files: files
    );

    if (isSuccess) {
       SnackbarService.success("Profile updated successfully");
      profileController.getProfile(); // Refresh the UI with new data
    } else {
      SnackbarService.error("Update failed");
    }
  }





}