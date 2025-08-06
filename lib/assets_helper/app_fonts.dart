import 'package:google_fonts/google_fonts.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tbriggs/assets_helper/app_colors.dart';

class TextFontStyle {
  TextFontStyle._();

  /*custom font use anywhere*/

  static final textStyle20UrbanistW500 = GoogleFonts.urbanist(
      color: AppColor.cFFFFFF, fontSize: 30.sp, fontWeight: FontWeight.w500);

  static final textStyle24RobotoW600 = GoogleFonts.roboto(
    color: AppColor.c282828,
    fontSize: 24.sp,
    fontWeight: FontWeight.w600,
    height: 3.h,
    letterSpacing: 0,
  );

  static final textStyle24c4A90E2urbanistW600 = GoogleFonts.urbanist(
    color: AppColor.c4A90E2,
    fontSize: 24.sp,
    fontWeight: FontWeight.w600,
    height: 1.33.h,
    letterSpacing: 0,
  );

  static final textStyle13PoppinsW500 = GoogleFonts.poppins(
    color: AppColor.c282828,
    fontSize: 13.sp,
    fontWeight: FontWeight.w500,
    height: 1.6.h,
    letterSpacing: 0,
  );

  static final textStyleur16banistsW400 = GoogleFonts.urbanist(
    color: AppColor.cCFD0D5,
    fontSize: 16.sp,
    fontWeight: FontWeight.w400,
    height: 1.50.h,
    letterSpacing: 0,
  );

  static final textStyle18urbanistsW500 = GoogleFonts.urbanist(
    color: AppColor.cFFFFFF,
    fontSize: 18.sp,
    fontWeight: FontWeight.w500,
    height: 1.50.h,
    letterSpacing: 0,
  );

  static final textStyleur14banistsW500 = GoogleFonts.urbanist(
    color: AppColor.cFFFFFF,
    fontSize: 14.sp,
    fontWeight: FontWeight.w500,
    height: 1.50.h,
    letterSpacing: 0,
  );

  static final textStyleur12banistsW400 = GoogleFonts.urbanist(
    color: AppColor.cFFFFFF,
    fontSize: 12.sp,
    fontWeight: FontWeight.w400,
    height: 1.50.h,
    letterSpacing: 0,
  );

  static final textStyleur12c4A90E2banistsW400 = GoogleFonts.urbanist(
    color: AppColor.c4A90E2,
    fontSize: 12.sp,
    fontWeight: FontWeight.w400,
    height: 1.33.h,
    letterSpacing: 0,
  );

  static final textStyleur12banistsc6B7280W400 = GoogleFonts.urbanist(
    color: AppColor.c6B7280,
    fontSize: 12.sp,
    fontWeight: FontWeight.w400,
    height: 1.50.h,
    letterSpacing: 0,
  );

  static final textStyle24urbanistsW400 = GoogleFonts.urbanist(
    color: AppColor.cCFD0D5,
    fontSize: 24.sp,
    fontWeight: FontWeight.w600,
    height: 1.33.h,
    letterSpacing: 0,
  );

  // static var textStyle32RighteousW400 = TextStyle(
  //     fontFamily: 'Righteous',
  //     fontFamilyFallback: const [
  //       'Righteous',
  //     ],
  //     color: AppColor.c000000,
  //     fontSize: 32.sp,
  //     height: 1.4,
  //     letterSpacing: 0,
  //     fontWeight: FontWeight.bold);

  // static var textStyle12PoppinsW300 = TextStyle(
  //     fontFamily: 'Poppins',
  //     fontFamilyFallback: const [
  //       'Open Sans',
  //       'Poppins',
  //       'Noto Sans',
  //     ],
  //     color: AppColor.cFFFFFF,
  //     fontSize: 12.sp,
  //     height: 1.50,
  //     fontWeight: FontWeight.w300);
}
