import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:intl/intl.dart';
import 'package:tbriggs/assets_helper/app_colors.dart';
import 'package:tbriggs/assets_helper/app_fonts.dart';
import 'package:tbriggs/assets_helper/app_icons.dart';
import 'package:tbriggs/common_widgets/p_custom_app_bar.dart';
import 'package:tbriggs/features/touchpoint/model/upcoming_touchpoint_Model.dart';
import 'package:tbriggs/helpers/all_routes.dart';
import 'package:tbriggs/helpers/navigation_service.dart';
import 'package:tbriggs/helpers/ui_helpers.dart';
import 'package:tbriggs/networks/api_acess.dart';

class UpcomingTouchpointScreen extends StatefulWidget {
  const UpcomingTouchpointScreen({super.key});

  @override
  State<UpcomingTouchpointScreen> createState() =>
      _UpcomingTouchpointScreenState();
}

class _UpcomingTouchpointScreenState extends State<UpcomingTouchpointScreen> {
  @override
  void initState() {
    super.initState();
    getUpcomingTouhpointRxObj.getUpcomingTouchPoint();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.primary_color,
      appBar: PCustomAppBar(title: "Upcoming Touchpoint", showBackIcon: false),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: StreamBuilder<UpcomingTouchpointmodel>(
            stream: getUpcomingTouhpointRxObj.dataFetcher,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              } else if (snapshot.hasError) {
                return Center(child: Text("Something went wrong"));
              } else if (!snapshot.hasData || snapshot.data!.data == null) {
                return const Center(
                    child: Text(
                  "No data found",
                  style: TextStyle(color: Colors.white),
                ));
              }
              final TouchPoints = snapshot.data!.data!;
              return ListView.builder(
                itemCount: TouchPoints.length,
                itemBuilder: (context, index) {
                  final touchpoint = TouchPoints[index];
                  return Padding(
                    key: ValueKey(index),
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Slidable(
                      key: Key(touchpoint.id.toString() + index.toString()),
                      endActionPane: ActionPane(
                        motion: const ScrollMotion(),
                        extentRatio: 0.3,
                        children: [
                          SlidableAction(
                            onPressed: (context) {
                              NavigationService.navigateToWithArgs(
                                  Routes.updateTouchPointScreen,
                                  {"id": touchpoint.id});
                            },
                            backgroundColor: AppColor.c191A1F,
                            foregroundColor: Colors.white,
                            icon: Icons.refresh,
                            borderRadius: BorderRadius.circular(4),
                            padding: EdgeInsets.zero,
                          ),
                          SlidableAction(
                            onPressed: (context) async {
                              deletetouchpointApiRxObj.DeletetouchpointApiRX(
                                      id: touchpoint.id!)
                                  .then(
                                (success) {
                                  if (success) {
                                    NavigationService.navigateToWithArgs(
                                        Routes.bottomNavBar, {"pageNum": 3});
                                  }
                                },
                              );
                            },
                            backgroundColor: AppColor.c1F222B,
                            foregroundColor: Colors.red,
                            icon: Icons.delete,
                            borderRadius: BorderRadius.circular(4),
                            padding: EdgeInsets.zero,
                          ),
                        ],
                      ),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              touchpoint.name ?? '',
                              style: TextFontStyle.textStyleur14banistsW500
                                  .copyWith(
                                color: AppColor.cCFD0D5,
                              ),
                            ),
                            UIHelper.verticalSpace(8.h),
                            Row(
                              children: [
                                if (touchpoint.contactMethod == "call")
                                  SvgPicture.asset(AppIcons.call_icon),
                                if (touchpoint.contactMethod == "text")
                                  SvgPicture.asset(AppIcons.sms),
                                if (touchpoint.contactMethod == "meetup")
                                  SvgPicture.asset(AppIcons.meetup),
                                UIHelper.horizontalSpace(8.w),
                                Text(
                                  touchpoint.contactMethod ?? "",
                                  style: TextFontStyle.textStyleur12banistsW400,
                                ),
                                Spacer(),
                                Text(
                                  DateFormat('M/d/yyyy').format(DateTime.parse(
                                      touchpoint.scheduledDate.toString())),
                                  style: TextFontStyle
                                      .textStyleur12banistsc6B7280W400,
                                ),
                              ],
                            ),
                            UIHelper.verticalSpace(8.h),
                            // Text(
                            //   log["description"]!,
                            //   style:
                            //       TextFontStyle.textStyleur12banistsc6B7280W400,
                            // ),
                            UIHelper.verticalSpace(16.h),
                            Divider(
                              thickness: 1.w,
                              color: AppColor.c2B2E35,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );
            }),
      ),
    );
  }
}
