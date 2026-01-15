import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';
// Ensure your AppColors file is imported here

abstract class AppTextStyle {
  // --- H1 (56px) ---
  static TextStyle h1_56_400({Color color = AppColors.black500}) {
    return GoogleFonts.outfit(
      fontSize: 56,
      fontWeight: FontWeight.w400,
      color: color,
    );
  }

  static TextStyle h1_56_500({Color color = AppColors.black500}) {
    return GoogleFonts.outfit(
      fontSize: 56,
      fontWeight: FontWeight.w500,
      color: color,
    );
  }

  static TextStyle h1_56_600({Color color = AppColors.black500}) {
    return GoogleFonts.outfit(
      fontSize: 56,
      fontWeight: FontWeight.w600,
      color: color,
    );
  }

  // --- H2 (44px) ---
  static TextStyle h2_44_400({Color color = AppColors.black500}) {
    return GoogleFonts.outfit(
      fontSize: 44,
      fontWeight: FontWeight.w400,
      color: color,
    );
  }

  static TextStyle h2_44_500({Color color = AppColors.black500}) {
    return GoogleFonts.outfit(
      fontSize: 44,
      fontWeight: FontWeight.w500,
      color: color,
    );
  }

  static TextStyle h2_44_600({Color color = AppColors.black500}) {
    return GoogleFonts.outfit(
      fontSize: 44,
      fontWeight: FontWeight.w600,
      color: color,
    );
  }

  // --- H3 (32px) ---
  static TextStyle h3_32_400({Color color = AppColors.black500}) {
    return GoogleFonts.outfit(
      fontSize: 32,
      fontWeight: FontWeight.w400,
      color: color,
    );
  }

  static TextStyle h3_32_500({Color color = AppColors.black500}) {
    return GoogleFonts.outfit(
      fontSize: 32,
      fontWeight: FontWeight.w500,
      color: color,
    );
  }

  static TextStyle h3_32_600({Color color = AppColors.black500}) {
    return GoogleFonts.outfit(
      fontSize: 32,
      fontWeight: FontWeight.w600,
      color: color,
    );
  }

  // --- H4 (24px) ---
  static TextStyle h4_24_400({Color color = AppColors.black500}) {
    return GoogleFonts.outfit(
      fontSize: 24,
      fontWeight: FontWeight.w400,
      color: color,
    );
  }

  static TextStyle h4_24_500({Color color = AppColors.black500}) {
    return GoogleFonts.outfit(
      fontSize: 24,
      fontWeight: FontWeight.w500,
      color: color,
    );
  }

  static TextStyle h4_24_600({Color color = AppColors.black500}) {
    return GoogleFonts.outfit(
      fontSize: 24,
      fontWeight: FontWeight.w600,
      color: color,
    );
  }

  // --- H5 (20px) ---
  static TextStyle h5_20_400({Color color = AppColors.black500}) {
    return GoogleFonts.outfit(
      fontSize: 20,
      fontWeight: FontWeight.w400,
      color: color,
    );
  }

  static TextStyle h5_20_500({Color color = AppColors.black500}) {
    return GoogleFonts.outfit(
      fontSize: 20,
      fontWeight: FontWeight.w500,
      color: color,
    );
  }

  static TextStyle h5_20_600({Color color = AppColors.black500}) {
    return GoogleFonts.outfit(
      fontSize: 20,
      fontWeight: FontWeight.w600,
      color: color,
    );
  }

  // --- Subtitles ---
  static TextStyle sub_h1_24({Color color = AppColors.black500}) {
    return GoogleFonts.outfit(
      fontSize: 24,
      fontWeight: FontWeight.w500,
      color: color,
    );
  }

  static TextStyle sub_h2_20({Color color = AppColors.black500}) {
    return GoogleFonts.outfit(
      fontSize: 20,
      fontWeight: FontWeight.w500,
      color: color,
    );
  }

  static TextStyle sub_h3_18({Color color = AppColors.black500}) {
    return GoogleFonts.outfit(
      fontSize: 18,
      fontWeight: FontWeight.w500,
      color: color,
    );
  }

  static TextStyle sub_h4_16({Color color = AppColors.black500}) {
    return GoogleFonts.outfit(
      fontSize: 16,
      fontWeight: FontWeight.w500,
      color: color,
    );
  }

  // --- Body ---
  static TextStyle body_1_16({Color color = AppColors.black500}) {
    return GoogleFonts.outfit(
      fontSize: 16,
      fontWeight: FontWeight.w400,
      color: color,
    );
  }

  static TextStyle body_2_14({Color color = AppColors.black500}) {
    return GoogleFonts.outfit(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      color: color,
    );
  }

  static TextStyle body_3_12({Color color = AppColors.black500}) {
    return GoogleFonts.outfit(
      fontSize: 12,
      fontWeight: FontWeight.w400,
      color: color,
    );
  }

  static TextStyle body_4_10({Color color = AppColors.black500}) {
    return GoogleFonts.outfit(
      fontSize: 10,
      fontWeight: FontWeight.w400,
      color: color,
    );
  }

  // Fixed the "color = A" error here
  static TextStyle body_5_8({Color color = AppColors.black500}) {
    return GoogleFonts.outfit(
      fontSize: 8,
      fontWeight: FontWeight.w400,
      color: color,
    );
  }

  static Widget fieldLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        label,
        // Used AppColors here as well for consistency
        style: sub_h4_16(color: AppColors.black500),
      ),
    );
  }
}