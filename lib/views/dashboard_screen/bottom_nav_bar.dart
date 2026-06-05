import 'package:animated_notch_bottom_bar/animated_notch_bottom_bar/animated_notch_bottom_bar.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:talkio/views/dashboard_screen/call_screen.dart';
import 'package:talkio/views/dashboard_screen/home_screen.dart';
import 'package:talkio/views/dashboard_screen/message_screen.dart';
import 'package:talkio/views/dashboard_screen/profile_screen.dart';
import '../../utils/color_constant.dart';

class BottomNavBarScreen extends StatefulWidget {
  const BottomNavBarScreen({super.key});

  @override
  State<BottomNavBarScreen> createState() => _BottomNavBarScreenState();
}

class _BottomNavBarScreenState extends State<BottomNavBarScreen> {
  late NotchBottomBarController _notchController;
  late PageController _pageController;
  int _currentIndex = 0;

  final List<Widget> pages = [
    HomeScreen(),
    CallScreen(),
    MessageScreen(),
    ProfileScreen(),
  ];

  @override
  void initState() {
    super.initState();
    _notchController = NotchBottomBarController(index: _currentIndex);
    _pageController = PageController(initialPage: _currentIndex);
  }

  @override
  void dispose() {
    _notchController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  void changeTab(int index) {
    if (!mounted) return;
    setState(() => _currentIndex = index);
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(), // disable swipe if you want
        children: pages,
      ),
      bottomNavigationBar: SafeArea(
        child: AnimatedNotchBottomBar(
          notchBottomBarController: _notchController,
          bottomBarItems: const [
            BottomBarItem(
              inActiveItem: Icon(Icons.home_outlined),
              activeItem: Icon(Icons.home, color: whiteColor,),
              itemLabel: 'Home',
            ),
            BottomBarItem(
              inActiveItem: Icon(Icons.call_outlined),
              activeItem: Icon(Icons.call, color: whiteColor),
              itemLabel: 'Call',
            ),
            BottomBarItem(
              inActiveItem: Icon(Icons.message_outlined),
              activeItem: Icon(Icons.message, color: whiteColor),
              itemLabel: ' Message',
            ),
            BottomBarItem(
              inActiveItem: Icon(Icons.person_outline),
              activeItem: Icon(Icons.person, color: whiteColor),
              itemLabel: 'Profile',
            ),
          ],
          onTap: changeTab,
          kIconSize: 18.sp,
          kBottomRadius: 18.sp,
          notchColor: blueColor,
          color: whiteColor,
          showLabel: true,
        ),
      ),

    );
  }
}

