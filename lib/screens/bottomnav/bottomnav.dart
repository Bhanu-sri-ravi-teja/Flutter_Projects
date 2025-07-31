import 'package:demo/screens/bottomnav/community.dart';
import 'package:demo/screens/bottomnav/homepage.dart';
import 'package:demo/screens/bottomnav/profile.dart';
import 'package:demo/screens/bottomnav/updates/home/update_home.dart';
import 'package:flutter/material.dart';
import 'package:convex_bottom_bar/convex_bottom_bar.dart';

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
        height: 80,
        child:
        // BottomNavigationBar(
        //   backgroundColor: Colors.white,
        //   showUnselectedLabels: false,
        //   currentIndex: selectedindex,
        //   selectedLabelStyle: TextStyle(
        //     fontSize: 15,
        //     fontWeight: FontWeight.bold,
        //   ),
        //   selectedItemColor: const Color.fromARGB(255, 13, 14, 15),
        //   onTap: navigation,
        //   type: BottomNavigationBarType.fixed,
        //   items: [
        //     BottomNavigationBarItem(
        //       icon: Icon(Icons.home_outlined, size: 29),
        //       label: 'Home',
        //     ),
        //     BottomNavigationBarItem(
        //       icon: Icon(Icons.newspaper_outlined, size: 29),
        //       label: 'Updates',
        //     ),
        //     BottomNavigationBarItem(
        //       icon: Icon(Icons.group, size: 29),
        //       label: 'Community',
        //     ),
        //     BottomNavigationBarItem(
        //       icon: Icon(Icons.person, size: 29),
        //       label: 'More',
        //     ),
        //   ],
        // ),
        ConvexAppBar(
          backgroundColor: Color.fromARGB(255, 243, 242, 231),
          activeColor: Colors.black12,
          color: Colors.black,
          elevation: 0,
          // curveSize: 90,
          initialActiveIndex: selectedindex,
          height: 46,
          onTap: navigation,
          style: TabStyle.reactCircle,
          top: -25,

          items: [
<<<<<<< HEAD
          TabItem(icon: Icon(Icons.home_outlined, size: 29),title: 'Home' ),
          TabItem(icon: Icon(Icons.newspaper_outlined, size: 29),title: 'Updates'),
          TabItem(icon: Icon(Icons.group, size: 29),title: 'Community',),
          TabItem(icon: Icon(Icons.person, size: 29),title: 'More',)
        ])  
=======
            TabItem(
              icon: Icon(
                selectedindex == 0 ? Icons.home : Icons.home_outlined,
                size: 29,
              ),
              title: selectedindex == 0 ? 'Home' : "",
            ),
            TabItem(
              icon: Icon(
                selectedindex == 1 ? Icons.newspaper : Icons.newspaper_outlined,
                size: 29,
              ),
              title: selectedindex == 1 ? 'Updates' : "",
            ),
            TabItem(
              icon: Icon(
                selectedindex == 2 ? Icons.group : Icons.group_outlined,
                size: 29,
              ),
              title: selectedindex == 2 ? 'Community' : "",
            ),
            TabItem(
              icon: Icon(
                selectedindex == 3 ? Icons.person : Icons.person_outline,
                size: 29,
              ),
              title: selectedindex == 3 ? 'More' : "",
            ),
          ],
        ),
>>>>>>> ee13322 (Weather)
      ),
      body: Center(child: pages[selectedindex]),
    );
  }
}
