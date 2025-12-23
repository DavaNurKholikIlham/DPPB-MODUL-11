import 'package:flutter/material.dart';
import 'package:p11/pages/home_page.dart';
import 'package:p11/pages/profile_page.dart';
import 'package:p11/pages/settings_page.dart';

class TabBasePage extends StatelessWidget {
    const TabBasePage({super.key});

    @override
    Widget build(BuildContext context) {
      return DefaultTabController(
        length: 3, // Jumlah tab: Home, Profile, Settings
        child: Scaffold(
          // TabBarView akan menampilkan konten halaman yang sesuai
          body: const TabBarView(
            children: [
              HomePage(),
              // isTab=true untuk menunjukkan ini adalah tampilan dalam Tab
              ProfilePage(isTab: true), 
              SettingsPage(isTab: true),
              // tambahin laporan sama lokasi tar
            ],
          ),
          // Tab Bar ditempatkan di bagian bawah (Requirement: Nav Bar di bawah)
          bottomNavigationBar: const TabBar(
            indicatorColor: Colors.blue, 
            labelColor: Colors.blue,
            unselectedLabelColor: Colors.grey,
            tabs: [
              Tab(icon: Icon(Icons.home), text: 'Utama'),
              Tab(icon: Icon(Icons.person), text: 'Profil'),
              Tab(icon: Icon(Icons.settings), text: 'Pengaturan'),
            ],
          ),
        ),
      );
    }
  }