import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:path_provider/path_provider.dart';
import 'package:tbriggs/assets_helper/app_colors.dart';
import 'package:tbriggs/assets_helper/app_fonts.dart';
import 'package:tbriggs/assets_helper/app_icons.dart';
import 'package:tbriggs/common_widgets/custom_button.dart';
import 'package:tbriggs/features/add_touchpnt/model/addTouchpointResponseModel.dart';
import 'package:tbriggs/features/add_touchpnt/widget/touchpointAdddilog.dart';
import 'package:tbriggs/features/contact/presentation/contact_screen.dart';
import 'package:tbriggs/helpers/all_routes.dart';
import 'package:tbriggs/helpers/navigation_service.dart';
import 'package:tbriggs/networks/api_acess.dart';

class SummaryItem {
  final Contact? contact;
  final String ContactType;
  final String ContactMethod;
  final String TouchpointStartdate;
  final String TouchpointStarttime;
  final String TouchpointCadence;
  final String Note;
  SummaryItem(
      {this.contact,
      required this.ContactType,
      required this.ContactMethod,
      required this.TouchpointStartdate,
      required this.TouchpointStarttime,
      required this.TouchpointCadence,
      required this.Note});
}

class TouchpointSummaryScreen extends StatelessWidget {
  final SummaryItem summaryItem;

  const TouchpointSummaryScreen({
    Key? key,
    required this.summaryItem,
  }) : super(key: key);
  Future<void> _showCustomCadenceDialog(BuildContext context) async {
    await showDialog(
      context: context,
      builder: (context) => StreamBuilder(
        stream: addtouchRxobj.getFileData,
        builder: (context, snapshot) {
          if (snapshot.data != null) {
            AddTouchpointResponseModel TouchpointResponse = snapshot.data!;
            final data = TouchpointResponse.data!;
            return TouchpointAddedDialog(
              contactName: data.name ?? 'Unknown',
              contactNumber: data.phoneNumber ?? 'Unknown',
              Masage: snapshot.data.message ?? '',
            );
          } else {
            return SizedBox.shrink();
          }
        },
      ),
    ).then((Value) {
      // Navigate to home screen after dialog is dismissed

      NavigationService.navigateToWithArgs(Routes.bottomNavBar, {"pageNum": 0});
    });
  }

