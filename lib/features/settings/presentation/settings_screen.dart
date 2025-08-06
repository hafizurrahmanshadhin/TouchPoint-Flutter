import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:tbriggs/assets_helper/app_colors.dart';
import 'package:tbriggs/assets_helper/app_fonts.dart';
import 'package:tbriggs/assets_helper/app_icons.dart';
import 'package:tbriggs/common_widgets/custom_button_two.dart';
import 'package:tbriggs/helpers/all_routes.dart';
import 'package:tbriggs/helpers/di.dart';
import 'package:tbriggs/helpers/navigation_service.dart';
import 'package:tbriggs/helpers/toast.dart';
import 'package:tbriggs/helpers/ui_helpers.dart';
import 'package:tbriggs/networks/api_acess.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool notificationsstate = true;
  // bool isLoading = ValueNotifier<bool>(false);
  final istLoggedOut = ValueNotifier<bool>(false);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.c1F222B,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColor.c1F222B,
        automaticallyImplyLeading: false,
        title: Row(children: [
          GestureDetector(
            onTap: () {
              NavigationService.goBack();
            },
            child: Icon(
              Icons.arrow_back_ios_new_outlined,
              color: Colors.white,
              size: 24,
            ),
          ),
          UIHelper.horizontalSpace(20.w),
          Text(
            'Setting',
            style: TextFontStyle.textStyle24c4A90E2urbanistW600
                .copyWith(color: AppColor.cFFFFFF),
          ),
        ]),
      ),
      body: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          children: [
            Row(
              children: [
                SvgPicture.asset(AppIcons.notifications_icon),
                UIHelper.horizontalSpace(20.w),
                Text('Notifications',
                    style: TextFontStyle.textStyleur16banistsW400),
                Spacer(),
                Switch(
                    value: notificationsstate,
                    activeColor: AppColor.cFFFFFF,
                    activeTrackColor: AppColor.c4A90E2,
                    inactiveThumbColor: AppColor.cFFFFFF,
                    inactiveTrackColor: AppColor.cC5C5C5,
                    onChanged: (value) {
                      setState(() {
                        notificationsstate = !notificationsstate;
                      });
                    }),
              ],
            ),
            UIHelper.verticalSpace(16.h),
            GestureDetector(
              onTap: () {
                showModalBottomSheet(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(500.r),
                      topRight: Radius.circular(500.r),
                    ),
                  ),
                  context: context,
                  builder: (context) {
                    return Container(
                        padding: EdgeInsets.all(16.w),
                        decoration: BoxDecoration(
                          color: AppColor.c1F222B,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(20.r),
                            topRight: Radius.circular(20.r),
                          ),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Align(
                              alignment: Alignment.center,
                              child: Container(
                                height: 5.h,
                                width: 60.w,
                                decoration: BoxDecoration(
                                  color: AppColor.cFFFFFF,
                                  borderRadius: BorderRadius.circular(50.r),
                                ),
                              ),
                            ),
                            UIHelper.verticalSpace(20.h),
                            Text('Log Out',
                                style: TextFontStyle.textStyle20UrbanistW500
                                    .copyWith(color: AppColor.cD0021B)),
                            UIHelper.verticalSpace(20.h),
                            Divider(
                              color: AppColor.c2B2E35,
                              thickness: 2,
                            ),
                            UIHelper.verticalSpace(20.h),
                            Text(
                              'Are you sure you want to log out?',
                              style: TextFontStyle.textStyleur16banistsW400,
                            ),
                            UIHelper.verticalSpace(20.h),
                            SizedBox(
                              height: 50.h,
                              child: Row(
                                spacing: 16.w,
                                children: [
                                  Expanded(
                                    child: CustomButtonTow(
                                      border: Border.all(
                                        color: AppColor.c919EAB, // Border color
                                        width: 2.w, // Border width
                                      ),
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 31.w),
                                      radius: BorderRadius.circular(50.r),
                                      color: AppColor.c2B2E35,
                                      title: Text(
                                        'Cancel',
                                        style: TextFontStyle
                                            .textStyle18urbanistsW500,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: ValueListenableBuilder(
                                      valueListenable: istLoggedOut,
                                      builder: (context, istLoggedOut, child) {
                                        return CustomButtonTow(
                                          onTap: () async {
                                            try {
                                              if (istLoggedOut)
                                                return; // Prevent multiple taps

                                              setState(
                                                  () => istLoggedOut = true);
                                              bool success =
                                                  await getLogOutRXBoj.logOut();
                                              if (success) {
                                                Navigator.of(context)
                                                    .pop(false);
                                                appData.erase();
                                                // appData.write(
                                                //     kKeyIsLoggedIn, false);
                                                ToastUtil.showLongToast(
                                                    "Logout Successful");
                                                // totalDataClean();
                                                NavigationService
                                                    .navigateToUntilReplacement(
                                                        Routes.loginScreen);
                                              } else {
                                                ToastUtil.showLongToast(
                                                    "Logout failed. Please try again.");
                                              }
                                            } catch (e) {
                                              ToastUtil.showLongToast(
                                                  "An error occurred during logout.");
                                            } finally {
                                              if (mounted) {
                                                setState(
                                                    () => istLoggedOut = false);
                                              }
                                            }
                                          },
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 31.w),
                                          radius: BorderRadius.circular(50.r),
                                          title: istLoggedOut
                                              ? Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    SizedBox(
                                                        width: 20.w,
                                                        height: 20.w,
                                                        child:
                                                            CircularProgressIndicator(
                                                          strokeWidth: 2,
                                                          color: Colors.white,
                                                        )),
                                                    SizedBox(width: 10.w),
                                                    Text(
                                                      'Logging out…',
                                                      style: TextFontStyle
                                                          .textStyle18urbanistsW500,
                                                    ),
                                                  ],
                                                )
                                              : Text(
                                                  "Yes, Logout",
                                                  style: TextFontStyle
                                                      .textStyle18urbanistsW500,
                                                ),
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            )
                          ],
                        ));
                  },
                );
              },
              child: Row(
                children: [
                  SvgPicture.asset(AppIcons.lotout_icon),
                  UIHelper.horizontalSpace(20.w),
                  Text('Log Out',
                      style: TextFontStyle.textStyleur16banistsW400),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
