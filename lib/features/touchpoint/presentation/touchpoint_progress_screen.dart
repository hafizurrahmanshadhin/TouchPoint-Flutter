import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tbriggs/assets_helper/app_colors.dart';
import 'package:tbriggs/assets_helper/app_fonts.dart';
import 'package:tbriggs/assets_helper/app_images.dart';
import 'package:tbriggs/common_widgets/custom_button.dart';
import 'package:tbriggs/features/touchpoint/model/ResettouchpointModel.dart';
import 'package:tbriggs/helpers/all_routes.dart';
import 'package:tbriggs/helpers/navigation_service.dart';
import 'package:tbriggs/helpers/ui_helpers.dart';
import 'package:tbriggs/networks/api_acess.dart';

class TouchpointProgressScreen extends StatefulWidget {
  final int id;
  final String username;
  final String contact_method;
  const TouchpointProgressScreen(
      {super.key,
      required this.id,
      required this.username,
      required this.contact_method});

  @override
  State<TouchpointProgressScreen> createState() =>
      _TouchpointProgressScreenState();
}

class _TouchpointProgressScreenState extends State<TouchpointProgressScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    resettouchpointRxobj.ResetDetails(
        id: widget.id, contact_method: widget.contact_method);
  }

  String _getBadgeMessage(int completedCount) {
    const int trigger = 5; // Total touchpoints for Gold badge

    // Ensure completedCount is within valid range
    final count = completedCount.clamp(0, trigger);

    if (count <= 2) {
      // Bronze level: Need (3 - count) to reach Silver
      final needed = 3 - count;
      return '$needed more touchpoint${needed == 1 ? '' : 's'} until Silver Badge';
    } else if (count <= 4) {
      // Silver level: Need (5 - count) to reach Gold
      final needed = 5 - count;
      return '$needed more touchpoint${needed == 1 ? '' : 's'} until Gold Badge';
    } else {
      // Gold level: No more touchpoints needed
      return 'Gold Badge Achieved!';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.primary_color,
      body: StreamBuilder<ResettouchpointModel>(
          stream: resettouchpointRxobj.dataFetcher,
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
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Center(
                    child: Text(
                      'Touchpoint Completed!',
                      style: TextFontStyle.textStyle24c4A90E2urbanistW600
                          .copyWith(color: AppColor.cFFFFFF),
                    ),
                  ),
                  UIHelper.verticalSpace(4.h),
                  Center(
                    child: Text(
                      'You just contacted',
                      style: TextFontStyle.textStyleur12banistsW400
                          .copyWith(color: AppColor.c6B7280),
                    ),
                  ),
                  UIHelper.verticalSpace(4.h),
                  Center(
                    child: Text(
                      widget.username,
                      style: TextFontStyle.textStyleur14banistsW500
                          .copyWith(fontSize: 16.sp),
                    ),
                  ),
                  UIHelper.verticalSpace(40.h),
                  Center(
                    child: Image.asset(
                      TouchPoints!.data!.badge == 'bronze'
                          ? AppImages.bronze
                          : TouchPoints!.data!.badge == 'silver'
                              ? AppImages.silver
                              : AppImages.gold,
                      width: 44.w,
                    ),
                  ),
                  UIHelper.verticalSpace(9.h),
                  Center(
                    child: Text(
                      '${TouchPoints!.data!.badge!} badge earned!',
                      style: TextFontStyle.textStyle20UrbanistW500,
                    ),
                  ),
                  UIHelper.verticalSpace(20.h),
                  Center(
                    child: Text(
                      'Great job! You\'re staying connected\n like a pro!',
                      style: TextFontStyle.textStyleur16banistsW400,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  UIHelper.verticalSpace(62.h),
                  Row(
                    children: [
                      Spacer(),
                      Text(
                        '${TouchPoints!.data!.completedCount!}/${TouchPoints!.data!.targetCount!}',
                        style: TextFontStyle.textStyle24urbanistsW400
                            .copyWith(fontSize: 12.sp),
                      ),
                    ],
                  ),
                  UIHelper.verticalSpace(8.h),
                  // Image.asset(
                  //   AppImages.progress,
                  // ),
                  Container(
                    width: 300,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(48),
                      child: LinearProgressIndicator(
                        borderRadius: BorderRadius.circular(48),
                        value: (TouchPoints!.data!.completedCount!.toDouble() /
                                TouchPoints!.data!.targetCount!.toDouble())
                            .clamp(0.0, 1.0),
                        backgroundColor: Colors.grey[800],
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
                        minHeight: 10, // Set the height of the progress bar
                      ),
                    ),
                  ),
                  UIHelper.verticalSpace(8.h),
                  Center(
                    child: Text(
                      _getBadgeMessage(TouchPoints?.data?.completedCount ?? 0),
                      style: TextFontStyle.textStyleur12banistsW400
                          .copyWith(color: AppColor.cCFD0D5),
                    ),
                  ),
                  UIHelper.verticalSpace(120.h),
                  CustomButton(
                    text: 'Continue',
                    backgroundColor: Color(0xFF4A90E2),
                    onPressed: () {
                      NavigationService.navigateToWithArgs(
                          Routes.bottomNavBar, {"pageNum": 0});
                    },
                    style: TextFontStyle.textStyle18urbanistsW500,
                  ),
                ],
              ),
            );
          }),
    );
  }
}
