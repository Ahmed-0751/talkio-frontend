import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'package:talkio/controller/auth_controller.dart';
import 'package:talkio/utils/color_constant.dart';
import 'package:talkio/widgets/custom_text.dart';
import 'package:talkio/widgets/custom_textfield.dart';

import '../chat_menu_screen/chat_screen.dart';

class MessageScreen extends StatelessWidget {
  MessageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 4.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 5.h,),
            customText(
              textAlign: TextAlign.start,
              text: 'Messages',
              fontWeight: FontWeight.w500,
              fontSize: 18.sp
            ),
            SizedBox(height: 1.h,),
            CustomTextField(
              hintText: 'Search',
              // hintStyle: TextStyle(
              //   fontSize: 15.5.sp
              // ),
              prefixIcon: Icon(Icons.search, size: 17.sp,),
              // height: 5.5.h,
              borderRadius: BorderRadius.circular(25.sp),
            ),
            SizedBox(height: 0.5.h,),

            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                scrollDirection: Axis.vertical,
                children: [
                  messageTile(Icons.person, 'Ahmed', "hey, where are you?", false, date: DateTime.now(), msgCount: 10),
                  messageTile(Icons.person, 'John', "hey, where are you?", false, date: DateTime.now(),),
                  messageTile(Icons.person, 'Gavin', "hey, where are you?", false, date: DateTime.now(),),
                  messageTile(Icons.person, 'Sam', "hey, where are you?", false, date: DateTime.now(), msgCount: 1),
                  messageTile(Icons.person, 'Yoo', "hey, where are you?", false, date: DateTime.now(),),
                  messageTile(Icons.person, 'Zass', "hey, where are you?", false, date: DateTime.now(), msgCount: 2),
                  messageTile(Icons.person, 'Faiz', "hey, where are you?", false, date: DateTime.now(),),
                  messageTile(Icons.person, 'Ahmed', "hey, where are you?", false, date: DateTime.now(), msgCount: 10),
                  messageTile(Icons.person, 'John', "hey, where are you?", false, date: DateTime.now(),),
                  messageTile(Icons.person, 'Gavin', "hey, where are you?", false, date: DateTime.now(),),
                  messageTile(Icons.person, 'Sam', "hey, where are you?", false, date: DateTime.now(), msgCount: 1),
                  messageTile(Icons.person, 'Yoo', "hey, where are you?", false, date: DateTime.now(),),
                  messageTile(Icons.person, 'Zass', "hey, where are you?", false, date: DateTime.now(), msgCount: 2),
                  messageTile(Icons.person, 'Faiz', "hey, where are you?", false, date: DateTime.now(),),
                ],
              ),
            )

          ],
        ),
      ),
    );
  }
}
Widget messageTile(
    IconData icon,
    String name,
    String message,
    bool isRead, {
      DateTime? date,
      int? msgCount,
    }) {
  AuthController controller = Get.find<AuthController>();

  return InkWell(
    onTap: (){
      Get.to(()=> ChatScreen());
    },
    child: Padding(
      padding: EdgeInsets.symmetric(vertical: 1.5.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start, // 👈 important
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
                  fontSize: 15.5.sp,
                  fontWeight: FontWeight.w500,
                ),
                customText(
                  text: message,
                  fontSize: 14.sp,
                  overFlow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ],
            ),
          ),

          // Date + unread count
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              if (date != null)
                Align(
                  alignment: Alignment.topRight,
                  child: customText(
                    text: controller.formatDateWithMonth(date!),
                    fontSize: 13.sp,
                  ),
                ),

              if (msgCount != null) ...[
                SizedBox(height: 0.h), // 👈 spacing control
                Container(
                  alignment: Alignment.center,
                  height: 2.h,
                  width: 2.h,
                  // padding: EdgeInsets.symmetric(
                  //   horizontal: 1.w,
                  //   vertical: 0.6.h,
                  // ),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: blueColor,
                  ),
                  child: customText(
                    textAlign: TextAlign.center,
                    text: "$msgCount",
                    color: whiteColor,
                    fontSize: 12.sp
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    ),
  );
}
