import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tbriggs/assets_helper/app_colors.dart';
import 'package:tbriggs/assets_helper/app_fonts.dart';

class CustomCadenceDialog extends StatefulWidget {
  final Function(String) onSaved;
  final String initialCadence;

  const CustomCadenceDialog({
    super.key,
    required this.onSaved,
    required this.initialCadence,
  });

  @override
  State<CustomCadenceDialog> createState() => _CustomCadenceDialogState();
}

class _CustomCadenceDialogState extends State<CustomCadenceDialog> {
  late int _customDays;
  late TextEditingController _controller;
  late String _initialCadence;

  @override
  void initState() {
    super.initState();
    _initialCadence = widget.initialCadence;

    // Parse initial cadence to get days
    if (_initialCadence.contains('Custom')) {
      _customDays =
          int.tryParse(_initialCadence.replaceAll(RegExp(r'[^0-9]'), '')) ?? 20;
    } else if (_initialCadence == 'daily') {
      _customDays = 1;
    } else if (_initialCadence == 'weekly') {
      _customDays = 7;
    } else if (_initialCadence == 'monthly') {
      _customDays = 30;
    } else {
      _customDays = 20;
    }

    _controller = TextEditingController(text: _customDays.toString());
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _incrementDays() {
    setState(() {
      _customDays = (_customDays + 1).clamp(1, 365);
      _updateController();
    });
  }

  void _decrementDays() {
    setState(() {
      _customDays = (_customDays - 1).clamp(1, 365);
      _updateController();
    });
  }

  void _updateController() {
    _controller.text = _customDays.toString();
    _controller.selection = TextSelection.fromPosition(
      TextPosition(offset: _controller.text.length),
    );
  }

  String _getCadenceType(int days) {
    if (days == 1) return 'daily'; // Note: lowercase to match your keys
    if (days == 7) return 'weekly';
    if (days == 30) return 'monthly';
    return 'Custom ($days days)';
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColor.c1F222B,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Padding(
        padding: EdgeInsets.all(16.r),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Set Custom Cadence',
              style: TextFontStyle.textStyle20UrbanistW500.copyWith(
                fontSize: 14.sp,
                color: AppColor.cFFFFFF,
                fontWeight: FontWeight.w400,
              ),
            ),
            SizedBox(height: 16.h),
            Container(
              decoration: BoxDecoration(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(8.r),
                border: Border.all(color: AppColor.c2B2E35),
              ),
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IntrinsicWidth(
                    child: TextField(
                      textAlign: TextAlign.justify,
                      controller: _controller,
                      keyboardType: TextInputType.number,
                      style: TextStyle(
                        color: AppColor.cFFFFFF,
                        fontSize: 16.sp,
                      ),
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintStyle: TextStyle(
                          color: AppColor.c7A7A7A,
                          fontSize: 16.sp,
                        ),
                      ),
                      onChanged: (value) {
                        if (value.isNotEmpty) {
                          setState(() {
                            _customDays =
                                (int.tryParse(value) ?? 1).clamp(1, 365);
                          });
                        }
                      },
                    ),
                  ),
                  Text(
                    _customDays == 1 ? 'day' : 'days',
                    style: TextFontStyle.textStyle20UrbanistW500.copyWith(
                      fontSize: 14.sp,
                      color: AppColor.cFFFFFF,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Spacer(),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      GestureDetector(
                        onTap: _incrementDays,
                        child: Icon(
                          Icons.arrow_drop_up,
                          size: 24.r,
                          color: AppColor.cFFFFFF,
                        ),
                      ),
                      GestureDetector(
                        onTap: _decrementDays,
                        child: Icon(
                          Icons.arrow_drop_down,
                          size: 24.r,
                          color: AppColor.cFFFFFF,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 24.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: TextButton.styleFrom(
                    foregroundColor: AppColor.c7A7A7A,
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 8.h,
                    ),
                  ),
                  child: Text(
                    'Cancel',
                    style: TextStyle(
                      fontSize: 16.sp,
                    ),
                  ),
                ),
                SizedBox(width: 16.w),
                ElevatedButton(
                  onPressed: () {
                    widget.onSaved(_getCadenceType(_customDays));
                    Navigator.of(context).pop();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.c4A90E2,
                    foregroundColor: AppColor.cFFFFFF,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 8.h,
                    ),
                  ),
                  child: Text(
                    'OK',
                    style: TextStyle(
                      fontSize: 16.sp,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
