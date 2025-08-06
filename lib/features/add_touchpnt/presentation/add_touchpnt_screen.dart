import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:tbriggs/assets_helper/app_colors.dart';
import 'package:tbriggs/assets_helper/app_fonts.dart';
import 'package:tbriggs/assets_helper/app_icons.dart';
import 'package:tbriggs/common_widgets/custom_button.dart';
import 'package:tbriggs/common_widgets/p_custom_app_bar.dart';
import 'package:tbriggs/constants/app_constants.dart';
import 'package:tbriggs/features/add_touchpnt/presentation/touchpointsummary_screen.dart';
import 'package:tbriggs/features/add_touchpnt/widget/customdate.dart';
import 'package:tbriggs/features/contact/presentation/contact_screen.dart';
import 'package:tbriggs/helpers/all_routes.dart';
import 'package:tbriggs/helpers/di.dart';
import 'package:tbriggs/helpers/navigation_service.dart';
import 'package:tbriggs/helpers/toast.dart';

class AddTouchpntScreen extends StatefulWidget {
  final Contact? contactslist;
  AddTouchpntScreen({Key? key, this.contactslist}) : super(key: key);

  @override
  State<AddTouchpntScreen> createState() => _AddTouchpntScreenState();
}

class _AddTouchpntScreenState extends State<AddTouchpntScreen> {
  SummaryItem? summaryItem;
  String? _selectedContact;
  String? _selectedContactSubtitle;
  String _contactType = '';
  String _contactMethod = '';
  DateTime _startDate = DateTime.now();

  // DateTime _startDate = DateTime(2023, 10, 30);
  TimeOfDay _startTime = TimeOfDay.now();
  String _touchpointCadence = 'daily';
  // ignore: unused_field
  String? _notes;
  Map<String, bool> cadenceOptions = {
    'daily': false,
    'weekly': false,
    'monthly': false,
  };
  @override
  void initState() {
    super.initState();
    // Initialize _selectedContact in initState to avoid accessing widget directly
    _selectedContact = widget.contactslist?.name;
    _selectedContactSubtitle = widget.contactslist?.phone;
    print("image");
    print(widget.contactslist?.image);
    print("image");
    // Initialize _startTime to avoid late initialization error
  }

