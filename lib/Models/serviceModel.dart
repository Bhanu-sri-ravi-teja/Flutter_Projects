import 'package:demo/screens/agri/screens/agriculture_info.dart';
import 'package:demo/screens/services/agriculture.dart';
import 'package:demo/screens/services/events.dart';
import 'package:demo/screens/services/Health/health.dart';
import 'package:flutter/material.dart';

class ServiceModel {
  final String title;
  final String subtitle;
  final String image;
  final Widget? destination;
  final bool isTall;
  final Color color;

  ServiceModel({
    required this.title,
    required this.subtitle,
    required this.image,
    required this.color,
    this.destination,
    this.isTall = false,
  });
}

final List<ServiceModel> services = [
  ServiceModel(
    title: 'Health Support',
    subtitle: 'Motor, Health & more',
    image: 'assets/Assets/doctor.png',
    isTall: true,
    destination: Health(),
    color: const Color.fromARGB(255, 132, 178, 198),
  ),
  ServiceModel(
    title: 'Agriculture Info',
    subtitle: 'Personal, Gold and More',
    image: 'https://cdn-icons-png.freepik.com/512/3227/3227831.png',
    destination: AgricultureInfoScreen(),
    color: const Color.fromARGB(255, 157, 198, 132),
  ),
  ServiceModel(
    title: 'Events',
    subtitle: 'Save Daily, Gold SIP',
    image: 'https://cdn-icons-png.freepik.com/512/9281/9281826.png',
    destination: Events(),
    color: const Color.fromARGB(255, 178, 132, 198),
    isTall: true,
  ),
  ServiceModel(
    title: 'Alerts',
    subtitle: 'Save Daily, Gold SIP',
    image: 'https://cdn-icons-png.freepik.com/512/9281/9281826.png',
    destination: AlertDialog(),
    color: const Color.fromARGB(255, 132, 198, 179),
  ),
];
