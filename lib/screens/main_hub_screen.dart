import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import 'home_screen.dart'; // Student home
import 'faculty_home_screen.dart'; // Faculty home
import 'lms_screen.dart';
import 'notice_board_screen.dart';
import 'profile_screen.dart';
import '../models/app_user.dart';
import '../widgets/app_drawer.dart';
import '../utils/app_colors.dart';

class MainHubScreen extends StatefulWidget {
  const MainHubScreen({super.key});

  @override
  _MainHubScreenState createState() => _MainHubScreenState();
}

class _MainHubScreenState extends State<MainHubScreen> {
  int _studentPageIndex = 0;

  // Titles for the AppBar that will change with the selected tab
  static const List<String> _studentAppBarTitles = [
    'Home',
    'Courses',
    'Notice Board',
    'Account',
  ];

  static const List<Widget> _studentPages = <Widget>[
    HomeScreen(),
    LmsScreen(),
    NoticeBoardScreen(),
    ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _studentPageIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final user = Provider.of<AuthProvider>(context).user;

    if (user == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    // **THE FIX:** The Scaffold, AppBar, and Drawer are now defined here for BOTH roles.
    // The only difference is the body and bottomNavigationBar.
    return Scaffold(
      drawer: const AppDrawer(),
      appBar: AppBar(
        // The title is now dynamic for both roles
        title: Text(user.role == UserRole.student
            ? _studentAppBarTitles[_studentPageIndex]
            : 'Faculty Dashboard'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: user.role == UserRole.student
          ? IndexedStack(
        index: _studentPageIndex,
        children: _studentPages,
      )
          : const FacultyHomeScreen(), // Faculty gets their dedicated home screen
      bottomNavigationBar: user.role == UserRole.student
          ? BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.book_rounded), label: 'Courses'),
          BottomNavigationBarItem(icon: Icon(Icons.campaign_rounded), label: 'Notices'),
          BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: 'Profile'),
        ],
        currentIndex: _studentPageIndex,
        selectedItemColor: Theme.of(context).colorScheme.primary,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
      )
          : null, // No bottom navigation for faculty
    );
  }
}

