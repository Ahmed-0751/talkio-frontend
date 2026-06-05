import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'package:talkio/utils/color_constant.dart';
import 'package:talkio/widgets/custom_button.dart';
import 'package:talkio/widgets/custom_text.dart';
import 'package:talkio/widgets/custom_textfield.dart';

import 'login_screen.dart';

class SignupScreen extends StatelessWidget {
  SignupScreen({super.key});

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
                      text: 'Create Account',
                      fontSize: 21.5.sp,
                      fontWeight: FontWeight.bold,
                      color: blueColor,


                    ),
                  ],
                ),
                SizedBox(height: 3.h,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    customText(
                      textAlign: TextAlign.center,
                      text: 'Create an account so you can explore all the\n existing jobs',
                      fontSize: 15.5.sp,
                      fontWeight: FontWeight.w500,
                      color: blackColor.withValues(alpha: 0.9),
                      maxLines: 2,
                      height: 1.25,
                    ),
                  ],
                ),
                SizedBox(height: 5.h,),
                CustomTextField(
                  hintText: "Name",
                  focusedBorderColor: blueColor,
                ),
                SizedBox(height: 2.5.h,),
                CustomTextField(
                  hintText: "Email",
                  focusedBorderColor: blueColor,
                ),
                SizedBox(height: 2.5.h,),
                CustomTextField(
                  hintText: "Password",
                  focusedBorderColor: blueColor,
                ),
                SizedBox(height: 2.5.h,),
                CustomTextField(
                  hintText: "Confirm Password",
                  focusedBorderColor: blueColor,
                ),
                SizedBox(height: 5.h,),
                customButton('Sign up'),
                SizedBox(height: 4.h,),
                textButton('Already have an account', txtClr: blackColor.withValues(alpha: 0.9), ontap: ()=> Get.toNamed('login')),
                SizedBox(height: 9.h,),
                textButton('Or continue with'),
                SizedBox(height: 2.h,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    socialLoginWidget(FontAwesomeIcons.google, width: 4.w),
                    SizedBox(width: 2.w,),
                    socialLoginWidget(FontAwesomeIcons.facebook, width: 4.w),
                    SizedBox(width: 2.w,),
                    socialLoginWidget(FontAwesomeIcons.apple, width: 4.w),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
