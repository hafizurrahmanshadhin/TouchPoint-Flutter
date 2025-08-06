import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:tbriggs/assets_helper/app_colors.dart';
import 'package:tbriggs/assets_helper/app_fonts.dart';
import 'package:tbriggs/assets_helper/app_icons.dart';
import 'package:tbriggs/common_widgets/custom_button.dart';
import 'package:tbriggs/common_widgets/p_custom_app_bar.dart';
import 'package:tbriggs/constants/colorLog.dart';
import 'package:tbriggs/features/add_touchpnt/presentation/touchpointsummary_screen.dart';
import 'package:tbriggs/features/add_touchpnt/widget/customdate.dart';
import 'package:tbriggs/features/contact/presentation/contact_screen.dart';
import 'package:tbriggs/features/update_touch_point/model/touchpoint_summary_model.dart';
import 'package:tbriggs/helpers/all_routes.dart';
import 'package:tbriggs/helpers/navigation_service.dart';
import 'package:tbriggs/networks/api_acess.dart';

class UpdateTouchPointScreen extends StatefulWidget {
  final int id;

  final Contact? contactslist;
  UpdateTouchPointScreen({
    super.key,
    required this.id,
    this.contactslist,
  });

  @override
  State<UpdateTouchPointScreen> createState() => _UpdateTouchPointScreenState();
}

class _UpdateTouchPointScreenState extends State<UpdateTouchPointScreen> {
  bool _isInitialized = false;
  SummaryItem? summaryItem;
  String _userName = "";
  String? avatar_url = "";
  String _contactType = '';
  String _contactMethod = '';
  DateTime _startDate = DateTime.now();

  String _touchpointCadence = '';
  // ignore: unused_field
  String? _notes;
  int? customDays;

  Map<String, bool> cadenceOptions = {
    'daily': false,
    'weekly': false,
    'monthly': false,
  };
  @override
  void initState() {
    super.initState();

    getTouchpointSummaryRXObj.getTouchPointSummary(id: widget.id);
  }

  @override
  void dispose() {
    getTouchpointSummaryRXObj.clean(); // Clean up your stream controller
    super.dispose(); // Always call super.dispose() last
  }

