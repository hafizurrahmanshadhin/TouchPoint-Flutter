import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:tbriggs/assets_helper/app_fonts.dart';
import 'package:tbriggs/assets_helper/app_icons.dart';
import 'package:tbriggs/helpers/all_routes.dart';
import 'package:tbriggs/helpers/navigation_service.dart';
import 'package:tbriggs/helpers/ui_helpers.dart';

class AddtouchPointWidget extends StatelessWidget {
  const AddtouchPointWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            GestureDetector(
                onTap: () {
                  NavigationService.navigateTo(Routes.addTouchpntScreen);
                },
                child: SvgPicture.asset(AppIcons.plus_blue, height: 36.h)),
            UIHelper.horizontalSpace(12.w),
            Expanded(
                child: Text('Tap plus to create a new Touchpnt ',
                    style: TextFontStyle.textStyleur12banistsW400
                        .copyWith(fontSize: 16.sp))),
          ],
        ),
        Divider(
          color: Color(0xFF2B2E35),
          thickness: 1,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Add your Touchpnt',
              style: TextFontStyle.textStyleur12banistsW400
                  .copyWith(color: Color(0xFF6B7280)),
            ),
            Text(
              DateFormat('EEE dd MMM yyyy').format(DateTime.now()),
              style: TextFontStyle.textStyleur12banistsW400
                  .copyWith(color: Color(0xFF6B7280)),
            ),
          ],
        ),
      ],
    );
  }
}
