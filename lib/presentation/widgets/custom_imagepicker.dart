import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_style.dart';

class CustomImagePicker extends StatelessWidget {
  final File? selectedImage;
  final Function(File) onImageSelected;
  final String? title;
  final String? iconPath; // Path to your Assets.icons.camera

  const CustomImagePicker({
    super.key,
    this.selectedImage,
    required this.onImageSelected,
    this.title,
    this.iconPath,
  });

  Future<void> _pickImage(ImageSource source, BuildContext context) async {
    final ImagePicker picker = ImagePicker();
    final XFile? pickedImage = await picker.pickImage(source: source);

    if (pickedImage != null) {
      onImageSelected(File(pickedImage.path));
    }
    if (context.mounted) Navigator.pop(context);
  }

  void _showPickerOptions(BuildContext context) {
    showModalBottomSheet(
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
              onTap: () => _pickImage(ImageSource.camera, context),
            ),
            ListTile(
              leading: const Icon(Icons.photo_library, color: AppColors.red500),
              title: const Text('Choose from Gallery'),
              onTap: () => _pickImage(ImageSource.gallery, context),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null) ...[
          Text(title!, style: AppTextStyle.sub_h4_16(color: AppColors.black500)),
          const SizedBox(height: 14),
        ],
        GestureDetector(
          onTap: () => _showPickerOptions(context),
          child: Container(
            width: double.infinity,
            height: 155,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.withOpacity(0.3)),
              color: Colors.grey.withOpacity(0.05),
            ),
            child: selectedImage == null
                ? Center(
              child: iconPath != null
                  ? SvgPicture.asset(iconPath!, width: 30, height: 30)
                  : const Icon(Icons.camera_alt_outlined, size: 30, color: Colors.grey),
            )
                : ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.file(
                selectedImage!,
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
      ],
    );
  }
}