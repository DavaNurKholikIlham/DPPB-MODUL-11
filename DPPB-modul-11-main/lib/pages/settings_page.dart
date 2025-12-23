import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  final bool isTab;

  const SettingsPage({super.key, this.isTab = true});

  Widget buildSettingItem(String title, IconData icon) {
    return Column(
      children: [
        Row(
          children: [
            Icon(icon, size: 26),
            const SizedBox(width: 16),
            Text(title, style: const TextStyle(fontSize: 18)),
          ],
        ),
        const SizedBox(height: 16),
        const Divider(thickness: 1),
        const SizedBox(height: 16),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          buildSettingItem("Notifications", Icons.notifications),
          buildSettingItem("Privacy & Security", Icons.lock),
          buildSettingItem("Help & Support", Icons.help),
          buildSettingItem("About", Icons.info),
          buildSettingItem("Mode", Icons.dark_mode),
        ],
      ),
    );
  }
}