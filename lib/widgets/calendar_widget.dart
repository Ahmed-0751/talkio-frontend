import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../utils/color_constant.dart';
import 'custom_text.dart';

Widget calendarWidget() {
  final now = DateTime.now();

  return SizedBox(
    height: 8.h,
    child: ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: 15,
      itemBuilder: (context, index) {
        final date = now.add(Duration(days: index));
        final isToday = index == 0;

        return Container(
          width: 18.w,
          margin: EdgeInsets.only(right: 3.w),
          decoration: BoxDecoration(
            color: isToday ? blueColor : whiteColor,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: primaryColor.withOpacity(0.2)),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              customText(
                text: _weekDay(date),
                fontSize: 14.sp,
                color: isToday ? whiteColor : greyColor,
              ),
              SizedBox(height: 0.5.h),
              customText(
                text: date.day.toString(),
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: isToday ? whiteColor : blackColor,
              ),
            ],
          ),
        );
      },
    ),
  );
}

String _weekDay(DateTime date) {
  const days = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
  return days[date.weekday % 7];
}
