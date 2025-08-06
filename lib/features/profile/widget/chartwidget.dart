import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tbriggs/assets_helper/app_colors.dart';
import 'package:tbriggs/assets_helper/app_fonts.dart';
import 'package:tbriggs/features/profile/model/ActivitychartModeldart';
import 'package:tbriggs/helpers/ui_helpers.dart';

class BarChartSample4 extends StatefulWidget {
  final ActivitychartModel? chartData;

  BarChartSample4({super.key, this.chartData});

  final Color dark = AppColor.cE53935;
  final Color normal = AppColor.cEEEE07;
  final Color light = AppColor.c00E592;

  @override
  State<StatefulWidget> createState() => BarChartSample4State();
}

class BarChartSample4State extends State<BarChartSample4> {
  Widget bottomTitles(double value, TitleMeta meta) {
    String text;
    switch (value.toInt()) {
      case 0:
        text = 'Sun';
        break;
      case 1:
        text = 'Mon';
        break;
      case 2:
        text = 'Tue';
        break;
      case 3:
        text = 'Wed';
        break;
      case 4:
        text = 'Thu';
      case 5:
        text = 'fri';
      case 6:
        text = 'Sat';
        break;
      default:
        text = '';
        break;
    }
    return SideTitleWidget(
      meta: meta,
      child: Text(
        text,
        style: TextFontStyle.textStyle20UrbanistW500.copyWith(
          fontSize: 14.sp,
          color: AppColor.c6B7280,
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }

  Widget leftTitles(double value, TitleMeta meta) {
    // if (value == meta.max) {
    //   return Container();
    // }

    return SideTitleWidget(
      meta: meta,
      child: Text(
        meta.formattedValue,
        style: TextFontStyle.textStyle20UrbanistW500.copyWith(
          fontSize: 14.sp,
          color: AppColor.c6B7280,
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColor.c1F222B,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.r)),
      // color: AppColor.cFFFFFF,
      child: Column(
        //crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: EdgeInsets.all(8.0.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Touchpoint Activity',
                  style: TextFontStyle.textStyle20UrbanistW500.copyWith(
                    fontSize: 14.sp,
                    color: AppColor.c6B7280,
                    fontWeight: FontWeight.w400,
                  ),
                  textAlign: TextAlign.center,
                ),
                Row(
                  children: [
                    Icon(
                      Icons.arrow_back_ios_new_outlined,
                      color: AppColor.c6B7280,
                      size: 14.h,
                    ),
                    Text(
                      widget.chartData!.day!,
                      style: TextFontStyle.textStyle20UrbanistW500.copyWith(
                        fontSize: 14.sp,
                        color: AppColor.c6B7280,
                        fontWeight: FontWeight.w400,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    Icon(
                      Icons.arrow_forward_ios_outlined,
                      color: AppColor.c6B7280,
                      size: 14.h,
                    ),
                  ],
                )
              ],
            ),
          ),
          AspectRatio(
            aspectRatio: 1.66,
            child: Padding(
              padding: const EdgeInsets.only(top: 16),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final barsSpace = 4.0 * constraints.maxWidth / 400;
                  return BarChart(
                    BarChartData(
                      alignment: BarChartAlignment.center,
                      // barTouchData: BarTouchData(
                      //      enabled: true,
                      //     ),
                      borderData: FlBorderData(
                        show: false, // Hides the border completely
                      ),
                      titlesData: FlTitlesData(
                        show: true,
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            reservedSize: 28,
                            getTitlesWidget: bottomTitles,
                          ),
                        ),
                        leftTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            reservedSize: 40,
                            getTitlesWidget: leftTitles,
                          ),
                        ),
                        topTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                        rightTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                      ),
                      gridData: FlGridData(
                        show: true,
                        checkToShowHorizontalLine: (value) =>
                            true, // Show line for every value
                        getDrawingHorizontalLine: (value) => FlLine(
                          color: AppColor.cFFFFFF.withValues(alpha: 1),
                          strokeWidth: 1,
                          dashArray: [
                            3,
                            3
                          ], // Defines a dashed pattern (5px dash, 5px gap)
                        ),
                        drawVerticalLine: false,
                      ),
                      // borderData: FlBorderData(
                      //   show: false,
                      // ),
                      groupsSpace: 25.w,
                      // barGroups: getData(17.w, barsSpace),
                      barGroups: generateBarData(17.w, barsSpace),
                    ),
                  );
                },
              ),
            ),
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: CircleAvatar(
                  radius: 4.r,
                  backgroundColor: AppColor.cFFFFFF,
                ),
              ),
              Text(
                'Completed',
                style: TextFontStyle.textStyle20UrbanistW500.copyWith(
                  fontSize: 8.sp,
                  color: AppColor.cFFFFFF,
                  fontWeight: FontWeight.w400,
                ),
              ),
              UIHelper.horizontalSpace(8.w),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: CircleAvatar(
                  radius: 4.r,
                  backgroundColor: AppColor.c6B7280,
                ),
              ),
              Text(
                'No touchpoint',
                style: TextFontStyle.textStyle20UrbanistW500.copyWith(
                  fontSize: 8.sp,
                  color: AppColor.cFFFFFF,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  List<BarChartGroupData> generateBarData(double barsWidth, double barsSpace) {
    return widget.chartData!.data!.asMap().entries.map((entry) {
      final index = entry.key;
      return BarChartGroupData(
        x: index,
        barsSpace: barsWidth,
        barRods: [
          BarChartRodData(
            color: widget.chartData!.data![index].incomplete == 0
                ? widget.chartData!.data![index].segments!.isNotEmpty
                    ? getMyColors(
                        widget.chartData!.data![index].segments!.last.color!)
                    : AppColor.cFFFFFF
                : getMyColors(
                    widget.chartData!.data![index].segments!.last.color!),
            toY: widget.chartData!.data![index].total!.toDouble() == 0.0
                ? .5
                : widget.chartData!.data![index].total!.toDouble(),
            rodStackItems: [
              if (widget.chartData!.data![index].segments!.isNotEmpty)
                BarChartRodStackItem(
                    0,
                    widget.chartData!.data![index].completed!.toDouble(),
                    AppColor.cFFFFFF)
            ],
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(4.r), topRight: Radius.circular(4.r)),
            width: barsWidth,
          ),
        ],
      );
    }).toList();
  }

  Map<String, Color> getcolors = {
    'red': AppColor.cD0021B,
    'green': AppColor.c7ED321,
    'yellow': AppColor.cFFC300,
    'gray': AppColor.c6B7280,
    'blue': AppColor.c4A90E2,
    'white': AppColor.cFFFFFF
  };
  Color getMyColors(String mycolors) {
    return getcolors[mycolors] ??
        AppColor.c6B7280; // Default to white if key not found
  }
}
