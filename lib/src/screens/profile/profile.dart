import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            SizedBox(height: 20),

            CircleAvatar(radius: 50, child: Icon(Icons.person, size: 50)),

            SizedBox(height: 20),

            Text(
              "Ammu Vijayan",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            Text(
              "Flutter Developer",
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),

            SizedBox(height: 30),

            ListTile(
              title: Text("Email"),
              subtitle: Text("ammu@example.com"),
              leading: Icon(Icons.email),
            ),

            ListTile(
              title: Text("Phone"),
              subtitle: Text("9876543210"),
              leading: Icon(Icons.phone),
            ),
          ],
        ),
      ),
    );
  }
}
