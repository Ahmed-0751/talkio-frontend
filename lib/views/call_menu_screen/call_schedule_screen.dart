import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'package:talkio/utils/color_constant.dart';
import 'package:talkio/widgets/custom_button.dart';

import '../../widgets/custom_text.dart';

class CallScheduleScreen extends StatelessWidget {
  const CallScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          SizedBox(height: 5.h),

          /// Top Bar
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w),
            child: Row(
              children: [
                InkWell(
                    onTap: (){
                      Get.back();
          },
                    child: Icon(Icons.arrow_back, size: 20.sp)),
                SizedBox(width: 3.w),
                customText(
                  text: "Schedule Call",
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w500,
                ),
              ],
            ),
          ),

          SizedBox(height: 3.h),

          /// Main Card
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// Title
                  TextFormField(
                    initialValue: "Teacher Meet & Greet",
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w500,
                      color: blackColor,
                    ),
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      disabledBorder: InputBorder.none,
                      errorBorder: InputBorder.none,
                      focusedErrorBorder: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),


                  SizedBox(height: 1.5.h),

                  TextFormField(
                    style: TextStyle(
                      fontSize: 14.5.sp,
                      color: greyColor,
                      height: 1.4,
                      overflow: TextOverflow.visible,
                    ),
                    decoration: InputDecoration(
                      hintText: "Description(Optional)",
                      hintStyle: TextStyle(
                        fontSize: 14.5.sp,
                        color: greyColor,
                        height: 1.4,
                      ),
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      disabledBorder: InputBorder.none,
                      errorBorder: InputBorder.none,
                      focusedErrorBorder: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                  Divider(),

                  SizedBox(height: 5.h),

                  /// Start Time
                  _buildDateRow(
                    icon: Icons.calendar_today,
                    title: "Thursday, Jul 24",
                    trailing: "2:00 PM",
                  ),

                  SizedBox(height: 4.h),
                  Row(
                    children: [
                      Icon(Icons.videocam_outlined,
                          size: 20.sp, color: Colors.grey),
                      SizedBox(width: 3.w),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          customText(
                            text: "Call Type",
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w500,
                          ),
                          customText(
                            text: "Video",
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 4.h),


                  Row(
                    children: [
                      Icon(Icons.notifications_none_outlined,
                          size: 20.sp, color: Colors.grey),
                      SizedBox(width: 3.w),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          customText(
                            text: "Reminder",
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w500,
                          ),
                          customText(
                            text: "01:45 PM",
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w400,
                          ),
                        ],
                      ),
                    ],
                  ),




                  const Spacer(),

                  /// Schedule Button
                    SafeArea(
                      child: customButton('Schedule Now', ontap: (){
                        Get.back();
                      }),
                    ),
                  SizedBox(height: 1.h,)
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDateRow({
    required IconData icon,
    required String title,
    required String trailing,
  }) {
    return Row(
      children: [
        Icon(icon, size: 18.sp, color: Colors.grey),
        SizedBox(width: 3.w),
        Expanded(
          child: customText(
            text: title,
            fontSize: 15.sp,
            // fontWeight: FontWeight.w500,
          ),
        ),
        customText(
          text: trailing,
          fontSize: 14.5.sp,
          fontWeight: FontWeight.w400,
        ),
      ],
    );
  }
}
