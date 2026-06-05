import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'package:talkio/widgets/custom_textfield.dart';

import '../utils/color_constant.dart';
import 'custom_text.dart';

void customProfileDialog({
  required BuildContext context,
  required String title,
  required VoidCallback onSave,
}) {
  showDialog(
    context: context,
    barrierDismissible: false, // Prevents closing by tapping outside
    builder: (_) {
      TextEditingController controller = TextEditingController();
      return Dialog(
        backgroundColor: whiteColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.sp),
        ),
        insetPadding: EdgeInsets.symmetric(horizontal: 5.w),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Close Button
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  InkWell(
                    onTap: () => Get.back(),
                    child: Icon(Icons.close, size: 18.sp),
                  ),
                ],
              ),
              SizedBox(height: 1.h),

              // TextField
              CustomTextField(
                labelText: title,
                controller: controller,
                focusedBorderColor: blueColor,
              ),
              SizedBox(height: 2.h),

              // Save Button
              SizedBox(
                width: double.infinity,
                height: 5.5.h,
                child: ElevatedButton(
                  onPressed: () {
                    onSave();
                    Get.back();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: blueColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.sp),
                    ),
                  ),
                  child: customText(
                    text: "Save",
                    color: whiteColor,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