  String formatTime24Hour(TimeOfDay time) {
    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  String formatTimeOfDay(TimeOfDay time) {
    String hour = time.hour.toString().padLeft(2, '0');
    String minute = time.minute.toString().padLeft(2, '0');
    return '$hour:$minute'; // Returns "HH:MM" (24-hour format)
  }

  TimeOfDay parseTimeOfDay(String timeString) {
    final parts = timeString.split(":");
    final hour = int.parse(parts[0]);
    final minute = int.parse(parts[1]);
    return TimeOfDay(hour: hour, minute: minute);
  }

  Future<void> _showCustomCadenceDialog(BuildContext context) async {
    await showDialog(
      context: context,
      builder: (context) => CustomCadenceDialog(
        initialCadence: _touchpointCadence,
        onSaved: (newCadence) {
          setState(() {
            cadenceOptions.updateAll((key, value) => false);
            if (newCadence == 'daily') {
              cadenceOptions['daily'] = true;
            } else if (newCadence == 'weekly') {
              cadenceOptions['weekly'] = true;
            } else if (newCadence == 'monthly') {
              cadenceOptions['monthly'] = true;
            }
            _touchpointCadence = newCadence;
          });
        },
      ),
    );
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _startDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
      builder: (context, child) {
        return Theme(
          data: ThemeData.dark().copyWith(
            primaryColor: AppColor.c1F222B,
            colorScheme: ColorScheme.dark(
              primary: AppColor.c4A90E2,
              onPrimary: AppColor.c1F222B,
              surface: AppColor.c1F222B,
              onSurface: AppColor.cFFFFFF,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != _startDate) {
      setState(() => _startDate = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PCustomAppBar(title: 'Edit Touchpnt', showBackIcon: true),
      backgroundColor: AppColor.c191A1F,
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.r),
        child: StreamBuilder<TouchPointSummaryModel>(
            stream: getTouchpointSummaryRXObj.dataFetcher,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircularProgressIndicator(
                        color: AppColor.c4A90E2,
                      ),
                      SizedBox(height: 16.h),
                      Text(
                        'Loading...',
                        style: TextStyle(
                          color: AppColor.cFFFFFF,
                          fontSize: 16.sp,
                        ),
                      ),
                    ],
                  ),
                );
              } else if (snapshot.hasError) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.error_outline,
                        color: AppColor.c4A90E2,
                        size: 48.r,
                      ),
                      SizedBox(height: 16.h),
                      Text(
                        'Error loading data',
                        style: TextStyle(
                          color: AppColor.cFFFFFF,
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        'Please try again later',
                        style: TextStyle(
                          color: AppColor.c7A7A7A,
                          fontSize: 14.sp,
                        ),
                      ),
                      SizedBox(height: 24.h),
                      CustomButton(
                        text: 'Retry',
                        backgroundColor: AppColor.c4A90E2,
                        onPressed: () {
                          getTouchpointSummaryRXObj.getTouchPointSummary(
                              id: widget.id);
                        },
                        style: TextFontStyle.textStyle18urbanistsW500,
                      ),
                    ],
                  ),
                );
              } else if (!snapshot.hasData || snapshot.data!.data == null) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.info_outline,
                        color: AppColor.c4A90E2,
                        size: 48.r,
                      ),
                      SizedBox(height: 16.h),
                      Text(
                        'No data available',
                        style: TextStyle(
                          color: AppColor.cFFFFFF,
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        'Please try again later',
                        style: TextStyle(
                          color: AppColor.c7A7A7A,
                          fontSize: 14.sp,
                        ),
                      ),
                    ],
                  ),
                );
              }
              final touchpoint = snapshot.data!.data!;
              if (!_isInitialized) {
                _userName = touchpoint.name!;
                _contactType = touchpoint.contactType!;
                _contactMethod = touchpoint.contactMethod!;
                _startDate = touchpoint.touchPointStartDate!;

                _notes = touchpoint.notes!;

                // Initialize cadence selection
                cadenceOptions.updateAll((key, value) => false);
                if (touchpoint.frequency == "daily") {
                  cadenceOptions['daily'] = true;
                } else if (touchpoint.frequency == "weekly") {
                  cadenceOptions['weekly'] = true;
                } else if (touchpoint.frequency == "monthly") {
                  cadenceOptions['monthly'] = true;
                }

                if (touchpoint.customDays != null) {
                  customDays = touchpoint.customDays;
                }

                // Custom ($days days)

                if (touchpoint.frequency!.contains("custom")) {
                  _touchpointCadence = "Custom $customDays days";
                } else {
                  _touchpointCadence = touchpoint.frequency!;
                }

                avatar_url = touchpoint.avatarUrl;

                _isInitialized = true;
              }

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Contact Section
                  Text(
                    'Contact',
                    style: TextFontStyle.textStyle20UrbanistW500.copyWith(
                      fontSize: 14.sp,
                      color: AppColor.cFFFFFF,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  ListTile(
                    title: Text(
                      _userName,
                      style: TextFontStyle.textStyle20UrbanistW500.copyWith(
                        fontSize: 14.sp,
                        color: AppColor.cFFFFFF,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    leading: SvgPicture.asset(AppIcons.Contacticon),
                    trailing: Icon(Icons.arrow_forward_ios_outlined,
                        color: AppColor.cFFFFFF),
                    tileColor: AppColor.c1F222B,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                  ),
                  SizedBox(height: 16.h),

                  // Contact Type Section
                  Text(
                    'Contact Type',
                    style: TextFontStyle.textStyle20UrbanistW500.copyWith(
                      fontSize: 14.sp,
                      color: AppColor.cFFFFFF,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () =>
                              setState(() => _contactType = 'personal'),
                          style: _getContactTypeStyle('personal'),
                          child: _buildContactTypeButtonContent(
                              AppIcons.usericon, 'personal'),
                        ),
                      ),
                      SizedBox(width: 16.w),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () =>
                              setState(() => _contactType = 'business'),
                          style: _getContactTypeStyle('business'),
                          child: _buildContactTypeButtonContent(
                              AppIcons.bagicon, 'business'),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16.h),

                  // Contact Method Section
                  Text(
                    'Contact Method',
                    style: TextFontStyle.textStyle20UrbanistW500.copyWith(
                      fontSize: 14.sp,
                      color: AppColor.cFFFFFF,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Row(
                    children: [
                      _buildContactMethodButton('call', AppIcons.call_icon),
                      SizedBox(width: 16.w),
                      _buildContactMethodButton('text', AppIcons.chaticon),
                      SizedBox(width: 16.w),
                      _buildContactMethodButton(
                          'meetup', AppIcons.grouousericon),
                    ],
                  ),
                  SizedBox(height: 16.h),

                  // Date and Time Section
                  Text(
                    'Touchpnt Start date',
                    style: TextFontStyle.textStyle20UrbanistW500.copyWith(
                      fontSize: 14.sp,
                      color: AppColor.cFFFFFF,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => _selectDate(context),
                          style: _getDefaultButtonStyle(),
                          child: _buildDateTimeButtonContent(
                            DateFormat('MMMM d, y').format(_startDate),
                            AppIcons.calendericon,
                          ),
                        ),
                      ),
                      SizedBox(width: 16.w),
                    ],
                  ),
                  SizedBox(height: 16.h),

                  // Cadence Section
                  Text(
                    'Touchpnt Cadence',
                    style: TextFontStyle.textStyle20UrbanistW500.copyWith(
                      fontSize: 14.sp,
                      color: AppColor.cFFFFFF,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Column(
                    children: cadenceOptions.entries
                        .map((entry) => _buildCadenceOption(entry))
                        .toList(),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => _showCustomCadenceDialog(context),
                          style: _getCustomCadenceButtonStyle(),
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16.w),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                // Text(
                                //   _touchpointCadence.contains('Custom')
                                //       ? _touchpointCadence
                                //       : touchpoint.customDays != null
                                //           ? 'Custom $customDays'
                                //           : "Custom",
                                //   style: TextStyle(
                                //     fontSize: 16.sp,
                                //     color: AppColor.cFFFFFF,
                                //   ),
                                // ),
                                Text(
                                  _touchpointCadence.contains('Custom')
                                      ? _touchpointCadence
                                      : 'Custom',
                                  style: TextStyle(
                                    fontSize: 16.sp,
                                    color: AppColor.cFFFFFF,
                                  ),
                                ),
                                Icon(
                                  Icons.arrow_forward_ios_outlined,
                                  color: AppColor.cFFFFFF,
                                  size: 16.r,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16.h),

                  // Notes Section
                  Text(
                    'Notes (Optional)',
                    style: TextFontStyle.textStyle20UrbanistW500.copyWith(
                      fontSize: 14.sp,
                      color: AppColor.cFFFFFF,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  TextField(
                    maxLines: 3,
                    style: TextStyle(
                      color: AppColor.cFFFFFF,
                      fontSize: 16.sp,
                    ),
                    decoration: InputDecoration(
                      hintText: touchpoint.notes ??
                          'Add any additional notes here...',
                      hintStyle: TextStyle(
                        color: AppColor.cFFFFFF,
                        fontSize: 16.sp,
                      ),
                      filled: true,
                      fillColor: AppColor.c1F222B,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.r),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: EdgeInsets.all(16.r),
                    ),
                    onChanged: (value) => setState(() => _notes = value),
                  ),
                  SizedBox(height: 24.h),

                  Padding(
                    padding: EdgeInsets.all(16.r),
                    child: Row(
                      children: [
                        Expanded(
                          child: CustomButton(
                            text: 'Cancel',
                            backgroundColor: Colors.transparent,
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
                              await upadateTouchPointRxObj.UpdatetouchPoint(
                                id: touchpoint.id!,
                                // avatar: touchpoint.avatarUrl!,
                                phone_number: touchpoint.phoneNumber!,
                                notes: _notes,
                                name: touchpoint.name!,
                                contact_method: _contactMethod,
                                contact_type: _contactType,
                                frequency: _touchpointCadence,
                                touch_point_start_date: _startDate.toString(),
                              ).then((Value) {
                                NavigationService.navigateToWithArgs(
                                  Routes.bottomNavBar,
                                  {
                                    "pageNum": 0,
                                  },
                                );
                              });
                            },
                            style: TextFontStyle.textStyle18urbanistsW500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            }),
      ),
    );
  }

  // Helper methods for building UI components
  ButtonStyle _getContactTypeStyle(String type) {
    return OutlinedButton.styleFrom(
      backgroundColor:
          _contactType == type ? AppColor.c4A90E2 : AppColor.c1F222B,
      side: BorderSide.none,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
      padding: EdgeInsets.symmetric(vertical: 16.h),
    );
  }

  Widget _buildContactTypeButtonContent(String iconPath, String text) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(iconPath),
          SizedBox(width: 5.w),
          Text(
            text,
            style: TextFontStyle.textStyle20UrbanistW500.copyWith(
              fontSize: 14.sp,
              color: AppColor.cFFFFFF,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactMethodButton(String method, String iconPath) {
    return Expanded(
      child: OutlinedButton(
        onPressed: () => setState(() => _contactMethod = method),
        style: OutlinedButton.styleFrom(
          backgroundColor:
              _contactMethod == method ? AppColor.c4A90E2 : AppColor.c1F222B,
          side: BorderSide.none,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
          padding: EdgeInsets.symmetric(vertical: 16.h),
        ),
        child: _buildContactTypeButtonContent(iconPath, method),
      ),
    );
  }

  ButtonStyle _getDefaultButtonStyle() {
    return OutlinedButton.styleFrom(
      backgroundColor: AppColor.c1F222B,
      side: BorderSide.none,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
      padding: EdgeInsets.symmetric(vertical: 16.h),
    );
  }

  Widget _buildDateTimeButtonContent(String text, String iconPath) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            text,
            style: TextFontStyle.textStyle20UrbanistW500.copyWith(
              fontSize: 14.sp,
              color: AppColor.cFFFFFF,
              fontWeight: FontWeight.w400,
            ),
          ),
          SvgPicture.asset(iconPath),
        ],
      ),
    );
  }

  Widget _buildCadenceOption(MapEntry<String, bool> entry) {
    final isSelected = entry.value;
    return Container(
      margin: EdgeInsets.only(bottom: 10.h),
      decoration: BoxDecoration(
        color: isSelected ? AppColor.c4A90E2 : AppColor.c1F222B,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w),
        title: Text(
          entry.key,
          style: TextFontStyle.textStyle20UrbanistW500.copyWith(
            fontSize: 14.sp,
            color: AppColor.cFFFFFF,
            fontWeight: FontWeight.w400,
          ),
        ),
        trailing: Container(
          width: 24.w,
          height: 24.h,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: isSelected ? AppColor.c4A90E2 : AppColor.cFFFFFF,
              width: 1.5.w,
            ),
            color: isSelected ? AppColor.cFFFFFF : Colors.transparent,
          ),
          child: isSelected
              ? Icon(Icons.check, size: 16.r, color: AppColor.c4A90E2)
              : null,
        ),
        onTap: () {
          setState(() {
            cadenceOptions.updateAll((key, value) => false);
            cadenceOptions[entry.key] = !entry.value;
            _touchpointCadence = entry.key;
          });
        },
      ),
    );
  }

  ButtonStyle _getCustomCadenceButtonStyle() {
    return OutlinedButton.styleFrom(
      backgroundColor: _touchpointCadence.contains('Custom') ||
              (!cadenceOptions['daily']! &&
                  !cadenceOptions['weekly']! &&
                  !cadenceOptions['monthly']!)
          ? AppColor.c4A90E2
          : AppColor.c1F222B,
      side: BorderSide.none,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
      padding: EdgeInsets.symmetric(vertical: 16.h),
    );
  }
}
