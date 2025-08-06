import 'package:flutter/material.dart';
import 'dart:async';
import 'package:tbriggs/constants/app_constants.dart';
import 'package:tbriggs/constants/colorLog.dart';
import 'package:tbriggs/helpers/all_routes.dart';
import 'package:tbriggs/helpers/di.dart';
import 'package:tbriggs/helpers/helper_methods.dart';
import 'package:tbriggs/helpers/navigation_service.dart';
import 'package:tbriggs/navigation_screen.dart';
import 'package:tbriggs/networks/api_acess.dart';
import 'package:tbriggs/networks/dio/dio.dart';
import 'package:tbriggs/onboarding_screen.dart';
import 'package:tbriggs/splash_screen.dart';
import 'package:tbriggs/features/subscription/presentation/choose_plan_screen.dart';

final class Loading extends StatefulWidget {
  const Loading({super.key});

  @override
  State<Loading> createState() => _LoadingState();
}

class _LoadingState extends State<Loading> {
  bool _isLoading = true;
  bool _isSubscribed = false;

  @override
  void initState() {
    loadInitialData();
    super.initState();
  }

  loadInitialData() async {
    _isLoading = true;

    await setInitValue();

    bool isLoggedIn = appData.read(kKeyIsLoggedIn) ?? false;

    colorLog("==== $isLoggedIn");
    if (isLoggedIn) {
      String token = appData.read(kKeyAccessToken);
      DioSingleton.instance.update(token);

      // Check subscription status
      _isSubscribed = appData.read(KKIsSub) ?? false;

      // If not subscribed, assign free plan
      if (!_isSubscribed) {
        try {
          await chooseSubscriptionRxObj.chooseSubscriptionPlan(plan_id: 1);
          _isSubscribed = true;
        } catch (e) {
          print('Error assigning free plan: $e');
        }
      }
    }

    if (mounted) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const SplashScreen();
    } else {
      bool isLoggedIn = appData.read(kKeyIsLoggedIn) ?? false;

      if (isLoggedIn) {
        return BottomNavBar(
          pageNum: 0,
        );
      } else {
        return OnboardingScreen();
      }
    }
  }
}
