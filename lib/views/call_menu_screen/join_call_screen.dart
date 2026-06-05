import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'package:talkio/utils/color_constant.dart';
import 'package:talkio/widgets/custom_button.dart';
import 'package:talkio/widgets/custom_textfield.dart';

import '../../controller/auth_controller.dart';
import '../../widgets/custom_text.dart';
import '../dashboard_screen/call_screen.dart';

class JoinCallScreen extends StatelessWidget {
  const JoinCallScreen({super.key});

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
                    onTap: () {
                      Get.back();
                    },
                    child: Icon(Icons.arrow_back, size: 20.sp)),
                SizedBox(width: 3.w),
                customText(
                  text: "Join Call",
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
                  customText(
                      text: 'Enter meeting Id',
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500
                  ),
                  SizedBox(height: 1.h,),
                  CustomTextField(
                    hintText: 'aade3361',
                    focusedBorderColor: blueColor,
                  ),
                  Spacer(),
                  /// Schedule Button
                  SafeArea(
                    child: customButton('Request to join', ontap: () {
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
}

