import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:tbriggs/assets_helper/app_colors.dart';
import 'package:tbriggs/assets_helper/app_fonts.dart';
import 'package:tbriggs/assets_helper/app_icons.dart';
import 'package:tbriggs/helpers/ui_helpers.dart';

class EmptyNotificationWidget extends StatelessWidget {
  const EmptyNotificationWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SvgPicture.asset(
            AppIcons.empty_notification,
            width: 58.w,
            height: 58.h,
          ),
          UIHelper.verticalSpace(20.h),
          Text(
            'No Notifications',
            style: TextFontStyle.textStyle20UrbanistW500.copyWith(
              color: AppColor.cFFFFFF,
              fontSize: 20.sp,
            ),
          ),
          UIHelper.verticalSpace(20.h),
          Text(
            "We’ll let you know when there will be something to ",
            style: TextFontStyle.textStyle24urbanistsW400.copyWith(
                color: AppColor.cFFFFFF, fontSize: 14.sp, height: 2.h),
          ),
          Text(
            "update you.",
            style: TextFontStyle.textStyle24urbanistsW400.copyWith(
                color: AppColor.cFFFFFF, fontSize: 14.sp, height: 2.h),
          )
        ],
      ),
    );
  }
}
