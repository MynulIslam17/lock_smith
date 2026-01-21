import 'dart:io';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lock_smith_car_service/core/constants/app_colors.dart';
import 'package:lock_smith_car_service/core/constants/app_text_style.dart';
import 'package:lock_smith_car_service/gen/assets.gen.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_button.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_dropdown.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_image_container.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_imagepicker.dart';
import 'package:lock_smith_car_service/presentation/widgets/custom_text_field.dart';

class PersonalInformation extends StatefulWidget {
  const PersonalInformation({super.key});

  @override
  State<PersonalInformation> createState() => _PersonalInformationState();
}

class _PersonalInformationState extends State<PersonalInformation> {
  // --- Data Lists ---
  final List<String> years = ["1", "2", "3", "4", "5", "5+"];
  final List<String> businessType = ["Registered Business", "Sole Trader"];
  final List<String> vatList = ["0%", "5%", "20%"];
  // Removed fake long country
  final List<String> countries = ["United Kingdom", "USA", "Canada"];

  // --- Form State ---
  String? selectedYears;
  String? selectedType;
  String? selectedVat;
  String? selectedCountry;
  File? licenseFrontImg;
  File? licenseBackImg;
  File? profileImage;

  final ImagePicker picker = ImagePicker();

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
                Navigator.of(context).pop(); // Use Navigator instead of Get.back()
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

  // ====== Section Builders ======

  Widget _buildProfileHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: Row(
        children: [
          Stack(
            children: [
              CustomCachedImage(
                imageUrl: profileImage == null ? "assets/images/profile.jpg" : null,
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
          Text("Mynul Islam", style: AppTextStyle.sub_h2_20()),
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
              title: "First Name",
              hintText: "Enter Name",
              prefixIcon: SvgPicture.asset(Assets.icons.user),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: CustomTextField(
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
            title: "Email",
            hintText: "Enter Email",
            prefixIcon: SvgPicture.asset(Assets.icons.icon),
          ),
          const SizedBox(height: 16),
          CustomTextField(
            title: "Phone number",
            hintText: "Enter Phone Number",
            prefixIcon: SvgPicture.asset(Assets.icons.device),
          ),
          const SizedBox(height: 16),
          CustomTextField(
            title: "Date of Birth",
            hintText: "DD-MM-YY",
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
            items: years.map((year) => DropdownMenuItem(value: year, child: Text(year))).toList(),
            onChanged: (value) => setState(() => selectedYears = value),
          ),
          const SizedBox(height: 16),
          CustomTextField(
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
                  title: "Address Line 1",
                  hintText: "Enter Address",
                  prefixIcon: const Icon(Icons.location_on_outlined),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: CustomTextField(
                  title: "Address Line 2",
                  hintText: "Enter Address",
                  prefixIcon: const Icon(Icons.location_on_outlined),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          CustomTextField(
            title: "Address Line 3",
            hintText: "Enter Address",
            prefixIcon: const Icon(Icons.location_on_outlined),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: CustomTextField(
                  title: "City/Town",
                  hintText: "Enter City",
                  prefixIcon: const Icon(Icons.map_outlined),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: CustomTextField(
                  title: "State",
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

  Widget _buildDocumentSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          CustomImagePicker(
            selectedImage: licenseFrontImg,
            title: "Upload driving license(front)",
            onImageSelected: (File image) => setState(() => licenseFrontImg = image),
          ),
          const SizedBox(height: 16),
          CustomImagePicker(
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
            title: "Bank Name",
            hintText: "Enter Bank Name",
            prefixIcon: const Icon(Icons.account_balance_outlined, color: AppColors.black400),
          ),
          const SizedBox(height: 16),
          CustomTextField(
            title: "Account Name",
            hintText: "Enter Account Name",
            prefixIcon: const Icon(Icons.badge_outlined, color: AppColors.black400),
          ),
          const SizedBox(height: 16),
          CustomTextField(
            title: "Sort Code",
            hintText: "Enter Sort Code",
            prefixIcon: const Icon(Icons.pin_outlined, color: AppColors.black400),
          ),
          const SizedBox(height: 16),
          CustomTextField(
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
      child: CustomButton(
        onPressed: () {
          // Submit logic
        },
        text: "Update profile",
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: CustomScrollView(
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
                    case 12: return _buildDocumentSection(); // Only built when scrolled near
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
      ),
    );
  }
}