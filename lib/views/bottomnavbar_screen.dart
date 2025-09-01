import 'package:flutter/material.dart';
import 'package:wedding_app/views/venue_screen.dart';
import 'package:wedding_app/views/weddingplan_screen.dart';

class NavigationBarScreen extends StatefulWidget {
  const NavigationBarScreen({super.key});

  @override
  State<NavigationBarScreen> createState() => _NavigationBarScreenState();
}

class _NavigationBarScreenState extends State<NavigationBarScreen> {
  int selectedIndex = 0;
  // --------screens--------
  final List<Widget> _screens = [VenueScreen(), const WeddingPlannerScreen()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[selectedIndex],
      bottomNavigationBar: NavigationBar(
        backgroundColor: Colors.white,
        elevation: 0,
        selectedIndex: selectedIndex,
        indicatorColor: Colors.pink[50],
        onDestinationSelected: (value) {
          setState(() {
            selectedIndex = value;
          });
        },
        destinations: [
          NavigationDestination(
            icon: Icon(Icons.home, color: Colors.grey[600]),
            selectedIcon: Icon(Icons.home, color: Colors.pink[400]),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.schedule, color: Colors.grey[600]),
            selectedIcon: Icon(Icons.schedule, color: Colors.pink[400]),
            label: 'Planner',
          ),
        ],
      ),
    );
  }
}
