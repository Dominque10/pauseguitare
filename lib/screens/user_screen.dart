import 'package:flutter/material.dart';
import 'package:pauseguitare/pages/user/favorites_page.dart';
import 'package:pauseguitare/pages/user/notifications_page.dart';
import 'package:pauseguitare/widgets/shared/bottom_navbar.dart';
import 'package:pauseguitare/widgets/shared/navbar.dart';

class UserScreen extends StatelessWidget {
  const UserScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: Navbar(
          isHome: false,
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.favorite), text: 'Favoris'),
              Tab(icon: Icon(Icons.notifications), text: 'Notifications'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            FavoritesPage(),
            NotificationsPage(),
          ],
        ),
        bottomNavigationBar: const BottomNavbar(),
      ),
    );
  }
}