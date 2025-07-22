

import 'package:demo/screens/bottomnav/bottomnav.dart';
import 'package:demo/screens/bottomnav/home.dart';
import 'package:demo/screens/login.dart';
import 'package:demo/screens/weather/weather.dart';
import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import 'package:demo/screens/splash.dart';

void main(){
  //runApp(DevicePreview(builder: (context) => MyApp(),));
runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Bottomnav(),
      debugShowCheckedModeBanner: false,
    );
  }
}       