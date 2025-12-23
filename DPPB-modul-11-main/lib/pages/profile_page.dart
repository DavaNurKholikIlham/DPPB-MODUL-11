import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  final bool isTab;

  const ProfilePage({super.key, this.isTab = true});

  @override
  Widget build(BuildContext context) {
    Widget textSection = Container(
      padding: const EdgeInsets.all(48.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Center(
            child: CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage('assets/images/profil.png'),
            ),
          ),
          SizedBox(height: 20),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "@haikal@gmail.com",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                Text(
                  "Muhammad Haikal",
                  style: TextStyle(fontSize: 16),
                ),
                SizedBox(height: 14),
                Text(
                  "nim: 707012400003",
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );

    return textSection; 
  }
}