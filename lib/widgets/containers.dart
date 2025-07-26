import 'package:demo/Models/serviceModel.dart';
import 'package:flutter/material.dart';

class ServiceContainer extends StatelessWidget {
  final ServiceModel service;

  const ServiceContainer({
    required this.service,
    super.key,
  });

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
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color.fromARGB(255, 189, 189, 189)),
        ),
        child: Stack(
          children: [
            Visibility(
              visible: false,
              child: ClipRRect(
              
              borderRadius: BorderRadius.circular(12),
              
              child: Image(image: NetworkImage('assets/Assets/Container_Background.png'),fit: BoxFit.cover,width: 300,),),),
            Visibility(
              visible: false  ,
              child: Positioned(
              top: 5,
              right: 5,
              child: Image.network(service.image, height: 60),
            ),),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(service.title,
                      style:
                          const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  // Text(service.subtitle,
                  //     style: const TextStyle(fontSize: 13, color: Colors.grey)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
