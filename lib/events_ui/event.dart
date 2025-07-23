import 'package:demo/events_ui/admin.dart';
import 'package:demo/events_ui/committee.dart';
import 'package:demo/events_ui/village_dashboard.dart';
import 'package:flutter/material.dart';



class HomeScreenPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[50],
      appBar: AppBar(title: Text('Event Management App')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Select Your Role',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 30),
            _roleTile(context, 'Villager', Icons.people, Colors.green, VillagerDashboard()),
            SizedBox(height: 20),
            _roleTile(context, 'Committee', Icons.groups, Colors.orange, CommitteeDashboard()),
            SizedBox(height: 20),
            _roleTile(context, 'Admin', Icons.admin_panel_settings, Colors.red, AdminDashboard()),
          ],
        ),
      ),
    );
  }

  Widget _roleTile(BuildContext context, String title, IconData icon, Color color, Widget screen) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => screen),
      ),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: color.withOpacity(0.1),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 30, color: color),
              SizedBox(width: 15),
              Text(title, style: TextStyle(fontSize: 20, color: color)),
            ],
          ),
        ),
      ),
    );
  }
}
