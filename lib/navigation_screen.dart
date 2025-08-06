// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:tbriggs/assets_helper/app_colors.dart';
import 'package:tbriggs/assets_helper/app_icons.dart';
import 'package:tbriggs/features/contact/presentation/contact_screen.dart';
import 'package:tbriggs/features/home/presentation/home_screen.dart';
import 'package:tbriggs/features/profile/presentation/profile_screen.dart';
import 'package:tbriggs/features/touchpoint/presentation/completed_touchpoint_screen.dart';
import 'package:tbriggs/helpers/all_routes.dart';
import 'package:tbriggs/helpers/navigation_service.dart';
// ignore: duplicate_ignore
// ignore: must_be_immutable
class BottomNavBar extends StatefulWidget {
  int? pageNum;
  BottomNavBar({super.key, this.pageNum});

  @override
  _BottomNavBarState createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int _currentIndex = 0;

  final List<Widget> screens = [
    HomeScreen(),
    ContactScreen(),
    Container(),
    CompletedTouchpointScreen(),
    ProfileScreen(),
  ];

  void onItemTapped(int index) {
    if (index == 2) {
      NavigationService.navigateTo(Routes.addTouchpntScreen);
    } else {
      setState(() {
        _currentIndex = index;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.pageNum ?? 0; // Use the pageNum or default to 0
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: onItemTapped,
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColor.primary_color,
        selectedItemColor: AppColor.c4A90E2,
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(
            icon: _currentIndex == 0
                ? SvgPicture.asset(AppIcons.home_selected)
                : SvgPicture.asset(
                    AppIcons.home_deselect,
                  ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: _currentIndex == 1
                ? SvgPicture.asset(AppIcons.selected_contact)
                : SvgPicture.asset(
                    AppIcons.un_selected_contact,
                  ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(AppIcons.plus_icon),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: _currentIndex == 3
                ? SvgPicture.asset(AppIcons.selected_document)
                : SvgPicture.asset(
                    AppIcons.un_selected_document,
                  ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: _currentIndex == 4
                ? SvgPicture.asset(AppIcons.selected_profile)
                : SvgPicture.asset(
                    AppIcons.un_selected_profile,
                  ),
            label: '',
          ),
        ],
      ),
    );
  }
}
