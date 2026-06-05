import 'package:get/get.dart';
import 'package:talkio/views/auth_screen/login_screen.dart';
import 'package:talkio/views/call_menu_screen/start_call_screen.dart';
import 'package:talkio/views/splash_screen/get_started.dart';

import '../views/auth_screen/forgot_pass_screen.dart';
import '../views/auth_screen/signup_screen.dart';
import '../views/call_menu_screen/call_schedule_screen.dart';
import '../views/call_menu_screen/join_call_screen.dart';
import '../views/dashboard_screen/bottom_nav_bar.dart';
import '../views/splash_screen/splash_screen.dart';

class AppRoutes{
  static List<GetPage<dynamic>> routes = [
    GetPage(name: '/', page: ()=> SplashScreen()),
    GetPage(name: '/getStarted', page: ()=> GetStarted()),
    GetPage(name: '/login', page: ()=> LoginScreen()),
    GetPage(name: '/signup', page: ()=> SignupScreen()),
    GetPage(name: '/forgot', page: ()=> ForgotPassword()),
    GetPage(name: '/bottomnavbar', page: ()=> BottomNavBarScreen()),
    GetPage(name: '/schedule', page: ()=> CallScheduleScreen()),
    GetPage(name: '/startCall', page: ()=> StartCallScreen()),
    GetPage(name: '/joinCall', page: ()=> JoinCallScreen()),
  ];
}