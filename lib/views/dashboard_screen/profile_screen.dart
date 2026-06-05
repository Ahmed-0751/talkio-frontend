import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'package:talkio/utils/color_constant.dart';
import 'package:talkio/widgets/custom_button.dart';

import '../../widgets/custom_dialog_box.dart';
import '../../widgets/custom_text.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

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
                text: 'Profile',
                fontWeight: FontWeight.w500,
                fontSize: 18.sp
            ),
            SizedBox(height: 5.h,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: 15.h,
                  width: 15.h,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: greyColor, width: 0.5.w)
                  ),
                  child: Icon(Icons.person, size: 10.h,),
                ),
              ],
            ),
            SizedBox(height: 2.5.h,),
            Center(child: textButton('Edit', txtClr: blueColor, fontSize: 15.5.sp, ontap: () => showPhotoOptions(context))),
            SizedBox(height: 5.5.h,),
            details(Icons.person_outline, 'Name', 'Ahmed', ontap: (){
                customProfileDialog(context: context, title: 'Edit Name', onSave: (){});
            }),
            SizedBox(height: 3.5.h,),
            details(Icons.email_outlined, 'Email', 'ahmed@mail.com', ontap: (){
              customProfileDialog(context: context, title: 'Edit Email', onSave: (){});
            }),
            SizedBox(height: 3.5.h,),
            details(Icons.phone_outlined, 'Phone', '+92 372 0374979', ontap: (){
              customProfileDialog(context: context, title: 'Edit Phone', onSave: (){});
            }),
          ],
        ),
      ),
    );
  }
}
Widget details(IconData icon, String text, String name, {VoidCallback? ontap}){
  return InkWell(
    onTap: ontap,
    child: Row(
      children: [
        Icon(icon, size: 19.sp,),
        SizedBox(width: 4.5.w,),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            customText(
                text: text,
                fontSize: 15.5.sp,
              fontWeight: FontWeight.w500
            ),customText(
                text: name,
                fontSize: 14.sp
            ),
          ],
        )
      ],
    ),
  );
}
void showPhotoOptions(BuildContext context) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    builder: (context) {
      return Container(
        padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 3.h),
        decoration: const BoxDecoration(
          color: Colors.white,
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

            /// Open Camera
            _bottomSheetTile(
              icon: Icons.camera_alt_outlined,
              title: "Open Camera",
              onTap: () {
                Get.back();
                // open camera logic
              },
            ),

            /// Choose from Gallery
            _bottomSheetTile(
              icon: Icons.photo_size_select_actual_outlined,
              title: "Choose from Gallery",
              onTap: () {
                Get.back();
                // open gallery logic
              },
            ),

            /// Remove Photo
            _bottomSheetTile(
              icon: Icons.delete_outline,
              title: "Remove Photo",
              isDestructive: true,
              onTap: () {
                Get.back();
                // remove photo logic
              },
            ),

            SizedBox(height: 1.h),
          ],
        ),
      );
    },
  );
}
Widget _bottomSheetTile({
  required IconData icon,
  required String title,
  required VoidCallback onTap,
  bool isDestructive = false,
}) {
  return ListTile(
    contentPadding: EdgeInsets.symmetric(vertical: 0.5.h),
    leading: Icon(
      icon,
      color: isDestructive ? redColor : blackColor,
      size: 18.sp,
    ),
    title: customText(
      text: title,
        fontSize: 15.sp,
        fontWeight: FontWeight.w400,
        color: isDestructive ? redColor : blackColor,
    ),
    onTap: onTap,
  );
}
