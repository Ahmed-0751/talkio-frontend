import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'package:talkio/utils/color_constant.dart';
import 'package:talkio/widgets/custom_button.dart';
import 'package:talkio/widgets/custom_text.dart';

class GetStarted extends StatelessWidget {
  const GetStarted({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
              right: 0.w,
              child: Image.asset('assets/images/png/Ellipse 1.png', color: secondaryColor.withValues(alpha: 0.1), width: 70.w,)
          ),
          Positioned(
              right: -1.w,
              top: -0.25.h,
              child: Image.asset('assets/images/png/Ellipse 2.png', color: secondaryColor.withValues(alpha: 0.1), width: 100.w,)
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('assets/images/logo/main-logo.png', height: 35.h, width: double.infinity,),
              SizedBox(height: 9.h,),
              customText(
                  textAlign: TextAlign.center,
                  text: 'Connect Face-to-Face, \nInstantly',
                  fontSize: 20.5.sp,
                  fontWeight: FontWeight.w700,
                  color: blueColor,
                  height: 1.25
              ),
              SizedBox(height: 3.h,),
              customText(
                  textAlign: TextAlign.center,
                  text: 'High-quality video calls made simple.\nTalk anytime, anywhere.',
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w500
              ),
              SizedBox(height: 12.h,),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  customButton('Login', bgClr: blueColor,ontap: ()=> Get.toNamed('login'), width: 40.w),
                  SizedBox(width: 4.w,),
                  customButton('Register', ontap: ()=> Get.toNamed('signup'), width: 40.w, bgClr: whiteColor, txtClr: blackColor),
                ],
              )
            ],
          ),
        ],
      )
    );
  }
}
