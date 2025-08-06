import 'package:flutter/material.dart';
import 'package:tbriggs/assets_helper/app_colors.dart';

class TouchpntHistoryScreen extends StatefulWidget {
  const TouchpntHistoryScreen({super.key});

  @override
  State<TouchpntHistoryScreen> createState() => _TouchpntHistoryScreenState();
}

class _TouchpntHistoryScreenState extends State<TouchpntHistoryScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.primary_color,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColor.primary_color,
        automaticallyImplyLeading: false,
        title: Text('Touchpnt history appbar'),
        centerTitle: true,
      ),
      body: Center(
        child: Text(
          'Touchpnt History',
          style: TextStyle(color: Colors.white, fontSize: 20),
        ),
      ),
    );
  }
}
