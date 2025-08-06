// ignore_for_file: deprecated_member_use

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:tbriggs/assets_helper/app_colors.dart';
import 'package:tbriggs/assets_helper/app_fonts.dart';
import 'package:tbriggs/assets_helper/app_icons.dart';
import 'package:tbriggs/assets_helper/app_images.dart';
import 'package:tbriggs/common_widgets/custom_button.dart';
import 'package:tbriggs/common_widgets/p_custom_app_bar.dart';
import 'package:tbriggs/features/touchpoint/model/detailsOfTouchpointModel.dart';
import 'package:tbriggs/helpers/all_routes.dart';
import 'package:tbriggs/helpers/navigation_service.dart';
import 'package:tbriggs/helpers/ui_helpers.dart';
import 'package:tbriggs/networks/api_acess.dart';
import 'package:url_launcher/url_launcher.dart';

class TouchpointDetailsScreen extends StatefulWidget {
  final int id;
  const TouchpointDetailsScreen({super.key, required this.id});

  @override
  State<TouchpointDetailsScreen> createState() =>
      _TouchpointDetailsScreenState();
}

class _TouchpointDetailsScreenState extends State<TouchpointDetailsScreen> {
  int selectedIndex = -1;
  var TouchPointsmethod = '';
  var phoneNumber = '';
  StreamSubscription? _subscription;

  @override
  void initState() {
    super.initState();
    getDetailstouchpointRXObj.GetDetails(id: widget.id);
    _subscription = getDetailstouchpointRXObj.dataFetcher.listen((data) {
      if (data != null && data.data != null && data.data!.touchPoint != null) {
        if (mounted) {
          setState(() {
            TouchPointsmethod = data.data!.touchPoint!.contactMethod ?? 'call';
            phoneNumber = data.data!.touchPoint!.phoneNumber!;
          });
        }
      }
    });
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
    getDetailstouchpointRXObj.clean();
  }

  Future<void> _launchCall() async {
    final Uri uri = Uri(scheme: 'tel', path: phoneNumber);
    await launchUrl(uri);
  }

  Future<void> _launchText() async {
    final Uri uri = Uri(scheme: 'sms', path: phoneNumber);
    await launchUrl(uri);
  }

