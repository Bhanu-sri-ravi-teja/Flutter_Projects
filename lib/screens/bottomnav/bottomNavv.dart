import 'package:demo/screens/bottomnav/community.dart';
import 'package:demo/screens/bottomnav/homepage.dart';
import 'package:demo/screens/bottomnav/profile.dart';
import 'package:demo/screens/bottomnav/updates/home/update_home.dart';
import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

class GoogleNav extends StatefulWidget {
  const GoogleNav({super.key});

  @override
  State<GoogleNav> createState() => _GoogleNavState();
}

class _GoogleNavState extends State<GoogleNav> {
  final List pages = [HomePage(), UpdateHome(), Community(), Profile()];
  int activeIndex = 0;
  @override
  @override
Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: const Color.fromARGB(255, 243, 246, 244),
    bottomNavigationBar: Container(
      decoration: BoxDecoration(
        color: Colors.transparent,
      ),
      padding: const EdgeInsets.only(left: 18, right: 18, top: 8, bottom: 16),
      child: GNav(  
        backgroundColor: Colors.transparent,
        color: Colors.blueGrey,
        activeColor: Color.fromARGB(255, 17, 59, 24),
        tabBackgroundColor: Colors.green.shade200,
        gap: 8,
        padding: const EdgeInsets.all(12),
        textStyle: TextStyle(color: Color.fromARGB(255, 17, 59, 24)),
        onTabChange: (val) {
          setState(() {
            activeIndex = val;
          });
        },
        tabs: const [
          GButton(icon: Icons.home_outlined, text: 'Home'),
          GButton(icon: Icons.newspaper_outlined, text: 'Updates'),
          GButton(icon: Icons.group_outlined, text: 'Community'),
          GButton(icon: Icons.person_outline, text: 'Profile'),
        ],
      ),
    ),
    body: pages[activeIndex],
  );
}
}
