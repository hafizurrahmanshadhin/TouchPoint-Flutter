import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:tbriggs/assets_helper/app_colors.dart';
import 'package:tbriggs/assets_helper/app_fonts.dart';
import 'package:tbriggs/assets_helper/app_icons.dart';
import 'package:tbriggs/common_widgets/custom_button.dart';
import 'package:tbriggs/common_widgets/my_custom_appbar.dart';
import 'package:tbriggs/common_widgets/otp_box.dart';
import 'package:tbriggs/helpers/all_routes.dart';
import 'package:tbriggs/helpers/navigation_service.dart';
import 'package:tbriggs/helpers/ui_helpers.dart';


class OtpVerificationScreen extends StatefulWidget {
  const OtpVerificationScreen({super.key});

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  // ----------- variables --------

  TextEditingController emailController = TextEditingController();
  TextEditingController otpController1 = TextEditingController();
  TextEditingController otpController2 = TextEditingController();
  TextEditingController otpController3 = TextEditingController();
  TextEditingController otpController4 = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  int _remainingSeconds = 120;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startCountdown();
  }

  // Method to start the countdown timer
  void _startCountdown() {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (_remainingSeconds > 0) {
        setState(() {
          _remainingSeconds--;
        });
      } else {
        _timer?.cancel(); // Stop the timer when it reaches 0
      }
    });
  }

  // Method to convert remaining seconds into minutes:seconds format
  String formatTime(int seconds) {
    int minutes = seconds ~/ 60;
    int remainingSeconds = seconds % 60;
    return '${minutes}:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyCustomAppBar(
        leading: IconButton(
          padding: EdgeInsets.zero,
          onPressed: () {
            NavigationService.goBack;
          },
          icon: Container(
            padding: EdgeInsets.all(11.w),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100.r),
                color: AppColor.cEDEEF0),
            child: SvgPicture.asset(
              AppIcons.arrow_back,
              height: 47.h,
              width: 47.w,
            ),
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                UIHelper.verticalSpace(32.h),
                Text('OTP Verification',
                    style: TextFontStyle.textStyle24RobotoW600),
                UIHelper.verticalSpace(8.h),
                Text(
                    // textAlign: TextAlign.justify,
                    'Please check your email phone number',
                    style: TextFontStyle.textStyle24RobotoW600.copyWith(
                      color: AppColor.c6C7685,
                      fontSize: 14.sp,
                      height: 1.2.h,
                      fontWeight: FontWeight.w400,
                    )),
                RichText(
                    textAlign: TextAlign.justify,
                    text: TextSpan(
                        text: ' +91 7428730894',
                        style: TextFontStyle.textStyle24RobotoW600.copyWith(
                          color: AppColor.c6C7685,
                          fontSize: 16.sp,
                          height: 1.3.h,
                          letterSpacing: 0,
                          fontWeight: FontWeight.w500,
                        ),
                        children: [
                          TextSpan(
                              text: ' to see the verification code',
                              style:
                                  TextFontStyle.textStyle24RobotoW600.copyWith(
                                color: AppColor.c6C7685,
                                fontSize: 14.sp,
                                height: 1.2.h,
                                letterSpacing: 0,
                                fontWeight: FontWeight.w400,
                              ),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  // Handle Terms and Conditions link tap
                                }),
                        ])),
                UIHelper.verticalSpace(32.h),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text('OTP Code',
                      style: TextFontStyle.textStyle24RobotoW600.copyWith(
                        color: AppColor.c282828,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                      )),
                ),
                UIHelper.verticalSpace(14.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    OTPBox(controller: otpController1),
                    OTPBox(controller: otpController2),
                    OTPBox(controller: otpController3),
                    OTPBox(controller: otpController4)
                  ],
                ),
                UIHelper.verticalSpace(24.h),
                CustomButton(
                  backgroundColor: AppColor.c15191F,
                  onPressed: () {
                    NavigationService.navigateTo(Routes.enterpriceLoginScreen);
                  },
                  text: 'Verify',
                  style: TextFontStyle.textStyle24RobotoW600
                      .copyWith(fontSize: 16.sp, color: AppColor.cFFFFFF),
                ),
                UIHelper.verticalSpace(16.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Resend code to',
                        style: TextFontStyle.textStyle24RobotoW600.copyWith(
                          color: AppColor.c7D848D,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w400,
                        )),
                    UIHelper.horizontalSpace(4.w),
                    GestureDetector(
                      onTap: _remainingSeconds == 0
                          ? () {
                              //Logic to resend code when timer reaches 0

                              // NavigationService.navigateTo(
                              //     Routes.enterpriceLoginScreen);
                            }
                          : null,
                      child: Container(
                        child: Text(
                          formatTime(_remainingSeconds), // Format the time here
                          style: TextFontStyle.textStyle24RobotoW600.copyWith(
                            color: AppColor.c6C7685,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    )
                  ],
                ),
                UIHelper.horizontalSpace(32.w),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
