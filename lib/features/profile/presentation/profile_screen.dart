import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:tbriggs/assets_helper/app_colors.dart';
import 'package:tbriggs/assets_helper/app_fonts.dart';
import 'package:tbriggs/assets_helper/app_icons.dart';
import 'package:tbriggs/assets_helper/app_images.dart';
import 'package:tbriggs/features/profile/model/ActivitychartModeldart';
import 'package:tbriggs/features/profile/model/profileModel.dart';
import 'package:tbriggs/features/profile/widget/chartwidget.dart';
import 'package:tbriggs/helpers/all_routes.dart';
import 'package:tbriggs/helpers/navigation_service.dart';
import 'package:tbriggs/helpers/ui_helpers.dart';
import 'package:tbriggs/networks/api_acess.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    getProfileRxObj.getProfile();
    activitytouchpointchartRxObj.Getchart();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.primary_color,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
        //centerTitle: true,
        title: Text(
          'Profile',
          style: TextStyle(color: Colors.white),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 24.0.w),
            child: GestureDetector(
                onTap: () {
                  NavigationService.navigateTo(Routes.settingsScreen);
                },
                child: SvgPicture.asset(AppIcons.settings_icon)),
          )
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(24.w),
        child: SingleChildScrollView(
          child: StreamBuilder<Profilemodel>(
              stream: getProfileRxObj.dataFetcher,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(
                    child: Text("Something went wrong"),
                  );
                } else if (!snapshot.hasData || snapshot.data!.data == null) {
                  return const Center(
                    child: Text("No data found"),
                  );
                }
                final profile = snapshot.data!.data!;
                return Column(
                  children: [
                    GestureDetector(
                      onTap: () {
                        NavigationService.navigateTo(Routes.subscriptionScreen);
                      },
                      child: Card(
                        elevation: 0,
                        color: AppColor.c1F222B,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15.r)),
                        child: Padding(
                          padding: EdgeInsets.all(12.h),
                          child: Row(
                            spacing: 12.h,
                            children: [
                              CircleAvatar(
                                backgroundColor: AppColor.c4A90E2,
                                child: SvgPicture.asset(AppIcons.crown),
                              ),
                              Flexible(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Upgrade Plan Now!',
                                      style: TextFontStyle
                                          .textStyle20UrbanistW500
                                          .copyWith(
                                        fontSize: 20.sp,
                                        color: AppColor.cFFFFFF,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    SizedBox(height: 8.h),
                                    Text(
                                      'Upgrade to Pro Plan for exclusive features!',
                                      style: TextFontStyle
                                          .textStyle20UrbanistW500
                                          .copyWith(
                                        fontSize: 14.sp,
                                        color: AppColor.c6B7280,
                                        fontWeight: FontWeight.w400,
                                      ),
                                      textAlign: TextAlign.start,
                                    ),
                                    SizedBox(height: 16.h),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(
                              50.0.r), // Adjust this based on the image size
                          clipBehavior: Clip.hardEdge,
                          child: Image.network(
                            profile.avatarUrl!,
                            width: 80.w, // Ensure width and height are the same
                            height: 80.w,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Positioned(
                          bottom: -15,
                          left: 40,
                          child: CircleAvatar(
                              radius: 20.r,
                              backgroundColor: AppColor.primary_color,
                              child: getBadgeIcon(profile.badge!)),
                        ),
                      ],
                    ),
                    UIHelper.verticalSpace(20.h),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          profile.name ?? "",
                          style: TextFontStyle.textStyle20UrbanistW500.copyWith(
                            fontSize: 14.sp,
                            color: AppColor.cFFFFFF,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        Text(
                          profile.email ?? '',
                          style: TextFontStyle.textStyle20UrbanistW500.copyWith(
                            fontSize: 12.sp,
                            color: AppColor.cCFD0D5,
                            fontWeight: FontWeight.w400,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 16.h),
                      ],
                    ),
                    Row(
                      children: [
                        Flexible(
                          child: GestureDetector(
                            onTap: () {
                              NavigationService.navigateTo(
                                  Routes.upcomingTouchpointScreen);
                            },
                            child: Card(
                              elevation: 0,
                              color: AppColor.c1F222B,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15.r)),
                              child: Padding(
                                padding: EdgeInsets.all(12.h),
                                child: Row(
                                  spacing: 12.h,
                                  children: [
                                    Flexible(
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Text(
                                            profile.upcomingTouchPoint
                                                .toString(),
                                            style: TextFontStyle
                                                .textStyle20UrbanistW500
                                                .copyWith(
                                              fontSize: 16.sp,
                                              color: AppColor.c4A90E2,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                          SizedBox(height: 8.h),
                                          Text(
                                            'Upcoming Touchpoint',
                                            style: TextFontStyle
                                                .textStyle20UrbanistW500
                                                .copyWith(
                                              fontSize: 14.sp,
                                              color: AppColor.c6B7280,
                                              fontWeight: FontWeight.w400,
                                            ),
                                            textAlign: TextAlign.center,
                                          ),
                                          SizedBox(height: 16.h),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        Flexible(
                          child: GestureDetector(
                            onTap: () {
                              NavigationService.navigateToWithArgs(
                                  Routes.bottomNavBar, {"pageNum": 3});
                            },
                            child: Card(
                              elevation: 0,
                              color: AppColor.c1F222B,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15.r)),
                              child: Padding(
                                padding: EdgeInsets.all(12.h),
                                child: Row(
                                  spacing: 12.h,
                                  children: [
                                    Flexible(
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Text(
                                            profile.completedTouchPoint
                                                .toString(),
                                            style: TextFontStyle
                                                .textStyle20UrbanistW500
                                                .copyWith(
                                              fontSize: 16.sp,
                                              color: AppColor.c4A90E2,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                          SizedBox(height: 8.h),
                                          Text(
                                            'Completed Touchpoint',
                                            style: TextFontStyle
                                                .textStyle20UrbanistW500
                                                .copyWith(
                                              fontSize: 14.sp,
                                              color: AppColor.c6B7280,
                                              fontWeight: FontWeight.w400,
                                            ),
                                            textAlign: TextAlign.center,
                                          ),
                                          SizedBox(height: 16.h),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                    UIHelper.verticalSpace(16.h),
                    StreamBuilder<ActivitychartModel>(
                      stream: activitytouchpointchartRxObj.dataFetcher,
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return const Center(
                              child: CircularProgressIndicator());
                        } else if (snapshot.hasError) {
                          return Text('Error loading data');
                        } else if (!snapshot.hasData ||
                            snapshot.data!.data == null ||
                            snapshot.data!.data!.isEmpty) {
                          return const Text('No chart data available');
                        }
                        return BarChartSample4(chartData: snapshot.data);
                      },
                    ),
                    // Image.asset(AppImages.chart)
                  ],
                );
              }),
        ),
      ),
    );
  }
}

Widget getBadgeIcon(String badgeLevel, {double? width, double? height}) {
  String imageAsset;

  switch (badgeLevel.toLowerCase()) {
    case 'gold':
      imageAsset = AppImages.gold;
      break;
    case 'silver':
      imageAsset = AppImages.silver;
      break;
    case 'bronze':
    default:
      imageAsset = AppImages.bronze;
  }

  return Image.asset(
    imageAsset,
    width: width ?? 32.w,
    height: height ?? 32.h,
    fit: BoxFit.scaleDown,
  );
}
