import 'package:demo/screens/bottomnav/community.dart';
import 'package:demo/screens/bottomnav/homepage.dart';
import 'package:demo/screens/bottomnav/more.dart';
import 'package:demo/screens/bottomnav/profile.dart';
import 'package:demo/screens/bottomnav/updates/home/update_home.dart';
import 'package:flutter/material.dart';

class Bottomnav extends StatefulWidget {
  const Bottomnav({super.key});

  @override
  State<Bottomnav> createState() => _BottomnavState();
}

class _BottomnavState extends State<Bottomnav> {
  var selectedindex = 0;
  void navigation(int index) {
    setState(() {
      selectedindex = index;
    });
  }

  final List pages = [HomePage(), UpdateHome(), Community(), Profile()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: SizedBox(
        height: 100,
        child: BottomNavigationBar(
          backgroundColor: Colors.white,
          showUnselectedLabels: false,
          currentIndex: selectedindex,
          selectedLabelStyle: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
          ),

          selectedItemColor: const Color.fromARGB(255, 13, 14, 15),
          onTap: navigation,
          type: BottomNavigationBarType.fixed,
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined, size: 29),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.newspaper_outlined, size: 29),
              label: 'Updates',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.group, size: 29),
              label: 'Community',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person, size: 29),
              label: 'More',
            ),
          ],
        ),
      ),
      body: Center(child: pages[selectedindex]),
    );
  }
}
