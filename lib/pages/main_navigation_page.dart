import 'package:flutter/material.dart';
import 'dashboard_page.dart';
import 'room_page.dart';
import 'profile_page.dart';

class MainNavigationPage extends StatelessWidget {
  const MainNavigationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3, // Minimal 3 tab sesuai Soal 1
      child: Scaffold(
        body: const TabBarView(
          children: [
            DashboardPage(), // Tab 1: Home / Dashboard
            RoomPage(),      // Tab 2: Ruangan / Activity
            ProfilePage(),   // Tab 3: Account / Profile (/api/user)
          ],
        ),
        bottomNavigationBar: Container(
          color: Colors.white,
          child: const TabBar(
            labelColor: Colors.green,
            unselectedLabelColor: Colors.grey,
            indicatorColor: Colors.green,
            tabs: [
              Tab(icon: Icon(Icons.home), text: 'Home'),
              Tab(icon: Icon(Icons.meeting_room), text: 'Ruangan'),
              Tab(icon: Icon(Icons.person), text: 'Account'),
            ],
          ),
        ),
      ),
    );
  }
}