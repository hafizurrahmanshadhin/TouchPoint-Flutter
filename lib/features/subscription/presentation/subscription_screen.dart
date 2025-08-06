import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tbriggs/assets_helper/app_colors.dart';
import 'package:tbriggs/assets_helper/app_fonts.dart';
import 'package:tbriggs/common_widgets/custom_button.dart';
import 'package:tbriggs/common_widgets/p_custom_app_bar.dart';
import 'package:tbriggs/constants/app_constants.dart';
import 'package:tbriggs/features/subscription/model/subscriptionModel.dart';
import 'package:tbriggs/helpers/all_routes.dart';
import 'package:tbriggs/helpers/di.dart';
import 'package:tbriggs/helpers/navigation_service.dart';
import 'package:tbriggs/helpers/ui_helpers.dart';
import 'package:tbriggs/networks/api_acess.dart';

class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({super.key});

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  int? selectedId;
  final isLoading = ValueNotifier(false);

  @override
  void initState() {
    super.initState();
    getSubscriptionPlanRxObj.getSubscription();
  }

  Future<void> selectPlan(int id) async {
    // Early return if no plan is selected
    if (selectedId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a plan first!'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    isLoading.value = true;

    try {
      final success =
          await chooseSubscriptionRxObj.chooseSubscriptionPlan(plan_id: id);

      if (success) {
        await NavigationService.navigateToWithArgs(
          Routes.bottomNavBar,
          {
            "pageNum": 0,
            "selectedPlanId": selectedId,
          },
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Subscription failed. Please try again.'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (error) {
      debugPrint("Subscription error: $error");
    } finally {
      isLoading.value = false;
    }
  }

  String capitalizeFirst(String text) {
    return text[0].toUpperCase() + text.substring(1);
  }

  @override
  Widget build(BuildContext context) {
    log("Subscriber data =================> ${appData.read(kKeyAccessToken)}");
    return Scaffold(
      backgroundColor: AppColor.primary_color,
      appBar: PCustomAppBar(
        title: 'Upgrade Plan',
        showBackIcon: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Select the plan that best suits your needs',
              style: TextFontStyle.textStyleur16banistsW400,
            ),
            UIHelper.verticalSpace(22.h),
            Expanded(
              child: StreamBuilder<SubscriptionsModel>(
                stream: getSubscriptionPlanRxObj.dataFetcher,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError) {
                    return Center(child: Text("Something went wrong"));
                  } else if (!snapshot.hasData || snapshot.data!.data == null) {
                    return const Center(child: Text("No plans available"));
                  }

                  final subscriptions = snapshot.data!.data!;

                  return LayoutBuilder(
                    builder: (context, constraints) {
                      double screenWidth = constraints.maxWidth;

                      return GridView.builder(
                        itemCount: subscriptions.length - 1,
                        physics: const BouncingScrollPhysics(),
                        padding: EdgeInsets.symmetric(vertical: 10.h),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: screenWidth > 600 ? 4 : 2,
                          mainAxisSpacing: 12.h,
                          crossAxisSpacing: 16.w,
                          childAspectRatio: screenWidth > 600 ? 1.2 : 0.8,
                        ),
                        itemBuilder: (context, index) {
                          final plan = subscriptions[index + 1];
                          return GestureDetector(
                            onTap: () async {
                              setState(() {
                                selectedId =
                                    selectedId == plan.id ? null : plan.id;
                              });
                            },
                            child: Container(
                              padding: EdgeInsets.all(13.w),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: selectedId == plan.id
                                      ? AppColor.c4A90E2
                                      : Colors.transparent,
                                  width: 2.0,
                                ),
                                borderRadius: BorderRadius.circular(11.r),
                                color: AppColor.c1F222B,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "${capitalizeFirst(plan.subscriptionPlan ?? '')} Plan",
                                    style:
                                        TextFontStyle.textStyleur14banistsW500,
                                  ),
                                  UIHelper.verticalSpace(7.h),
                                  Row(
                                    children: [
                                      SvgPicture.asset(
                                        'assets/icons/Ad_image.svg',
                                        height: 24.h,
                                      ),
                                      UIHelper.horizontalSpace(5.w),
                                      Expanded(
                                        child: Text(
                                          plan.hasAds! ? 'Ads' : 'No Ads',
                                          style: TextFontStyle
                                              .textStyleur12banistsW400,
                                        ),
                                      ),
                                    ],
                                  ),
                                  UIHelper.verticalSpace(7.h),
                                  Row(
                                    children: [
                                      SvgPicture.asset(
                                        'assets/icons/Ad_image.svg',
                                        height: 24.h,
                                      ),
                                      UIHelper.horizontalSpace(5.w),
                                      Expanded(
                                        child: Text(
                                          plan.touchPoints.toString(),
                                          style: TextFontStyle
                                              .textStyleur12banistsW400,
                                        ),
                                      ),
                                    ],
                                  ),
                                  UIHelper.verticalSpace(10.h),
                                  Row(
                                    children: [
                                      Text(
                                        "\$${plan.price}" ?? '',
                                        style: TextFontStyle
                                            .textStyleur12banistsW400
                                            .copyWith(fontSize: 18.sp),
                                      ),
                                      UIHelper.horizontalSpace(3.w),
                                      Text(
                                        '/${plan.billingCycle ?? 'Plan'}',
                                        style: TextFontStyle
                                            .textStyleur12banistsc6B7280W400
                                            .copyWith(fontSize: 13.sp),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    },
                  );
                },
              ),
            ),
            ValueListenableBuilder(
              valueListenable: isLoading,
              builder: (context, isLoading, child) {
                return CustomButton(
                  text: isLoading ? "Loading ..." : 'Select Plan',
                  backgroundColor: const Color(0xFF4A90E2),
                  onPressed: () {
                    selectPlan(selectedId!);
                  },
                  style: TextFontStyle.textStyle18urbanistsW500,
                );
              },
            ),
            UIHelper.verticalSpace(40.h),
          ],
        ),
      ),
    );
  }
}
