import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeVisitManager extends StatefulWidget {
  const HomeVisitManager({Key? key}) : super(key: key);

  @override
  State<HomeVisitManager> createState() => _HomeVisitManagerState();
}

class _HomeVisitManagerState extends State<HomeVisitManager> {
  // int _selectedIndex = 0;

  // void _onItemTapped(int index) {
  //   setState(() {
  //     _selectedIndex = index;
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: Row(
          children: [
            Image.asset(
                'assests/WhatsApp Image 2025-08-22 at 10.20.11 PM_prev_ui.png',
                height: 50),
            SizedBox(width: 2),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "CureWay",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text("Home Visit Manager",
                    style: TextStyle(color: Colors.grey, fontSize: 12)),
                // const SizedBox(height: 20),
              ],
            ),
          ],
        ),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Overview Section
            const Text("Today's Overview",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Row(
              children: [
                _overviewCard1(
                  "0",
                  "Total Patients",
                ),
                const SizedBox(width: 12),
                _overviewCard1(
                  "0",
                  "Routes Created",
                ),
                const SizedBox(width: 12),
                _overviewCard1(
                  "0",
                  "Total Visits",
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Quick Actions Section
            const Text("Quick Actions",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            _tileCard("Add Patient", Icons.add, Colors.green,
                'Add a new patient to your list'),
            SizedBox(height: 10),
            _tileCard("Add Patient", Icons.add, Colors.white,
                'Add a new patient to your list'),
            SizedBox(height: 10),
            _tileCard("Add Patient", Icons.add, Colors.white,
                'Add a new patient to your list'),

            SizedBox(height: 20),
            const Text("Browse",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            SizedBox(height: 20),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.2,
              children: [
                _actionCard("View Patients", Icons.person_outline),
                _actionCard("View Routes", Icons.location_on),
              ],
            ),
            SizedBox(height: 20),
            const Text("Resent Activities",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            SizedBox(height: 20),
            Container(
              height: 200,
              width: Get.width,
              decoration: BoxDecoration(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(Icons.local_activity_outlined,
                        size: 50, color: Colors.grey.shade300),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text("No recent activities",
                          style: TextStyle(
                              fontSize: 14,
                              color: Colors.black,
                              fontWeight: FontWeight.bold)),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(2.0),
                      child: Text("Start by adding patients or creating routes",
                          style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey.shade400,
                              fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _overviewCard(String count, String title, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Column(
          children: [
            Icon(icon, size: 30, color: Colors.blue),
            const SizedBox(height: 8),
            Text(count,
                style:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            Text(title, style: const TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }

  Widget _overviewCard1(
    String count,
    String title,
  ) {
    return Container(
      height: 120,
      width: 100,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        children: [
          Text(count,
              style:
                  const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          Text(title,
              style: const TextStyle(
                  fontSize: 12,
                  color: Colors.black,
                  fontWeight: FontWeight.bold)),
          Text(title,
              style: const TextStyle(
                fontSize: 10,
                color: Colors.grey,
              )),
        ],
      ),
    );
  }

  Widget _actionCard(String title, IconData icon) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 28, color: Colors.green),
            const SizedBox(height: 8),
            Text(title,
                textAlign: TextAlign.center,
                style: const TextStyle(fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }

  Widget _tileCard(String title, IconData icon, Color? color, String subtitle) {
    return ListTile(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey.shade300),
      ),
      tileColor: color ?? Colors.white,
      leading: Container(
          height: 35,
          width: 35,
          decoration: BoxDecoration(
              color: Colors.green.shade200,
              borderRadius: BorderRadius.circular(8)),
          child: Icon(icon,
              size: 28,
              color: color == Colors.green ? Colors.white : Colors.green)),
      title: Text(title,
          style: TextStyle(
              fontWeight: FontWeight.w500,
              color: color == Colors.green ? Colors.white : Colors.black)),
      // trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      subtitle: Text(subtitle,
          style: TextStyle(
              fontSize: 12,
              color: color == Colors.green ? Colors.white : Colors.grey)),
      onTap: () {},
    );
  }
}
