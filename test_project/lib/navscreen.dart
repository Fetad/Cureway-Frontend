import 'package:flutter/material.dart';
import 'package:test_project/home.dart';
import 'package:test_project/patients.dart';
import 'package:test_project/routes.dart';
import 'package:test_project/setting.dart';

class HomeVisitManage extends StatefulWidget {
  const HomeVisitManage({Key? key}) : super(key: key);

  @override
  State<HomeVisitManage> createState() => _HomeVisitManagerState();
}

class _HomeVisitManagerState extends State<HomeVisitManage> {
  int _selectedIndex = 0;

  // Screens for each tab
  final List<Widget> _screens = [
    const HomeVisitManager(), // your home content
    const Patients(),
    const Routes(),
    const Setting(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: _screens[_selectedIndex], // Switches body based on selected index
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: "Patients"),
          BottomNavigationBarItem(
              icon: Icon(Icons.route_outlined), label: "Routes"),
          BottomNavigationBarItem(
              icon: Icon(Icons.settings), label: "Settings"),
        ],
      ),
    );
  }
}
