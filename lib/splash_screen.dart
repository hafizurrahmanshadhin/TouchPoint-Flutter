import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lottie/lottie.dart';
import 'package:tbriggs/assets_helper/app_colors.dart';
import 'package:tbriggs/assets_helper/app_fonts.dart';
import 'package:tbriggs/assets_helper/app_icons.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.primary_color,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            height: 100.h,
          ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  AppIcons.logo,
                  height: 24.h,
                  width: 24.w,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Touch', style: TextFontStyle.textStyle20UrbanistW500),
                    Text('pnt',
                        style: TextFontStyle.textStyle20UrbanistW500
                            .copyWith(color: AppColor.c4A90E2)),
                  ],
                ),
                Text(
                  "Social isn’t media",
                  style: TextFontStyle.textStyle24c4A90E2urbanistW600
                      .copyWith(fontSize: 20.sp, color: Colors.white),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.only(bottom: 50.h),
            child: Lottie.asset('assets/lottie/loading.json',
                height: 100.h, width: 100.w),
          )
        ],
      ),
    );
  }
}
