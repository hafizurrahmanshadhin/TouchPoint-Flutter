import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tbriggs/assets_helper/app_colors.dart';
import 'package:tbriggs/assets_helper/app_fonts.dart';
import 'package:tbriggs/common_widgets/my_custom_appbar.dart';
import 'package:tbriggs/constants/app_constants.dart';
import 'package:tbriggs/constants/colorLog.dart';
import 'package:tbriggs/features/home/model/TouchpointListModel.dart';
import 'package:tbriggs/features/home/widgets/all_touchpoint_list.dart';
import 'package:tbriggs/features/home/widgets/business_touchpoint_list.dart';
import 'package:tbriggs/features/home/widgets/personal_touchpoint_list.dart';
import 'package:tbriggs/helpers/all_routes.dart';
import 'package:tbriggs/helpers/di.dart';
import 'package:tbriggs/helpers/navigation_service.dart';
import 'package:tbriggs/helpers/ui_helpers.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'package:tbriggs/networks/api_acess.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController tabController;
  final CardSwiperController controller = CardSwiperController();

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 3, vsync: this);
    getBusinessTouchpointRxObj.getBusinessTouchpoint();

    colorLog(appData.read(kKeyAccessToken));
  }

  @override
  void dispose() {
    tabController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.primary_color,
      appBar: MyCustomAppBar(
        leading: StreamBuilder<TouchpointListModel>(
            stream: getBusinessTouchpointRxObj.dataFetcher,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return SizedBox.shrink();
              } else if (snapshot.hasError) {
                return Center(child: Text("Error: ${snapshot.error}"));
              } else if (!snapshot.hasData || snapshot.data!.data == null) {
                return const SizedBox.shrink();
              }
              final user = snapshot.data!.user!;
              return Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    backgroundImage: NetworkImage(user.avatar ?? ''),
                  ),
                  UIHelper.horizontalSpace(14.w),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(user.name ?? "",
                          style: TextFontStyle.textStyleur14banistsW500),
                      Text(user.subscriptionPlan ?? '',
                          style: TextFontStyle.textStyleur12c4A90E2banistsW400),
                    ],
                  ),
                ],
              );
            }),
        action: Row(
          children: [
            GestureDetector(
              onTap: () {
                NavigationService.navigateTo(Routes.notificationScreen);
              },
              child: CircleAvatar(
                child: SvgPicture.asset(
                  'assets/images/ball_image_svg.svg',
                  height: 24.h,
                ),
                backgroundColor: const Color(0xFf1E2533),
              ),
            ),
            UIHelper.horizontalSpace(12.w),
          ],
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          children: [
            Container(
              height: 66.w, // Reduced the height to avoid overflow
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColor.c1F222B,
                borderRadius: BorderRadius.circular(13.r),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 10.h),
                child: TabBar(
                  indicatorSize: TabBarIndicatorSize.tab,
                  indicatorPadding: EdgeInsets.symmetric(horizontal: 11.w),
                  padding: EdgeInsets.symmetric(horizontal: 1),
                  controller: tabController,
                  indicatorWeight: 2,
                  indicator: BoxDecoration(
                    color: AppColor.c4A90E2,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  labelColor: Colors.white,
                  unselectedLabelColor: Colors.black,
                  tabs: [
                    Tab(
                      child: Text(
                        'All',
                        style: TextFontStyle.textStyleur14banistsW500
                            .copyWith(fontSize: 18.sp),
                      ),
                    ),
                    Tab(
                      child: Text(
                        'Personal',
                        style: TextFontStyle.textStyleur14banistsW500
                            .copyWith(fontSize: 18.sp),
                      ),
                    ),
                    Tab(
                      child: Text(
                        'Business',
                        style: TextFontStyle.textStyleur14banistsW500
                            .copyWith(fontSize: 18.sp),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            UIHelper.verticalSpace(24.h),
            Expanded(
              child: TabBarView(
                controller: tabController,
                children: [
                  AllTouchpointList(),
                  PersonalTouchpointList(),
                  BusinessTouchpointList()
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
