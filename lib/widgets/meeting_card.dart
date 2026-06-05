import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../utils/color_constant.dart';
import 'custom_text.dart';

Widget meetingCard({
  required String title,
  required String date,
  required String time,
  required bool isLive,
}) {
  return Container(
    margin: EdgeInsets.only(bottom: 2.h),
    padding: EdgeInsets.all(4.w),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(28),
      gradient: isLive
          ? LinearGradient(
        colors: [
          blueColor,
          blueColor.withOpacity(0.75),
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      )
          : LinearGradient(
        colors: [
          Colors.white,
          Colors.grey.shade50,
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      boxShadow: [
        BoxShadow(
          color: greyColor.withValues(alpha: 0.3),
          blurRadius: 25,
          spreadRadius: 1,
          offset: const Offset(0, 12),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Top Row
        Row(
          children: [

            /// Title
            Expanded(
              child: customText(
                text: title,
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
                color: isLive ? whiteColor : blackColor,
              ),
            ),
            // if (isLive) Spacer(),
            if (isLive)
              Container(
                padding:
                EdgeInsets.symmetric(horizontal: 3.w, vertical: 0.6.h),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: customText(
                  text: "LIVE",
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
                  color: whiteColor,
                ),
              ),
            if (isLive) SizedBox(width: 2.w,),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 16.sp,
              color: isLive ? whiteColor : greyColor,
            ),


          ],
        ),

        SizedBox(height: 1.5.h),

        /// Subtitle
        customText(
          text: isLive
              ? "The meeting has started. Join now!"
              : "Scheduled meeting. Available soon.",
          fontSize: 14.5.sp,
          color: isLive
              ? whiteColor.withOpacity(0.9)
              : greyColor,
        ),

        SizedBox(height: 2.2.h),

        /// Bottom Row
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            /// Date & Time Column
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                customText(
                  text: date,
                  fontSize: 14.5.sp,
                  fontWeight: FontWeight.w500,
                  color: isLive ? whiteColor : blackColor,
                ),
                SizedBox(height: 0.5.h),
                customText(
                  text: time,
                  fontSize: 13.5.sp,
                  color: isLive
                      ? whiteColor.withOpacity(0.85)
                      : greyColor,
                ),
              ],
            ),

            /// Play Button
            Container(
              height: 5.h,
              width: 5.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: isLive
                      ? [blackColor, blackColor.withOpacity(0.8)]
                      : [blueColor, blueColor.withOpacity(0.8)],
                ),
                boxShadow: [
                  BoxShadow(
                    color: greyColor.withValues(alpha: 0.5),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Icon(
                Icons.play_arrow_rounded,
                color: whiteColor,
                size: 22.sp,
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