  String formatTime24Hour(TimeOfDay time) {
    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  bool _addsamary() {
    // Validation checks
    if (widget.contactslist == null ||
        widget.contactslist!.name == null ||
        widget.contactslist!.name!.isEmpty) {
      ToastUtil.showShortToast('Please Add a contact With Name');
      return false;
    }

    if (_contactType.isEmpty) {
      ToastUtil.showShortToast('Please select a contact type');

      return false;
    }

    if (_contactMethod.isEmpty) {
      ToastUtil.showShortToast('Please select a contact method');
      return false;
    }

    if (_touchpointCadence.isEmpty) {
      ToastUtil.showShortToast('Please select a touchpnt cadence');

      return false;
    }

    // If all validations pass, create the SummaryItem
    setState(() {
      summaryItem = SummaryItem(
        TouchpointStarttime: formatTime24Hour(_startTime),
        contact: widget.contactslist,
        ContactMethod: _contactMethod,
        ContactType: _contactType,
        Note: _notes ?? '',
        TouchpointCadence: _touchpointCadence,
        TouchpointStartdate: DateFormat('MMMM d, y').format(_startDate),
      );
    });
    return true;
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
      firstDate: _startDate,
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

  Future<void> _showCupertinoTimePicker(BuildContext context) async {
    TimeOfDay selectedTime = _startTime;

    await showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          insetPadding: EdgeInsets.all(20),
          backgroundColor: Colors.transparent,
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColor.c191A1F,
              borderRadius: BorderRadius.circular(14.r),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header
                Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                  decoration: BoxDecoration(
                    color: AppColor.c1F222B,
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(14.r)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: Text(
                          'Cancel',
                          style: TextStyle(
                            color: AppColor.c7A7A7A,
                            fontSize: 16.sp,
                          ),
                        ),
                      ),
                      Text(
                        'Set Time',
                        style: TextStyle(
                          color: AppColor.cFFFFFF,
                          fontSize: 18.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          setState(() => _startTime = selectedTime);
                          Navigator.of(context).pop();
                        },
                        child: Text(
                          'Done',
                          style: TextStyle(
                            color: AppColor.c4A90E2,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Divider(height: 1, color: AppColor.c2B2E35),
                // Time Picker
                SizedBox(
                  height: 200.h, // Adjust height as needed
                  child: CupertinoTheme(
                      data: CupertinoThemeData(
                        brightness: Brightness.dark,
                        textTheme: CupertinoTextThemeData(
                          pickerTextStyle: TextStyle(
                            color: AppColor.cFFFFFF,
                            fontSize: 21.sp,
                          ),
                        ),
                      ),
                      child: CupertinoDatePicker(
                        mode: CupertinoDatePickerMode.time,
                        initialDateTime: DateTime(
                          DateTime.now().year,
                          DateTime.now().month,
                          DateTime.now().day,
                          _startTime.hour,
                          _startTime.minute,
                        ),
                        minimumDate: DateTime
                            .now(), // This ensures only current or future times can be selected
                        onDateTimeChanged: (DateTime newDateTime) {
                          final now = DateTime.now();
                          // Ensure the selected time is not in the past
                          if (newDateTime.isAfter(now)) {
                            selectedTime = TimeOfDay.fromDateTime(newDateTime);
                          } else {
                            // If past time is selected, default to current time
                            selectedTime = TimeOfDay.fromDateTime(now);
                          }
                        },
                        use24hFormat: true,
                        minuteInterval: 1,
                      )),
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
      appBar: PCustomAppBar(title: 'Add Touchpnt', showBackIcon: true),
      backgroundColor: AppColor.c191A1F,
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.r),
        child: Column(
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
                _selectedContact ?? 'Select Contact',
                style: TextFontStyle.textStyle20UrbanistW500.copyWith(
                  fontSize: 14.sp,
                  color: AppColor.cFFFFFF,
                  fontWeight: FontWeight.w400,
                ),
              ),
              subtitle: Text(
                _selectedContactSubtitle ?? '',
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
              onTap: () {
                appData.write(KKIsContactFromEdit, false);
                NavigationService.navigateTo(Routes.contactScreen);
              },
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
                    onPressed: () => setState(() => _contactType = 'Personal'),
                    style: _getContactTypeStyle('Personal'),
                    child: _buildContactTypeButtonContent(
                        AppIcons.usericon, 'Personal'),
                  ),
                ),
                SizedBox(width: 16.w),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => setState(() => _contactType = 'Business'),
                    style: _getContactTypeStyle('Business'),
                    child: _buildContactTypeButtonContent(
                        AppIcons.bagicon, 'Business'),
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
                _buildContactMethodButton('Call', AppIcons.call_icon),
                SizedBox(width: 16.w),
                _buildContactMethodButton('Text', AppIcons.chaticon),
                SizedBox(width: 16.w),
                _buildContactMethodButton('Meetup', AppIcons.grouousericon),
              ],
            ),
            SizedBox(height: 16.h),

            // Date and Time Section
            // Text(
            //   'Touchpnt Start date',
            //   style: TextFontStyle.textStyle20UrbanistW500.copyWith(
            //     fontSize: 14.sp,
            //     color: AppColor.cFFFFFF,
            //     fontWeight: FontWeight.w400,
            //   ),
            // ),
            // SizedBox(height: 8.h),
            // Row(
            //   children: [
            //     Expanded(
            //       child: OutlinedButton(
            //         onPressed: () => _selectDate(context),
            //         style: _getDefaultButtonStyle(),
            //         child: _buildDateTimeButtonContent(
            //           DateFormat('MMMM d, y').format(_startDate),
            //           AppIcons.calendericon,
            //         ),
            //       ),
            //     ),

            //     // Expanded(
            //     //   child: OutlinedButton(
            //     //     onPressed: () => _showCupertinoTimePicker(context),
            //     //     style: _getDefaultButtonStyle(),
            //     //     child: _buildDateTimeButtonContent(
            //     //       _startTime.format(context),
            //     //       AppIcons.timeicon,
            //     //     ),
            //     //   ),
            //     // ),
            //   ],
            // ),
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
                hintText: 'Add any additional notes here...',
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

            // Submit Button
            CustomButton(
              text: 'Add Touchpnt',
              backgroundColor: AppColor.c4A90E2,
              onPressed: () {
                if (_addsamary()) {
                  appData.write(KKIsfromEdit, false);
                  NavigationService.navigateToWithArgs(
                    Routes.touchpointSummaryScreen,
                    {"summaryItem": summaryItem},
                  );
                }
              },
              style: TextFontStyle.textStyle18urbanistsW500,
            ),
          ],
        ),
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
      backgroundColor: _touchpointCadence.contains('custom') ||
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
