import 'package:demo/Models/serviceModel.dart';
import 'package:flutter/material.dart';

class ServiceContainer extends StatelessWidget {
  final ServiceModel service;

  const ServiceContainer({required this.service, super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (service.destination != null) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => service.destination!),
          );
        }
      },
      child: Container(
        height: 110,
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 220, 227, 230),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade600),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 50,
                width: 50,
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.grey.shade100,
                ),
                child: Icon(service.icon, size: 30),
              ),
              SizedBox(height: 5,),
              Text(
                service.title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                  letterSpacing: 0.5,
                ),
              ),
              // Text(service.subtitle,
              //     style: const TextStyle(fontSize: 13, color: Colors.grey)),
            ],
          ),
        ),
      ),
    );
  }
}
