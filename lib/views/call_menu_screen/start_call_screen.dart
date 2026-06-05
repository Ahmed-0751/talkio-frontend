import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'package:talkio/utils/color_constant.dart';
import 'package:talkio/widgets/custom_button.dart';
import 'package:talkio/widgets/custom_textfield.dart';

import '../../controller/auth_controller.dart';
import '../../widgets/custom_text.dart';
import '../dashboard_screen/call_screen.dart';

class StartCallScreen extends StatelessWidget {
  const StartCallScreen({super.key});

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
                  text: "Start Call",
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
                      text: 'Find Users By Email',
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500
                  ),
                  SizedBox(height: 1.h,),
                  CustomTextField(
                    hintText: 'john@mail.com',
                    focusedBorderColor: blueColor,
                  ),
                  SizedBox(height: 8.h,),
                  customText(
                      text: 'Saved Contacts',
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500
                  ),
                  SizedBox(height: 0.h,),
                  Expanded(child: ListView(
                    padding: EdgeInsets.zero,
                    scrollDirection: Axis.vertical,
                    children: [
                      savedContactList(context, Icons.person, 'Ahmed'),
                      savedContactList(context, Icons.person, 'John'),
                      savedContactList(context, Icons.person, 'Sam'),
                      savedContactList(context, Icons.person, 'Mike'),
                      savedContactList(context, Icons.person, 'Ell'),
                      savedContactList(context, Icons.person, 'Lucifer'),
                      savedContactList(context, Icons.person, 'Ahmed'),
                      savedContactList(context, Icons.person, 'John'),
                      savedContactList(context, Icons.person, 'Sam'),
                    ],
                  )),


                  /// Schedule Button
                  SafeArea(
                    child: customButton('Start Now', ontap: () {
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

Widget savedContactList(
    BuildContext context,
    IconData icon,
    String name,
    {
      bool? isMissed = false
    }) {
  AuthController controller = Get.find<AuthController>();

  return Padding(
    padding: EdgeInsets.symmetric(vertical: 1.5.h),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.center, // 👈 important
      children: [
        Container(
          height: 5.h,
          width: 5.h,
          decoration: BoxDecoration(
            color: secondaryColor.withValues(alpha: 0.5),
            shape: BoxShape.circle,
          ),
          child: Icon(icon),
        ),

        SizedBox(width: 3.w),

        // Name + message
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              customText(
                  text: name,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w400,
                  color: isMissed == true ? redColor : blackColor
              ),
            ],
          ),
        ),
        Icon(Icons.circle_outlined, size: 19.5.sp,)
      ],
    ),
  );
}
