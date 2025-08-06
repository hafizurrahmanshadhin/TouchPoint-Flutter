import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:tbriggs/assets_helper/app_colors.dart';
import 'package:tbriggs/assets_helper/app_fonts.dart';
import 'package:tbriggs/assets_helper/app_icons.dart';
import 'package:tbriggs/features/home/model/TouchpointListModel.dart';
import 'package:tbriggs/features/home/widgets/add_touch_point_widget.dart';
import 'package:tbriggs/features/home/widgets/select_color.dart';
import 'package:tbriggs/helpers/all_routes.dart';
import 'package:tbriggs/helpers/navigation_service.dart';
import 'package:tbriggs/helpers/ui_helpers.dart';
import 'package:tbriggs/networks/api_acess.dart';
import 'package:url_launcher/url_launcher.dart';

class AllTouchpointList extends StatefulWidget {
  const AllTouchpointList({super.key});

  @override
  _AllTouchpointListState createState() => _AllTouchpointListState();
}

class _AllTouchpointListState extends State<AllTouchpointList> {
  void initState() {
    super.initState();
    getAllTouchpointlistRxObj.gethAllTuchPointData();
  }

  bool showContactAccessPopup = false;
  late int touchpointid;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.c191A1F,
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                child: StreamBuilder<TouchpointListModel>(
                    stream: getAllTouchpointlistRxObj.dataFetcher,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (snapshot.hasError) {
                        return Center(child: Text("Error: ${snapshot.error}"));
                      } else if (snapshot.data!.data!.length == 0) {
                        return AddtouchPointWidget();
                      }
                      final TouchPoints = snapshot.data!.data!;
                      return ListView.builder(
                        itemCount: TouchPoints.length,
                        itemBuilder: (context, index) {
                          final touchpoint = TouchPoints[index];
                          return GestureDetector(
                            onTap: () {
                              NavigationService.navigateToWithArgs(
                                  Routes.touchpointDetailsScreen,
                                  {"id": touchpoint.id});
                            },
                            child: Container(
                              margin: EdgeInsets.only(bottom: 12.h),
                              child: Slidable(
                                key: Key(touchpoint.id.toString()),
                                endActionPane: ActionPane(
                                  motion: const ScrollMotion(),
                                  extentRatio: 0.3,
                                  children: [
                                    SlidableAction(
                                      onPressed: (context) {
                                        setState(() {
                                          NavigationService.navigateToWithArgs(
                                              Routes.updateTouchPointScreen,
                                              {"id": touchpoint.id});
                                        });
                                      },
                                      backgroundColor: AppColor.c191A1F,
                                      foregroundColor: Colors.white,
                                      icon: Icons.edit,
                                      borderRadius: BorderRadius.circular(4),
                                      padding: EdgeInsets.zero,
                                    ),
                                    SlidableAction(
                                      onPressed: (context) {
                                        setState(() {
                                          showContactAccessPopup = true;
                                          touchpointid = touchpoint.id!;
                                        });
                                      },
                                      backgroundColor: AppColor.c1F222B,
                                      foregroundColor: Colors.red,
                                      icon: Icons.delete,
                                      borderRadius: BorderRadius.circular(4),
                                      padding: EdgeInsets.zero,
                                    ),
                                  ],
                                ),
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: AppColor.c1F222B,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 8),
                                  child: Column(
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            touchpoint.name!,
                                            style: TextFontStyle
                                                .textStyleur14banistsW500,
                                          ),
                                          Container(
                                            height: 12.h,
                                            width: 12.w,
                                            decoration: BoxDecoration(
                                              color:
                                                  selectColor(touchpoint.color),
                                              shape: BoxShape.circle,
                                            ),
                                          )
                                        ],
                                      ),
                                      UIHelper.verticalSpace(8.h),
                                      Divider(
                                        color: AppColor.c2B2E35,
                                        thickness: 1,
                                      ),
                                      UIHelper.verticalSpace(12.h),
                                      Row(
                                        children: [
                                          SvgPicture.asset(
                                            AppIcons.clock,
                                            height: 16.h,
                                          ),
                                          UIHelper.horizontalSpace(6.w),
                                          Text(
                                            touchpoint.dateline!,
                                            style: TextFontStyle
                                                .textStyleur12banistsW400
                                                .copyWith(
                                                    color: AppColor.cFFFFFF),
                                          ),
                                          Spacer(),
                                          InkWell(
                                            onTap: () {
                                              String TouchPointsmethod =
                                                  touchpoint.contactMethod!;
                                              if (TouchPointsmethod ==
                                                  'meetup') {
                                                _showResetDialog(
                                                    touchpoint.name!,
                                                    TouchPointsmethod,
                                                    touchpoint.id!);
                                              } else if (TouchPointsmethod ==
                                                  'call') {
                                                _launchCall(touchpoint.phoneNumber!).then((value) {
                                                  _showResetDialog(
                                                      touchpoint.name!,
                                                      TouchPointsmethod,
                                                      touchpoint.id!);
                                                });
                                              } else if (TouchPointsmethod ==
                                                  'text') {
                                                _launchText(touchpoint.phoneNumber!).then((value) {
                                                  _showResetDialog(
                                                      
                                                          touchpoint.name!,
                                                      TouchPointsmethod,
                                                      touchpoint.id!);
                                                });
                                              }
                                              // NavigationService.navigateToWithArgs(
                                              //     Routes.touchpointProgressScreen, {
                                              //   'id': TouchPoints!.data!.touchPoint!.id,
                                              //   'username': TouchPoints!.data!.touchPoint!.name!,
                                              //   'contact_method': TouchPointsmethod,
                                              // });
                                            },
                                            child: Row(
                                              children: [
                                                SvgPicture.asset(
                                                  AppIcons.chat,
                                                  height: 16.h,
                                                ),
                                                UIHelper.horizontalSpace(6.w),
                                                Text(
                                                  touchpoint.contactMethod!,
                                                  style: TextFontStyle
                                                      .textStyleur12banistsW400
                                                      .copyWith(
                                                          color:
                                                              AppColor.cFFFFFF),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    }),
              ),
            ],
          ),
          if (showContactAccessPopup) ...[
            // Blurry background
            BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
              child: Container(
                // ignore: deprecated_member_use
                color: Colors.black.withOpacity(0.1),
              ),
            ),
            // Centered popup with your desired positioning
            Center(
              child: _buildContactAccessPopup(touchpointid),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildContactAccessPopup(int id) {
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
            CircleAvatar(
              backgroundColor: AppColor.c232D3E,
              radius: 45.r,
              child: SvgPicture.asset(
                AppIcons.delete_red,
                height: 32.h,
              ),
            ),
            UIHelper.verticalSpace(32.h),
            Text(
              'Delete Touchpnt',
              style: TextFontStyle.textStyle24c4A90E2urbanistW600,
            ),
            UIHelper.verticalSpace(16.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 14.w),
              child: Text(
                'Are you sure? you want to delete Autumn Phillips',
                style: TextFontStyle.textStyleur16banistsW400,
                textAlign: TextAlign.center,
              ),
            ),
            UIHelper.verticalSpace(32.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 14.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Cancel button
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        showContactAccessPopup = false;
                      });
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(
                          vertical: 11.h,
                          horizontal:
                              26.w), // Adjust height for proper text alignment
                      alignment: Alignment.center,
                      child: Text(
                        "Cancel",
                        style: TextFontStyle.textStyle20UrbanistW500.copyWith(
                          fontSize: 20.sp,
                          color: AppColor.cFFFFFF,
                          height: 1.2, // Adjust the line height if needed
                        ),
                      ),
                    ),
                  ),
                  UIHelper.horizontalSpace(
                      16.w), // Space between the text and divider
                  // Vertical Divider
                  Container(
                    width: 1,
                    height: 40.h, // Adjust height to match the button height
                    color: Colors.black,
                  ),
                  UIHelper.horizontalSpace(
                      16.w), // Space between the divider and text
                  // Delete button
                  GestureDetector(
                    onTap: () async {
                      await deletetouchpointApiRxObj.DeletetouchpointApiRX(
                              id: id)
                          .then((value) {
                        Navigator.of(context).pop();
                        NavigationService.navigateToWithArgs(
                            Routes.bottomNavBar, {"pageNum": 0});
                      });
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(
                          vertical: 11.h, horizontal: 26.w),
                      alignment: Alignment.center,
                      child: Text(
                        "Delete",
                        style: TextFontStyle.textStyle20UrbanistW500.copyWith(
                          fontSize: 20.sp,
                          color: AppColor.cC81E1E,
                          height: 1.2, // Adjust the line height if needed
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
  }
  
  Future<void> _launchCall(String phoneNumber) async {
    final Uri uri = Uri(scheme: 'tel', path: phoneNumber);
    await launchUrl(uri);
  }

  Future<void> _launchText(String phoneNumber) async {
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

}
