import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'package:talkio/utils/color_constant.dart';
import 'package:talkio/widgets/custom_button.dart';
import 'package:talkio/widgets/custom_text.dart';
import 'package:talkio/widgets/custom_textfield.dart';

class ForgotPassword extends StatelessWidget {
  ForgotPassword({super.key});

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
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      customText(
                          text: 'Forget Password',
                          fontSize: 22.sp,
                          fontWeight: FontWeight.bold,
                          color: blueColor,
                          letterSpacing: 0.25.w

                      ),
                    ],
                  ),
                  SizedBox(height: 3.h,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      customText(
                          textAlign: TextAlign.center,
                          text: 'Welcome back you\'ve \nbeen missed!',
                          fontSize: 16.5.sp,
                          fontWeight: FontWeight.w600,
                          color: blackColor.withValues(alpha: 0.9),
                          maxLines: 2,
                          height: 1.25,
                          letterSpacing: 0.25.w
                      ),
                    ],
                  ),
                  SizedBox(height: 11.h,),
                  CustomTextField(
                    hintText: "Email",
                    focusedBorderColor: blueColor,
                  ),
                  SizedBox(height: 2.5.h,),
                  customButton('Next'),
                  SizedBox(height: 30.h,),
                  InkWell(
                    onTap: ()=> Get.back(),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Icon(Icons.arrow_back, size: 18.sp,),
                        SizedBox(width: 2.w,),
                        customText(
                          text: 'Back'
                        )
                      ],
                    ),
                  )

                ],
              ),
            ),
          ],
        )
    );
  }
}

