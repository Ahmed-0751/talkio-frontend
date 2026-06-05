import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:talkio/utils/color_constant.dart';
import 'package:talkio/widgets/custom_text.dart';

Widget customButton(String text, {Color? txtClr, Color? bgClr, double? fontSize, FontWeight? fontWeight, VoidCallback? ontap, double? width, double? height}){
  return InkWell(
    onTap: ontap,
    child: Container(
      alignment: Alignment.center,
      height: height ?? 5.5.h,
      width: width ?? double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14.sp),
        color: bgClr ?? blueColor,
      ),
      child: customText(
        text: text,
        fontSize: fontSize ?? 17.sp,
        fontWeight: fontWeight ?? FontWeight.w500,
        color: txtClr ?? whiteColor,
      ),
    ),
  );
}
Widget textButton(String text, {Color? txtClr, FontWeight? fontWeight, double? fontSize, VoidCallback? ontap}){
  return InkWell(
    onTap: ontap,
    child: customText(
        text: text,
        fontSize: fontSize ?? 14.5.sp,
        fontWeight: fontWeight ?? FontWeight.w500,
        color: txtClr ?? blueColor
    ),
  );
}