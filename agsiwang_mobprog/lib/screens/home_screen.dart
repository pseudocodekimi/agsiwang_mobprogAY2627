import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import 'newsfeed_screen.dart';
import 'notification_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final title = _selectedIndex == 0 ? 'Cocolette' : _selectedIndex == 1 
    ? 'Notifications' 
    : 'Kate Agsiwang'; // ENHANCEMENT 1: Changed the title of Profile to my name.
    return Scaffold(
      appBar: AppBar(
        backgroundColor: fbLightPrimary,
        foregroundColor: _selectedIndex == 0 ? fbPrimary : Colors.black,
        elevation: 2,
        title: Text(
          title,
          style: TextStyle(
            fontFamily: _selectedIndex == 0 ? 'Klavika' : 'Frutiger',
            fontWeight: FontWeight.bold,
            fontSize: 25.sp,
            ),
        ),
      ),
      body: PageView(
        controller: _pageController,
        children: const [NewsFeedScreen(), NotificationScreen(), ProfileScreen()],
        onPageChanged: (page) => setState(() => _selectedIndex = page),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        backgroundColor: Colors.white,
        onTap: (index) { // this handler updates the selected index and jumps to the corresponding page in the PageView when a bottom navigation bar item is tapped.
          setState(() => _selectedIndex = index);
          _pageController.jumpToPage(index);
        },
        selectedItemColor: fbPrimary,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.notifications), label: 'Notifications'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
