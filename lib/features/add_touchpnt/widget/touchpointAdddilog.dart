import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tbriggs/assets_helper/app_colors.dart';
import 'package:tbriggs/assets_helper/app_fonts.dart';
import 'package:tbriggs/common_widgets/custom_button.dart';
import 'package:tbriggs/helpers/all_routes.dart';
import 'package:tbriggs/helpers/navigation_service.dart';

class TouchpointAddedDialog extends StatelessWidget {
  final String contactName;
  final String contactNumber;
  final String Masage;

  const TouchpointAddedDialog({
    super.key,
    required this.contactName,
    required this.contactNumber,
    required this.Masage,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColor.c1F222B,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Container(
        padding: EdgeInsets.all(24.r),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Success icon
            CircleAvatar(
              radius: 40.r,
              // ignore: deprecated_member_use
              backgroundColor: AppColor.c4A90E2.withOpacity(.10),
              child: Center(
                child: Icon(
                  Icons.check_circle,
                  color: AppColor.c4A90E2,
                  size: 41.r,
                ),
              ),
            ),
            SizedBox(height: 24.h),

            // Title
            Text(
              'Touchpnt Added',
              style: TextStyle(
                color: AppColor.c4A90E2,
                fontSize: 24.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16.h),

            // Message
            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                style: TextStyle(
                  color: AppColor.cFFFFFF,
                  fontSize: 16.sp,
                ),
                children: [
                  TextSpan(text: 'Your touchpnt with '),
                  TextSpan(
                    text: contactName,
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  TextSpan(text: '\n'),
                  TextSpan(text: "was created successfully"),
                ],
              ),
            ),
            SizedBox(height: 32.h),

            // Button
            CustomButton(
              text: 'Back to Home',
              backgroundColor: AppColor.c4A90E2,
              onPressed: () {
                //
                Navigator.of(context).pop();
                NavigationService.navigateToWithArgs(
                    Routes.bottomNavBar, {"pageNum": 0});
              },
              style: TextFontStyle.textStyle18urbanistsW500,
            ),
          ],
        ),
      ),
    );
  }
}
