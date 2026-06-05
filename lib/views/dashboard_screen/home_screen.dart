import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:talkio/widgets/custom_text.dart';

import '../../utils/color_constant.dart';
import '../../widgets/calendar_widget.dart';
import '../../widgets/meeting_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 4.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 5.h),

            /// App Logo
            Row(
              children: [
                customText(
                  text: 'talk',
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w600,
                  color: primaryColor,
                ),
                customText(
                  text: 'io',
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w600,
                  color: secondaryColor,
                ),
              ],
            ),

            SizedBox(height: 1.5.h),

            /// Calendar
            calendarWidget(),

            SizedBox(height: 3.h),

            /// Scheduled Meetings
            customText(
              text: 'Scheduled Meetings',
              fontSize: 17.sp,
              fontWeight: FontWeight.w500,
            ),

            SizedBox(height: 1.5.h),

            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                scrollDirection: Axis.vertical,
                children: [
                  meetingCard(
                    title: "STAND UP MEETING - WEEK 1",
                    date: "1 Nov 2023",
                    time: "9:00 - 9:30 AM",
                    isLive: true,
                  ),
                  meetingCard(
                    title: "DESIGN DISCUSSION",
                    date: "10 Nov 2023",
                    time: "9:00 - 9:30 AM",
                    isLive: false,
                  ),
                  meetingCard(
                    title: "SPRINT DELIVERY",
                    date: "10 Nov 2023",
                    time: "9:45 - 10:15 AM",
                    isLive: false,
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

