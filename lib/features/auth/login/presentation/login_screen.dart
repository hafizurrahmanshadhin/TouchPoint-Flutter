import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:tbriggs/assets_helper/app_colors.dart';
import 'package:tbriggs/assets_helper/app_fonts.dart';
import 'package:tbriggs/common_widgets/custom_button_two.dart';
import 'package:tbriggs/constants/app_constants.dart';
import 'package:tbriggs/features/auth/login/presentation/google_service/google_service.dart';
import 'package:tbriggs/helpers/all_routes.dart';
import 'package:tbriggs/helpers/di.dart';
import 'package:tbriggs/helpers/navigation_service.dart';
import 'package:tbriggs/helpers/ui_helpers.dart';
import 'package:tbriggs/networks/api_acess.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isLoading = false;

  Future<void> signInWithGoogle() async {
    try {
      setState(() => _isLoading = true);

      final user = await GoogleAuthData.signInWithGoogle(context);
      if (user == null) {
        throw Exception('Google sign-in returned null user');
      }

      // Wait for login process to complete
      await Future.delayed(const Duration(milliseconds: 500));

      final isSub = appData.read(KKIsSub) ?? false;

      if (isSub) {
        NavigationService.navigateToWithArgs(
          Routes.bottomNavBar,
          {"pageNum": 0},
        );
      } else {
        // NavigationService.navigateTo(Routes.choosePlanScreen);
        chooseSubscriptionRxObj
            .chooseSubscriptionPlan(plan_id: 1)
            .then((Value) {
          if (Value) {
            NavigationService.navigateToWithArgs(
              Routes.bottomNavBar,
              {
                "pageNum": 0,
              },
            );
          }
        }).catchError((error) {
          Get.snackbar(
            'Error',
            'Failed to subscribe: ${error.toString()}',
            backgroundColor: Colors.red,
          );
        });
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to sign in with Google: ${e.toString()}',
        backgroundColor: Colors.red,
      );
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.primary_color,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Spacer(),
            Expanded(
              flex: 2,
              child: Container(
                width: 307.w,
                height: 300.h,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/loginImage.png'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            UIHelper.verticalSpace(70.h),
            Center(
              child: Text(
                'Sign in with Google to sync your\n Touchpnt across all your devices.',
                style: TextFontStyle.textStyleur16banistsW400
                    .copyWith(fontSize: 16.sp),
                textAlign: TextAlign.center,
              ),
            ),
            Expanded(
              flex: 1,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  CustomButtonTow(
                    onTap: _isLoading ? null : signInWithGoogle,
                    radius: BorderRadius.circular(48.r),
                    color: AppColor.c1F222B,
                    title: _isLoading
                        ? const Center(
                            child: CircularProgressIndicator(
                              valueColor:
                                  AlwaysStoppedAnimation<Color>(Colors.white),
                            ),
                          )
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                'assets/icons/Google Logo.svg',
                                height: 24.h,
                              ),
                              UIHelper.horizontalSpace(10.w),
                              Text(
                                'Continue with Google',
                                style: TextFontStyle.textStyleur16banistsW400,
                              ),
                            ],
                          ),
                  ),
                ],
              ),
            ),
            UIHelper.verticalSpace(48.h),
          ],
        ),
      ),
    );
  }
}
