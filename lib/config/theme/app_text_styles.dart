import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTextStyles {
  static TextStyle blackTextStyle({
    FontWeight fontWeight = FontWeight.w400,
    double fontSize = 16,
  }) {
    return GoogleFonts.poppins(
      color: AppColors.blackColor,
      fontWeight: fontWeight,
      fontSize: fontSize,
    );
  }

  static TextStyle whiteTextStyle({
    FontWeight fontWeight = FontWeight.w400,
    double fontSize = 16,
  }) {
    return GoogleFonts.poppins(
      color: AppColors.whiteColor,
      fontWeight: fontWeight,
      fontSize: fontSize,
    );
  }

  static TextStyle grayTextStyle({
    FontWeight fontWeight = FontWeight.w400,
    double fontSize = 16,
  }) {
    return GoogleFonts.poppins(
      color: AppColors.grayColor,
      fontWeight: fontWeight,
      fontSize: fontSize,
    );
  }

  static TextStyle darkGrayTextStyle({
    FontWeight fontWeight = FontWeight.w400,
    double fontSize = 16,
  }) {
    return GoogleFonts.poppins(
      color: AppColors.darkGrayColor,
      fontWeight: fontWeight,
      fontSize: fontSize,
    );
  }

  static TextStyle blueTextStyle({
    FontWeight fontWeight = FontWeight.w400,
    double fontSize = 16,
  }) {
    return GoogleFonts.poppins(
      color: AppColors.blueColor,
      fontWeight: fontWeight,
      fontSize: fontSize,
    );
  }
}

const FontWeight kLight = FontWeight.w300;
const FontWeight kRegular = FontWeight.w400;
const FontWeight kMedium = FontWeight.w500;
const FontWeight kSemiBold = FontWeight.w600;
const FontWeight kBold = FontWeight.w700;
