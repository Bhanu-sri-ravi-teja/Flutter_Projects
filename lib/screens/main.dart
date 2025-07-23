import 'package:demo/screens/bottomnav/bottomnav.dart';
import 'package:flutter/material.dart';

// removed the imports

void main() {
  //runApp(DevicePreview(builder: (context) => MyApp(),));
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Bottomnav(), debugShowCheckedModeBanner: false);
  }
}
