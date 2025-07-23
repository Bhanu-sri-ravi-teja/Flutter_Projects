import 'package:flutter/material.dart';

class VillagerDashboard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green[50],
      appBar: AppBar(title: Text('Villager Dashboard')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            _dashboardCard(
              context,
              title: 'Contribute Funds',
              icon: Icons.volunteer_activism,
              color: Colors.green,
              onTap: () {},
            ),
            SizedBox(height: 20),
            _dashboardCard(
              context,
              title: 'View Receipts',
              icon: Icons.receipt_long,
              color: Colors.blue,
              onTap: () {},
            ),
            SizedBox(height: 20),
            _dashboardCard(
              context,
              title: 'Track Fund Usage',
              icon: Icons.track_changes,
              color: Colors.deepPurple,
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }

  Widget _dashboardCard(BuildContext context,
      {required String title,
      required IconData icon,
      required Color color,
      required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 5,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Container(
          height: 100,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: color.withOpacity(0.1),
          ),
          child: Row(
            children: [
              SizedBox(width: 20),
              Icon(icon, size: 40, color: color),
              SizedBox(width: 20),
              Text(title, style: TextStyle(fontSize: 20, color: color)),
            ],
          ),
        ),
      ),
    );
  }
}
