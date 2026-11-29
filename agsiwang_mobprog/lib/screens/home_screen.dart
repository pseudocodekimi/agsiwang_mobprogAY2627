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
    /* ENHANCEMENT 4: 
    - Personalized the app name, I used Cocolette as my app name. */
    final title = _selectedIndex == 0 ? 'Cocolette' : _selectedIndex == 1 ? 'Notifications' : 'Profile'; 
    /* ENHANCEMENT 2: 
    - The line above this sets the title of the app bar based on the selected index of the bottom navigation bar.
    - If the selected index is 0, the title is 'Helvetica', 
    - If it's 1, the title is 'Notifications', 
    - And if it's 2, the title is 'Profile'. */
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
        items: const [ /* ENHANCEMENT 3:
        - These are the items in the bottom navigation bar, each with an icon and a label. 
        - The first item is for the home/newsfeed screen, the second for notifications, and the third for the profile screen. */
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.notifications), label: 'Notifications'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
