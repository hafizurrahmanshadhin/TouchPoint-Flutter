import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:tbriggs/features/add_touchpnt/presentation/add_touchpnt_screen.dart';
import 'package:tbriggs/features/add_touchpnt/presentation/touchpointsummary_screen.dart';
import 'package:tbriggs/features/auth/login/presentation/login_screen.dart';
import 'package:tbriggs/features/auth/otp_verification/presentation/otp_verification_screen.dart';
import 'package:tbriggs/features/subscription/presentation/choose_plan_screen.dart';
import 'package:tbriggs/features/contact/presentation/contact_screen.dart';
import 'package:tbriggs/features/home/presentation/home_screen.dart';
import 'package:tbriggs/features/notification/presentation/notification_screen.dart';
import 'package:tbriggs/features/settings/presentation/settings_screen.dart';
import 'package:tbriggs/features/subscription/presentation/subscription_screen.dart';
import 'package:tbriggs/features/touchpoint/presentation/touchpoint_details_screen.dart';
import 'package:tbriggs/features/touchpoint/presentation/touchpoint_progress_screen.dart';
import 'package:tbriggs/features/touchpoint/presentation/upcoming_touchpoint_screen.dart';
import 'package:tbriggs/features/update_touch_point/presentation/update_touch_point_screen.dart';
import 'package:tbriggs/navigation_screen.dart';

final class Routes {
  static final Routes _routes = Routes._internal();
  Routes._internal();
  static Routes get instance => _routes;

  static const String choosePlanScreen = '/choosePlanScreen';
  static const String loginScreen = '/loginScreen';
  static const String signupScreen = '/signupScreen';
  static const String enterpriceLoginScreen = '/enterpriceLoginScreen';
  static const String selectAreaScreen = '/selectAreaScreen';
  static const String profileSetupScreen = '/profileSetupScreen';
  static const String otpVerificationScreen = '/otpVerificationScreen';
  static const String homeScreen = '/homeScreen';
  static const String bottomNavBar = '/bottomNavBar';
  static const String touchpointDetailsScreen = '/touchpointDetailsScreen';
  static const String touchpointProgressScreen = '/touchpointProgressScreen';

  static const String touchpointSummaryScreen = '/touchpointSummaryScreen';

  static const String notificationScreen = '/notificationScreen';

  static const String addTouchpntScreen = '/addTouchpntScreen';
  static const String contactScreen = '/contactScreen';
  static const String subscriptionScreen = '/subscriptionScreen';
  static const String settingsScreen = '/settingsScreen';
  static const String updateTouchPointScreen = '/updateTouchPointScreen';
  static const String upcomingTouchpointScreen = '/upcomingTouchpointScreen';
}

final class RouteGenerator {
  static final RouteGenerator _routeGenerator = RouteGenerator._internal();
  RouteGenerator._internal();
  static RouteGenerator get instance => _routeGenerator;

  static Route<dynamic>? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      // case Routes.loadingScreen:
      //   return Platform.isAndroid
      //       ? _FadedTransitionRoute(widget: const Loading(), settings: settings)
      //       : CupertinoPageRoute(builder: (context) => const Loading());

      case Routes.choosePlanScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: ChoosePlanScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => ChoosePlanScreen());

      case Routes.loginScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(widget: LoginScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => LoginScreen());

      case Routes.otpVerificationScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: OtpVerificationScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => OtpVerificationScreen());
      case Routes.settingsScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: SettingsScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => SettingsScreen());

      case Routes.homeScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(widget: HomeScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => HomeScreen());

      case Routes.contactScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(widget: ContactScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => ContactScreen());

      case Routes.notificationScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: NotificationScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => NotificationScreen());

      case Routes.touchpointDetailsScreen:
        final args = settings.arguments as Map? ?? {};
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: TouchpointDetailsScreen(
                  id: args['id'],
                ),
                settings: settings)
            : CupertinoPageRoute(
                builder: (context) => TouchpointDetailsScreen(
                      id: args['id'],
                    ));

      case Routes.updateTouchPointScreen:
        final args = settings.arguments as Map? ?? {};
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: UpdateTouchPointScreen(
                  id: args['id'],
                  contactslist: args["contactslist"],
                ),
                settings: settings)
            : CupertinoPageRoute(
                builder: (context) => UpdateTouchPointScreen(
                      id: args['id'],
                      contactslist: args["contactslist"],
                    ));

      case Routes.addTouchpntScreen:
        final args = settings.arguments as Map? ?? {};
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: AddTouchpntScreen(
                  contactslist: args["contactslist"],
                ),
                settings: settings)
            : CupertinoPageRoute(
                builder: (context) =>
                    AddTouchpntScreen(contactslist: args["contactslist"]));

      case Routes.subscriptionScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: SubscriptionScreen(), settings: settings)
            : CupertinoPageRoute(builder: (context) => SubscriptionScreen());

      case Routes.touchpointProgressScreen:
        final args = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: TouchpointProgressScreen(
                  id: args['id'],
                  username: args['username'],
                  contact_method: args['contact_method'],
                ),
                settings: settings)
            : CupertinoPageRoute(
                builder: (context) => TouchpointProgressScreen(
                      id: args['id'],
                      username: args['username'],
                      contact_method: args['contact_method'],
                    ));

      case Routes.upcomingTouchpointScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: UpcomingTouchpointScreen(), settings: settings)
            : CupertinoPageRoute(
                builder: (context) => UpcomingTouchpointScreen());

      case Routes.touchpointSummaryScreen:
        final args = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: TouchpointSummaryScreen(
                  summaryItem: args['summaryItem'],
                ),
                settings: settings)
            : CupertinoPageRoute(
                builder: (context) => TouchpointSummaryScreen(
                      summaryItem: args['summaryItem'],
                    ));

      // case Routes.lessonScreenTwo:
      //   return Platform.isAndroid
      //       ? _FadedTransitionRoute(
      //           widget: const LessonScreenTwo(), settings: settings)
      //       : CupertinoPageRoute(builder: (context) => const LessonScreenTwo());

      case Routes.bottomNavBar:
        final args = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: BottomNavBar(pageNum: args["pageNum"]),
                settings: settings)
            : CupertinoPageRoute(
                builder: (context) => BottomNavBar(pageNum: args["pageNum"]));

      default:
        return null;
    }
  }
}

class _FadedTransitionRoute extends PageRouteBuilder {
  final Widget widget;
  @override
  final RouteSettings settings;

  _FadedTransitionRoute({required this.widget, required this.settings})
      : super(
          settings: settings,
          reverseTransitionDuration: const Duration(milliseconds: 1),
          pageBuilder: (BuildContext context, Animation<double> animation,
              Animation<double> secondaryAnimation) {
            return widget;
          },
          transitionDuration: const Duration(milliseconds: 1),
          transitionsBuilder: (BuildContext context,
              Animation<double> animation,
              Animation<double> secondaryAnimation,
              Widget child) {
            return FadeTransition(
              opacity: CurvedAnimation(
                parent: animation,
                curve: Curves.ease,
              ),
              child: child,
            );
          },
        );
}

class ScreenTitle extends StatelessWidget {
  final Widget widget;

  const ScreenTitle({super.key, required this.widget});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder(
      tween: Tween<double>(begin: .5, end: 1),
      duration: const Duration(milliseconds: 500),
      curve: Curves.bounceIn,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: child,
        );
      },
      child: widget,
    );
  }
}
