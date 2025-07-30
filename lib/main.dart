import 'package:demo/claculator/home_page.dart';
import 'package:demo/events_ui/event.dart';
import 'package:demo/screens/bottomnav/bottomnav.dart';
import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import 'package:provider/provider.dart';
import 'package:demo/events_ui/contribution_data.dart';
import 'package:demo/events_ui/expenditure_data.dart';
import 'package:demo/events_ui/donor_data.dart';
import 'package:demo/events_ui/committee_member_data.dart';



// removed the imports

void main() {
  runApp(DevicePreview(builder: (context) => MyApp(),));
  // runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => ContributionData()),
        ChangeNotifierProvider(create: (context) => ExpenditureData()),
        ChangeNotifierProvider(create: (context) => DonorData()),
        ChangeNotifierProvider(create: (context) => CommitteeMemberData()),
      ],
      child: MaterialApp(home:HomeScreen(), debugShowCheckedModeBanner: false),
    );
  }
}
