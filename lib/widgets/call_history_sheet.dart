import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:get/get.dart';
import 'package:talkio/widgets/custom_text.dart';

import '../utils/color_constant.dart';

void showCallInfoBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    builder: (context) {
      return Container(
        padding: EdgeInsets.symmetric(horizontal: 0.w, vertical: 2.h),
        decoration: const BoxDecoration(
          color: whiteColor,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(25),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            /// Drag Handle
            Container(
              height: 0.6.h,
              width: 12.w,
              margin: EdgeInsets.only(bottom: 2.h),
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(10),
              ),
            ),

            /// User Info
            ListTile(
              leading: CircleAvatar(
                radius: 5.w,
                backgroundColor: secondaryColor.withValues(alpha: 0.6),
                child: Icon(Icons.person, size: 6.w, color: blackColor),
              ),
              title: customText(text: "Zoey", fontWeight: FontWeight.w500, fontSize: 15.sp),

              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.call_outlined, color: blackColor),
                  SizedBox(width: 2.w),
                  Icon(Icons.videocam_outlined, color: blackColor),
                ],
              ),
            ),

            Divider(),

            /// Call Logs
            Expanded(
              child: ListView(
                scrollDirection: Axis.vertical,
                children: [
                  _callLogTile(time: "20:02", status: "Not answered", type: "Outgoing"),
                  _callLogTile(time: "20:00", status: "Not answered", type: "Incoming", isIncoming: true),
                  _callLogTile(time: "19:59", status: "0:05", type: "Outgoing"),
                  _callLogTile(time: "19:59", status: "0:05", type: "Missed Call", isMissed: true),
                  _callLogTile(time: "19:58", status: "Not answered", type: "Incoming", isIncoming: true),
                  _callLogTile(time: "19:23", status: "0:04", type: "Outgoing"),
                ],
              ),
            )

          ],
        ),
      );
    },
  );
}

/// Single Call Log Tile
Widget _callLogTile({required String time, required String status, required String type, bool? isMissed = false, bool? isIncoming = false}) {
  return ListTile(
    contentPadding: EdgeInsets.symmetric(horizontal: 4.w),
    leading: isMissed == false ? Icon(isIncoming == true ? Icons.call_received:Icons.call_made, color: Colors.green, size: 5.w): Icon(Icons.call_missed, color: redColor, size: 5.w),
    title: customText(text: type, fontSize: 15.5.sp),
    subtitle: customText(text: status, fontSize: 14.5.sp),
    trailing: customText(text: time, fontSize: 14.sp),
  );
}
