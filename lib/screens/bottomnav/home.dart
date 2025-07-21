import 'package:demo/screens/services/agriculture.dart';
import 'package:demo/screens/bottomnav/community.dart';
import 'package:demo/screens/bottomnav/more.dart';
import 'package:demo/screens/bottomnav/updates.dart';
import 'package:demo/screens/services/events.dart';
import 'package:demo/screens/services/health.dart';
import 'package:demo/screens/services/market.dart';
import 'package:demo/screens/services/moreservices.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:intl/intl.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  DateTime now = DateTime.now();
  int _selectedindex = 2;
  final List pages = [HomeScreen(), Updates(), Community(), More()];
  
  String formattedDate = DateFormat('d MMMM , EEEE').format(DateTime.now());
  


  
  void navigation(index) {
    setState(() {
      _selectedindex = index;
      return pages[_selectedindex] = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: double.infinity,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,

          end: Alignment.bottomRight,
          colors: [
            Colors.yellow.shade300,
            Colors.yellow.shade100,
            
            Colors.blue.shade200,
            //Colors.yellow.shade200
          ],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          automaticallyImplyLeading: false,
          title: Text(
            "Good Morning, Kiran",
            style: GoogleFonts.poppins(textStyle: TextStyle(fontSize: 19)),
          ),
          actions: [
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.notifications_none_outlined),
            ),

            SizedBox(width: 18),
            CircleAvatar(child: Container(child: Icon(Icons.person))),
            SizedBox(width: 22),
          ],
        ),
        body: ListView(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Container(
                height: 400,
                width: double.infinity,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/cloudy.png'),
                    fit: BoxFit.cover,
                  ),
                  borderRadius: BorderRadius.circular(50),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      top: 18,
                      left: 10,
                      child: Text(("   "+"$formattedDate "),
                        
                        style: GoogleFonts.poppins(
                          textStyle: TextStyle(fontSize: 19),
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 20,
                        ),
                      ),
                    ),

                    Positioned(
                      bottom: 18,
                      right: 50,
                      child: Text(
                        " More",
                        style: GoogleFonts.poppins(
                          textStyle: TextStyle(fontSize: 19),
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 20,
                        ),
                      ),
                    ),

                    Positioned(
                      top: 50,
                      right: 10,
                      child: Text(
                        " 24°C",
                        style: GoogleFonts.poppins(
                          textStyle: TextStyle(fontSize: 50),
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 70,
                        ),
                      ),
                    ),

                    Positioned(
                      top: 130,
                      right: 10,
                      child: Text(
                        " Cloudy",
                        style: GoogleFonts.poppins(
                          textStyle: TextStyle(fontSize: 50),
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 30,
                        ),
                      ),
                    ),

                    Positioned(
                      top: 50,
                      left: 10,
                      child: Text(
                        "   Tuni",
                        style: GoogleFonts.poppins(
                          textStyle: TextStyle(fontSize: 50),
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 20,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 10),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "     Services",
                style: GoogleFonts.poppins(
                  textStyle: TextStyle(fontSize: 50),
                  color: const Color.fromARGB(255, 0, 0, 0),
                  fontWeight: FontWeight.w600,
                  fontSize: 20,
                ),
              ),
            ),
            SizedBox(height: 10),
            // Add this inside your ListView after the "Services" text
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Container(
                height: 350,

                child: StaggeredGrid.count(
                  
                  crossAxisCount: 4,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  children: [
                    
                    StaggeredGridTile.count(
                      crossAxisCellCount: 2,
                      mainAxisCellCount: 1.3,
                      child: GestureDetector(
                        onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => Agriculture(),));
                  },
                        child: customBox('Agriculture', 'assets/images/agri.png')),
                    ),
                    StaggeredGridTile.count(
                      crossAxisCellCount: 2,
                      mainAxisCellCount: 1.3,
                      child: GestureDetector(
                        onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => Events(),));
                  },
                        child: customBox('Events', 'assets/images/events.png')),
                    ),
                    // Market
                    StaggeredGridTile.count(
                      crossAxisCellCount: 2,
                      mainAxisCellCount: 1.2,
                      child: GestureDetector(
                        onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => Market(),));
                  },
                        child: customBox('Market', 'assets/images/market.png')),
                    ),
                
                    StaggeredGridTile.count(
                      crossAxisCellCount: 2,
                      mainAxisCellCount: 2.5,
                      child: GestureDetector(
                        onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => Moreservices(),));
                  },
                        child: customBox('More', 'assets/images/more.png')),
                    ),
                    StaggeredGridTile.count(
                      crossAxisCellCount: 2,
                      mainAxisCellCount: 1.2,
                      child: GestureDetector(
                        onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => Health(),));
                  },
                        child: customBox('Health', 'assets/images/health.png')),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget customBox(String title, String img) {
    return Container(

      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(img),fit: BoxFit.cover),
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black,width: 0),
      ),
      child: Align(
        alignment: Alignment.bottomCenter,
        child: Text(
          title,
          style: GoogleFonts.poppins(
            textStyle: TextStyle(fontSize: 50),
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
      ),
    );
  }
}
