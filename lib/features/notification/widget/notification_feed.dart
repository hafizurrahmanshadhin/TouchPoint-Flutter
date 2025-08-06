import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:tbriggs/assets_helper/app_colors.dart';
import 'package:tbriggs/assets_helper/app_fonts.dart';
import 'package:tbriggs/helpers/ui_helpers.dart';

class Notification_feed extends StatelessWidget {
  const Notification_feed({
    super.key,
    required this.notifications,
  });

  final List<Map<String, String>> notifications;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          UIHelper.verticalSpace(20.h),
          Text(
            "Today",
            style: TextFontStyle.textStyle20UrbanistW500
                .copyWith(fontSize: 16.sp),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: notifications.length,
              itemBuilder: (context, index) {
                var notification = notifications[index];
                return Container(
                  key: ValueKey(notification),
                  padding:
                      EdgeInsets.symmetric(horizontal: 8.w, vertical: 16.h),
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: AppColor.c2B2E35,
                        width: 1.0,
                      ),
                    ),
                  ),
                  child: Row(
                    children: [
                      SvgPicture.asset(
                        notification["icon"]!,
                        height: 32.h,
                        width: 32.w,
                      ),
                      SizedBox(width: 12.0),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              notification["title"]!,
                              style: TextFontStyle.textStyleur14banistsW500,
                            ),
                            UIHelper.verticalSpace(4.h),
                            Text(
                              notification["message"]!,
                              style: TextFontStyle.textStyleur16banistsW400
                                  .copyWith(
                                color: AppColor.c6B7280,
                                fontSize: 12.sp,
                              ),
                            ),
                          ],
                        ),
                      ),
                      UIHelper.horizontalSpace(4.h),
                      Text(
                        notification["time"]!,
                        style:
                            TextFontStyle.textStyleur16banistsW400.copyWith(
                          color: AppColor.c6B7280,
                          fontSize: 14.sp,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