  @override
  Widget build(BuildContext context) {
    String getValueOrDefault(String? value) {
      return (value?.trim().isNotEmpty ?? false) ? value! : 'Unknown';
    }

    final Uint8List? imageBytes = summaryItem.contact?.image;

    Future<File> saveImage(Uint8List imageBytes) async {
      final docDir = await getApplicationDocumentsDirectory();
      final file = File(
        '${docDir.path}/image_${DateTime.now().millisecondsSinceEpoch}.png',
      );
      await file.writeAsBytes(imageBytes);
      return file;
    }

    Map newTouchpoint = {
      // "avatar": summaryItem.contact?.image,
      "name": getValueOrDefault(summaryItem.contact?.name),
      "phone_number": getValueOrDefault(summaryItem.contact?.phone),
      "contact_type": getValueOrDefault(summaryItem.ContactType).toLowerCase(),
      "contact_method":
          getValueOrDefault(summaryItem.ContactMethod).toLowerCase(),
      "touch_point_start_date":
          getValueOrDefault(summaryItem.TouchpointStartdate),
      "touch_point_start_time":
          getValueOrDefault(summaryItem.TouchpointStarttime),
      "frequency": getValueOrDefault(summaryItem.TouchpointCadence),
      "notes": getValueOrDefault(summaryItem.Note),
    };
    // Now, if image is not null, add it
    final filePath = imageBytes != null ? saveImage(imageBytes) : null;
    if (filePath != null) {
      newTouchpoint["avatar"] = filePath;
    }

    final summaryItems = [
      _SummaryItem('Contact', summaryItem.contact?.name ?? 'Unknown',
          AppIcons.Contacticon, false),
      _SummaryItem(
          'Contact Type',
          summaryItem.ContactType,
          summaryItem.ContactType == 'Business'
              ? AppIcons.bagicon
              : AppIcons.usericon,
          false),
      _SummaryItem(
          'Contact Method',
          summaryItem.ContactMethod,
          summaryItem.ContactMethod == 'Call'
              ? AppIcons.call_icon
              : summaryItem.ContactMethod == 'Text'
                  ? AppIcons.chaticon
                  : AppIcons.meetup,
          false),
      _SummaryItem('Touchpnt Start date', summaryItem.TouchpointStartdate,
          AppIcons.calendericon, false),
      _SummaryItem('Touchpnt Cadence', summaryItem.TouchpointCadence,
          AppIcons.timeicon, false),
      _SummaryItem('Note', summaryItem.Note, AppIcons.chaticon, true),
    ];

    return Scaffold(
      backgroundColor: AppColor.c1F222B,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_outlined),
          onPressed: () => Navigator.pop(context),
        ),
        elevation: 0,
        title: Text(
          'Touchpnt Summary',
          style: TextFontStyle.textStyle20UrbanistW500.copyWith(
            fontSize: 24.sp,
            color: AppColor.cFFFFFF,
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: AppColor.c1F222B,
        iconTheme: const IconThemeData(color: AppColor.cFFFFFF),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.all(16.r),
              itemCount: summaryItems.length,
              separatorBuilder: (context, index) => Divider(
                indent: 17.w,
                endIndent: 17.w,
                height: 1.h,
                // ignore: deprecated_member_use
                color: AppColor.cCFD0D5.withOpacity(0.8),
              ),
              itemBuilder: (context, index) {
                final item = summaryItems[index];
                return item.isNote
                    ? _buildSummaryItemWithNote(
                        item.title, item.value, item.iconPath)
                    : _buildSummaryItem(item.title, item.value, item.iconPath);
              },
            ),
          ),
          Padding(
            padding: EdgeInsets.all(16.r),
            child: Row(
              children: [
                Expanded(
                  child: CustomButton(
                    text: 'Edit',
                    backgroundColor: AppColor.c1F222B,
                    onPressed: () {
                      NavigationService.goBack;
                    },
                    style: TextFontStyle.textStyle18urbanistsW500,
                  ),
                ),
                SizedBox(width: 16.w),
                Expanded(
                  child: CustomButton(
                    text: 'Save',
                    backgroundColor: AppColor.c4A90E2,
                    onPressed: () async {
                      final success = await addtouchRxobj.Addtouch(
                        avatar: await filePath,
                        phone_number:
                            getValueOrDefault(summaryItem.contact?.phone),
                        notes: getValueOrDefault(summaryItem.Note),
                        name: getValueOrDefault(summaryItem.contact?.name),
                        contact_method:
                            getValueOrDefault(summaryItem.ContactMethod)
                                .toLowerCase(),
                        contact_type: getValueOrDefault(summaryItem.ContactType)
                            .toLowerCase(),
                        frequency:
                            getValueOrDefault(summaryItem.TouchpointCadence),
                        touch_point_start_date:
                            getValueOrDefault(DateTime.now().toString()),
                        touch_point_start_time:
                            getValueOrDefault(summaryItem.TouchpointStarttime),
                      );

                      if (success) {
                        _showCustomCadenceDialog(context);
                      } else {
                        // If the operation failed due to free plan limit, navigate to subscription screen
                        NavigationService.navigateTo(Routes.subscriptionScreen);
                      }
                    },
                    style: TextFontStyle.textStyle18urbanistsW500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryItem(String title, String value, String iconPath) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextFontStyle.textStyle20UrbanistW500.copyWith(
                    fontSize: 14.sp,
                    color: AppColor.c6B7280,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                SizedBox(height: 4.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      value,
                      style: TextFontStyle.textStyle20UrbanistW500.copyWith(
                        fontSize: 14.sp,
                        color: AppColor.cFFFFFF,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SvgPicture.asset(iconPath),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryItemWithNote(
      String title, String value, String iconPath) {
    return Container(
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: AppColor.c7A7A7A,
                    fontSize: 14.sp,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  value,
                  style: TextFontStyle.textStyle20UrbanistW500.copyWith(
                    fontSize: 14.sp,
                    color: AppColor.cFFFFFF,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryItem {
  final String title;
  final String value;
  final String iconPath;
  final bool isNote;

  _SummaryItem(this.title, this.value, this.iconPath, this.isNote);
}
