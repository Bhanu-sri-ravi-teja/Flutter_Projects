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
  int active_index = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(left: 18,right: 18,top: 8,bottom: 16),
        child: GNav(
          padding: EdgeInsets.all(12),
          tabBackgroundColor: Colors.green.shade200,
          color: Colors.blueGrey,
          backgroundColor: Colors.transparent,
          gap: 8,
          textStyle: TextStyle(color: Colors.green.shade900),
          onTabChange: (val){
            setState(() {
              active_index = val;
            });
          },
          
          tabs: [
            GButton(
              icon: Icons.home_outlined, 
              text: 'Home',
              iconActiveColor: Colors.green.shade800,
            ),
            GButton(
              icon: Icons.newspaper_outlined, 
              text: 'Updates',
              iconActiveColor: Colors.green.shade800,
            ),
            GButton(
              icon: Icons.group_outlined, 
              text: 'Community',
              iconActiveColor: Colors.green.shade800,
            ),
            GButton(
              icon: Icons.person_outline, 
              text: 'Profile',
              iconActiveColor: Colors.green.shade800,
            )
          ],
        ),
      ),
      body: Center(child: pages[active_index]),
    );
  }
}
