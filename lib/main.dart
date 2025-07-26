import 'package:demo/screens/bottomnav/bottomnav.dart';
import 'package:flutter/material.dart';
// ignore: depend_on_referenced_packages
import 'package:device_preview/device_preview.dart';

void main() {
  //runApp(DevicePreview(builder: (context) => MyApp(),));
  runApp(DevicePreview(builder: (context) => MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Bottomnav(), debugShowCheckedModeBanner: false);
  }
}
