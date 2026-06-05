import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'package:talkio/utils/color_constant.dart';

import '../../controller/auth_controller.dart';
import '../../widgets/call_history_sheet.dart';
import '../../widgets/custom_text.dart';

class CallScreen extends StatelessWidget {
  const CallScreen({super.key});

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
                text: 'Calls',
                fontWeight: FontWeight.w500,
                fontSize: 18.sp
            ),
            SizedBox(height: 2.h,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                callOptionsTile(Icons.call_outlined, 'Call', ontap: (){
                  Get.toNamed('startCall');
                }),
                callOptionsTile(Icons.add, 'Join', ontap: (){
                  Get.toNamed('joinCall');
                }),
                callOptionsTile(Icons.calendar_month_outlined, 'Schedule', ontap: (){
                  Get.toNamed('schedule');
                }),
                callOptionsTile(Icons.favorite_border, 'Favorites'),
              ],
            ),
            SizedBox(height: 2.h,),
            customText(
                text: 'Recent Calls',
                fontWeight: FontWeight.w500,
                fontSize: 17.sp
            ),
            SizedBox(height: 0.5.h,),
            Expanded(child: ListView(
              padding: EdgeInsets.zero,
              scrollDirection: Axis.vertical,
              children: [
                callTile(context, Icons.person, Icons.call_made, 'Ahmed', DateTime.now()),
                callTile(context, Icons.person, Icons.call_missed, 'Sam', DateTime.now(), isMissed: true),
                callTile(context, Icons.person, Icons.call_made, 'Karen', DateTime.now()),
                callTile(context, Icons.person, Icons.call_missed, 'Nancy', DateTime.now(), isMissed: true),
                callTile(context, Icons.person, Icons.call_missed, 'John', DateTime.now(), isMissed: true),
                callTile(context, Icons.person, Icons.call_made, 'Wilson', DateTime.now()),
                callTile(context, Icons.person, Icons.call_made, 'Ahmed', DateTime.now()),
                callTile(context, Icons.person, Icons.call_missed, 'Sam', DateTime.now(), isMissed: true),
                callTile(context, Icons.person, Icons.call_made, 'Karen', DateTime.now()),
                callTile(context, Icons.person, Icons.call_missed, 'Nancy', DateTime.now(), isMissed: true),
                callTile(context, Icons.person, Icons.call_missed, 'John', DateTime.now(), isMissed: true),
                callTile(context, Icons.person, Icons.call_made, 'Wilson', DateTime.now()),
              ],
            ))
          ],
        ),
      ),
    );
  }
}
Widget callOptionsTile(IconData icon, String text, {VoidCallback? ontap}){
  return InkWell(
    onTap: ontap,
    child: Column(
      children: [
        Container(
          alignment: Alignment.center,
          height: 5.75.h,
          width: 5.75.h,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: greyColor.shade200
          ),
          child: Icon(icon, size: 20.sp,),
        ),
        SizedBox(height: 1.h,),
        customText(
          text: text
        )
      ],
    ),
  );
}
Widget callTile(
    BuildContext context,
    IconData icon,
    IconData statusIcon,
    String name,
    DateTime date,
{
  bool? isMissed = false
}) {
  AuthController controller = Get.find<AuthController>();

  return InkWell(
    onTap: (){
      showCallInfoBottomSheet(context);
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
                  color: isMissed == true ? redColor : blackColor
                ),
                Row(
                  children: [
                    Icon(statusIcon, size: 16.sp, color: isMissed == true ? redColor : greenColor,),
                    SizedBox(width: 1.5.w,),
                    customText(
                      text: controller.formatDateWithMonth(date),
                      fontSize: 14.sp,
                      overFlow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ],
                ),
              ],
            ),
          ),
          Icon(Icons.call_outlined, size: 19.5.sp,)
        ],
      ),
    ),
  );
}
