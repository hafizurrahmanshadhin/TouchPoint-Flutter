import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:tbriggs/assets_helper/app_colors.dart';
import 'package:tbriggs/assets_helper/app_fonts.dart';
import 'package:tbriggs/assets_helper/app_icons.dart';
import 'package:tbriggs/common_widgets/p_custom_app_bar.dart';
import 'package:tbriggs/constants/colorLog.dart';
import 'package:tbriggs/features/notification/model/notification_model.dart';
import 'package:tbriggs/features/notification/widget/empty_notification_widget.dart';
import 'package:tbriggs/networks/api_acess.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  void initState() {
    super.initState();
    getNotificationRxObj.getNotification();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PCustomAppBar(title: 'Notification', showBackIcon: true),
      backgroundColor: AppColor.primary_color,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: StreamBuilder<NotificationModel>(
          stream: getNotificationRxObj.dataFetcher,
          builder: (context, snapshot) {
            // Loading state
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            // Error state
            if (snapshot.hasError) {
              return Center(child: Text("Error loading notifications"));
            }

            // Empty state
            if (!snapshot.hasData ||
                snapshot.data!.data == null ||
                allNotificationsEmpty(snapshot.data!.data!)) {
              return const EmptyNotificationWidget();
            }

            // Success state - show notifications
            final data = snapshot.data!.data!;
            return ListView(
              children: [
                _buildSection("Today", data.today),
                _buildSection("Yesterday", data.yesterday),
                _buildSection("Earlier", data.earlier),
              ],
            );
          },
        ),
      ),
    );
  }

  bool allNotificationsEmpty(NotificationModelData data) {
    return (data.today?.isEmpty ?? true) &&
        (data.yesterday?.isEmpty ?? true) &&
        (data.earlier?.isEmpty ?? true);
  }

  Widget _buildSection(String title, List<dynamic>? notifications) {
    if (notifications == null || notifications.isEmpty) {
      return const SizedBox();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 20.h),
        Text(
          title,
          style:
              TextFontStyle.textStyle20UrbanistW500.copyWith(fontSize: 16.sp),
        ),
        SizedBox(height: 8.h),
        ...notifications.map((n) => _buildNotification(n)).toList(),
      ],
    );
  }

  Widget _buildNotification(dynamic notification) {
    final isMap = notification is Map;
    return Container(
      padding: EdgeInsets.symmetric(vertical: 16.h),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: AppColor.c2B2E35, width: 1.0),
        ),
      ),
      child: Row(
        children: [
          _getNotificationIcon(notification),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isMap
                      ? notification['title'] ?? ''
                      : notification.title ?? '',
                  style: TextFontStyle.textStyleur14banistsW500,
                ),
                SizedBox(height: 4.h),
                Text(
                  isMap
                      ? notification['message'] ?? ''
                      : notification.message ?? '',
                  style: TextFontStyle.textStyleur16banistsW400.copyWith(
                    color: AppColor.c6B7280,
                    fontSize: 12.sp,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 4.w),
          Text(
            isMap ? notification['time'] ?? '' : notification.time ?? '',
            style: TextFontStyle.textStyleur16banistsW400.copyWith(
              color: AppColor.c6B7280,
              fontSize: 14.sp,
            ),
          ),
        ],
      ),
    );
  }

  Widget _getNotificationIcon(dynamic notification) {
    final isMap = notification is Map;
    final type = isMap ? notification['type'] : notification.type;
    final title = (isMap
            ? notification['title']?.toString().toLowerCase()
            : notification.title?.toString().toLowerCase()) ??
        '';

    colorLog(title, color: "green");

    if (type == "badge_earned" || title.contains('reward')) {
      return SvgPicture.asset(
        AppIcons.y_trophy_bg,
        height: 32.h,
        width: 32.w,
      );
    } else if (type == "touch_point_added" || title.contains('touchpoint')) {
      return SvgPicture.asset(
        AppIcons.b_tick,
        height: 32.h,
        width: 32.w,
      );
    } else if (title.contains('due today')) {
      return SvgPicture.asset(
        AppIcons.green_tick,
        height: 32.h,
        width: 32.w,
      );
    } else if (title.contains('due in') || title.contains('scheduled')) {
      return SvgPicture.asset(
        AppIcons.y_clock_bg,
        height: 32.h,
        width: 32.w,
      );
    } else if (title.contains('overdue')) {
      return SvgPicture.asset(
        AppIcons.close_bg,
        height: 32.h,
        width: 32.w,
      );
    } else if (title.contains('completed')) {
      return SvgPicture.asset(
        AppIcons.b_tick,
        height: 32.h,
        width: 32.w,
      );
    } else {
      return SvgPicture.asset(
        AppIcons.b_tick,
        height: 32.h,
        width: 32.w,
      );
    }
  }
}