  void _showResetDialog(String name, String method, int id) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          elevation: 0,
          insetPadding: EdgeInsets.zero,
          child: Container(
            width: MediaQuery.of(context).size.width * 0.9,
            decoration: BoxDecoration(
              color: AppColor.c1F222B,
              borderRadius: BorderRadius.circular(16.r),
            ),
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 34.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                UIHelper.verticalSpace(32.h),
                Text(
                  'Reset ${name}\'s Touchpoint?',
                  textAlign: TextAlign.center,
                  style: TextFontStyle.textStyle24c4A90E2urbanistW600,
                ),
                UIHelper.verticalSpace(32.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 14.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // No button
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          padding: EdgeInsets.symmetric(
                              vertical: 11.h, horizontal: 26.w),
                          alignment: Alignment.center,
                          child: Text(
                            "No",
                            style:
                                TextFontStyle.textStyle20UrbanistW500.copyWith(
                              fontSize: 20.sp,
                              color: AppColor.cFFFFFF,
                              height: 1.2,
                            ),
                          ),
                        ),
                      ),
                      UIHelper.horizontalSpace(16.w),
                      // Vertical Divider
                      Container(
                        width: 1,
                        height: 40.h,
                        color: Colors.black,
                      ),
                      UIHelper.horizontalSpace(16.w),
                      // Yes button
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                          NavigationService.navigateToWithArgs(
                              Routes.touchpointProgressScreen, {
                            'id': id,
                            'username': name,
                            'contact_method': method,
                          });
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(
                              vertical: 11.h, horizontal: 26.w),
                          alignment: Alignment.center,
                          child: Text(
                            "Yes",
                            style:
                                TextFontStyle.textStyle20UrbanistW500.copyWith(
                              fontSize: 20.sp,
                              color: AppColor.c00E592,
                              height: 1.2,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.primary_color,
      appBar: PCustomAppBar(title: 'Touchpoint Details'),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: SingleChildScrollView(
          child: StreamBuilder<DetailsoftouchpointModel>(
            stream: getDetailstouchpointRXObj.dataFetcher,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              } else if (snapshot.hasError) {
                return Center(child: Text("Error: ${snapshot.error}"));
              } else if (!snapshot.hasData || snapshot.data!.data == null) {
                return Center(
                  child: Text("No data found"),
                );
              }
              final TouchPoints = snapshot.data;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  UIHelper.verticalSpace(20.h),
                  Center(
                    child: Container(
                      width: 48.w,
                      height: 48.w,
                      decoration: BoxDecoration(
                          border: Border.all(color: AppColor.cFFFFFF),
                          borderRadius: BorderRadius.circular(100.r)),
                      child: Image.asset(
                        AppImages.user_touchpoint_img,
                        width: 48.w,
                      ),
                    ),
                  ),
                  UIHelper.verticalSpace(12.h),
                  Center(
                    child: Text(
                      TouchPoints!.data!.touchPoint!.name!,
                      style: TextFontStyle.textStyle18urbanistsW500
                          .copyWith(color: AppColor.cCFD0D5),
                    ),
                  ),
                  UIHelper.verticalSpace(8.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        TouchPoints.data!.touchPoint!.phoneNumber!,
                        style: TextFontStyle.textStyleur16banistsW400
                            .copyWith(fontSize: 14.sp, color: AppColor.cCFD0D5),
                      ),
                      UIHelper.horizontalSpace(12.w),
                      Container(
                        height: 20.h,
                        width: 1.w,
                        color: AppColor.c2B2E35,
                      ),
                      UIHelper.horizontalSpace(12.w),
                      SvgPicture.asset(
                        TouchPoints.data!.touchPoint!.contactType! == 'business'
                            ? AppIcons.bagicon
                            : AppIcons.usericon,
                      ),
                      UIHelper.horizontalSpace(8.w),
                      Text(
                        TouchPoints!.data!.touchPoint!.contactType!,
                        style: TextFontStyle.textStyleur16banistsW400.copyWith(
                          fontSize: 14.sp,
                          color: AppColor.cCFD0D5,
                        ),
                      ),
                    ],
                  ),
                  UIHelper.verticalSpace(20.h),
                  Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 20.h),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4.r),
                      color: TouchPoints.data!.touchPoint!.color! == 'blue'
                          ? AppColor.c7ED321.withOpacity(0.10)
                          : TouchPoints.data!.touchPoint!.color! == 'read'
                              ? AppColor.cD0021B.withOpacity(0.10)
                              : AppColor.cFFC300.withOpacity(0.10),
                    ),
                    child: Row(
                      children: [
                        SvgPicture.asset(
                          AppIcons.red_clock,
                          color: TouchPoints.data!.touchPoint!.color! == 'blue'
                              ? AppColor.c7ED321
                              : TouchPoints.data!.touchPoint!.color! == 'read'
                                  ? AppColor.cD0021B
                                  : AppColor.cFFC300,
                        ),
                        UIHelper.horizontalSpace(6.w),
                        Text(
                          TouchPoints.data!.touchPoint!.dateline!,
                          style: TextFontStyle.textStyleur12c4A90E2banistsW400
                              .copyWith(
                            color: TouchPoints.data!.touchPoint!.color! ==
                                    'blue'
                                ? AppColor.c7ED321
                                : TouchPoints.data!.touchPoint!.color! == 'read'
                                    ? AppColor.cD0021B
                                    : AppColor.cFFC300,
                          ),
                        ),
                        Spacer(),
                        SvgPicture.asset(AppIcons.resend_icon),
                        UIHelper.horizontalSpace(4.w),
                        Text(
                            TouchPoints!.data!.touchPoint!.customDays != null
                              ? "${TouchPoints.data!.touchPoint!.frequency!} (${TouchPoints.data!.touchPoint!.customDays!} days)"
                              : "${TouchPoints.data!.touchPoint!.frequency!}",
                          style: TextFontStyle.textStyleur12banistsW400
                              .copyWith(color: AppColor.cCFD0D5),
                        ),
                      ],
                    ),
                  ),
                  UIHelper.verticalSpace(24.h),
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () { setState(() => TouchPointsmethod = 'call');
                        _launchCall().then((value) {
                          _showResetDialog(
                              TouchPoints!.data!.touchPoint!.name!,
                              TouchPointsmethod,
                              TouchPoints!.data!.touchPoint!.id!);
                        });
                        },
                        child: Container(
                          width: 104.w,
                          padding: EdgeInsets.symmetric(
                              horizontal: 12.w, vertical: 16.h),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(6.r),
                              border: Border.all(
                                color: TouchPointsmethod == 'call'
                                    ? AppColor.c4A90E2
                                    : AppColor.c2B2E35.withOpacity(0.4),
                              ),
                              color: AppColor.c1F222B),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                AppIcons.call_icon,
                              ),
                              UIHelper.verticalSpace(4.h),
                              Text(
                                'Call',
                                style: TextFontStyle
                                    .textStyleur12c4A90E2banistsW400
                                    .copyWith(
                                        fontSize: 14.sp,
                                        color: AppColor.cFFFFFF),
                              ),
                            ],
                          ),
                        ),
                      ),
                      UIHelper.horizontalSpace(12.w),
                      GestureDetector(
                        onTap: () { setState(() => TouchPointsmethod = 'text');
                           _launchText().then((value) {
                          _showResetDialog(
                              TouchPoints!.data!.touchPoint!.name!,
                              TouchPointsmethod,
                              TouchPoints!.data!.touchPoint!.id!);
                        });
                        
                        },
                        child: Container(
                          width: 104.w,
                          padding: EdgeInsets.symmetric(
                              horizontal: 12.w, vertical: 16.h),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(6.r),
                              border: Border.all(
                                color: TouchPointsmethod == 'text'
                                    ? AppColor.c4A90E2
                                    : AppColor.c2B2E35.withOpacity(0.4),
                              ),
                              color: AppColor.c1F222B),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                AppIcons.sms,
                              ),
                              UIHelper.verticalSpace(4.h),
                              Text(
                                'Text',
                                style: TextFontStyle
                                    .textStyleur12c4A90E2banistsW400
                                    .copyWith(
                                        fontSize: 14.sp,
                                        color: AppColor.cFFFFFF),
                              ),
                            ],
                          ),
                        ),
                      ),
                      UIHelper.horizontalSpace(12.w),
                      GestureDetector(
                        onTap: () 
                            {setState(() => TouchPointsmethod = 'meetup');
                            _showResetDialog(
                            TouchPoints!.data!.touchPoint!.name!,
                            TouchPointsmethod,
                            TouchPoints!.data!.touchPoint!.id!);
                            },
                        child: Container(
                          width: 104.w,
                          padding: EdgeInsets.symmetric(
                              horizontal: 12.w, vertical: 16.h),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(6.r),
                              border: Border.all(
                                color: TouchPointsmethod == 'meetup'
                                    ? AppColor.c4A90E2
                                    : AppColor.c2B2E35.withOpacity(0.4),
                              ),
                              color: AppColor.c1F222B),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                AppIcons.meetup,
                              ),
                              UIHelper.verticalSpace(4.h),
                              Text(
                                'Meetup',
                                style: TextFontStyle
                                    .textStyleur12c4A90E2banistsW400
                                    .copyWith(
                                        fontSize: 14.sp,
                                        color: AppColor.cFFFFFF),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  UIHelper.verticalSpace(24.h),
                  // CustomButton(
                  //   text: 'Complete Touchpoint',
                  //   backgroundColor: Color(0xFF4A90E2),
                  //   onPressed: () {
                  //     if (TouchPointsmethod == 'meetup') {
                  //       _showResetDialog(
                  //           TouchPoints!.data!.touchPoint!.name!,
                  //           TouchPointsmethod,
                  //           TouchPoints!.data!.touchPoint!.id!);
                  //     } else if (TouchPointsmethod == 'call') {
                  //       _launchCall().then((value) {
                  //         _showResetDialog(
                  //             TouchPoints!.data!.touchPoint!.name!,
                  //             TouchPointsmethod,
                  //             TouchPoints!.data!.touchPoint!.id!);
                  //       });
                  //     } else if (TouchPointsmethod == 'text') {
                  //       _launchText().then((value) {
                  //         _showResetDialog(
                  //             TouchPoints!.data!.touchPoint!.name!,
                  //             TouchPointsmethod,
                  //             TouchPoints!.data!.touchPoint!.id!);
                  //       });
                  //     }
                  //     // NavigationService.navigateToWithArgs(
                  //     //     Routes.touchpointProgressScreen, {
                  //     //   'id': TouchPoints!.data!.touchPoint!.id,
                  //     //   'username': TouchPoints!.data!.touchPoint!.name!,
                  //     //   'contact_method': TouchPointsmethod,
                  //     // });
                  //   },
                  //   style: TextFontStyle.textStyle18urbanistsW500,
                  // ),
                
                 UIHelper.verticalSpace(24.h),
                  Text(
                    'Touchpoint History',
                    style: TextFontStyle.textStyle20UrbanistW500,
                  ),
                  UIHelper.verticalSpace(16.h),
                  SizedBox(
                    height: 300.h,
                    child: ListView.separated(
                      itemBuilder: (context, index) {
                        final historyItem = TouchPoints!.data!.history![index];
                        final contactMethod =
                            historyItem.contactMethod as String?;
                        final day = historyItem.day as String?;

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                SvgPicture.asset(
                                  contactMethod == 'call'
                                      ? AppIcons.call_icon
                                      : contactMethod == 'text'
                                          ? AppIcons.chaticon
                                          : AppIcons.meetup,
                                ),
                                UIHelper.horizontalSpace(8.w),
                                Text(
                                  contactMethod ?? 'Unknown',
                                  style: TextFontStyle.textStyleur12banistsW400,
                                ),
                                Spacer(),
                                Text(
                                  day ?? 'Unknown',
                                  style: TextFontStyle.textStyleur12banistsW400
                                      .copyWith(color: AppColor.c6B7280),
                                ),
                              ],
                            ),
                            UIHelper.verticalSpace(8.h),
                            Text(
                              'Discussed upcoming project timeline and ad-hoc data',
                              style:
                                  TextFontStyle.textStyleur12banistsc6B7280W400,
                            ),
                          ],
                        );
                      },
                      separatorBuilder: (context, index) => Divider(
                        endIndent: 17.w,
                        indent: 17.w,
                        height: 1.h,
                        color: AppColor.cCFD0D5.withOpacity(0.8),
                      ),
                      itemCount: TouchPoints.data!.history!.length,
                    ),
                  ),
                  UIHelper.verticalSpace(16.h),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
