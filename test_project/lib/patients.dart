import 'package:flutter/material.dart';

class Patients extends StatefulWidget {
  const Patients({super.key});

  @override
  State<Patients> createState() => _PatientsState();
}

class _PatientsState extends State<Patients> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Patients",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text('0 Patients',
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 12,
                )),
          ],
        ),
        centerTitle: false,
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 12.0),
            child: Icon(Icons.upload, color: Colors.black),
          ),
          Padding(
            padding: EdgeInsets.only(right: 12.0),
            child: Container(
                height: 30,
                width: 30,
                decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(8.0)),
                child: Icon(Icons.add, color: Colors.white)),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextFormField(
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search),
                suffixIcon: Icon(Icons.filter_list),
                hintText: 'Search patients',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey[200],
              ),
            ),
            SizedBox(height: 20),
            _tileCard("All Patients", Icons.people_alt_sharp, "0 Patients",
                'sdadasdad'),
            _tileCard("Taha", Icons.people_alt_sharp, "0 Patients", "asdadas"),
            _tileCard("hello", Icons.people_alt_sharp, "0 Patients", 'sdas'),
            _tileCard(
                "All Patients", Icons.people_alt_sharp, "0 Patients", 'asdasd'),

            // Padding(
            //   padding: const EdgeInsets.all(12.0),
            //   child: Row(
            //     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            //     children: [
            //       ElevatedButton(
            //           style: ElevatedButton.styleFrom(
            //             shape: RoundedRectangleBorder(
            //                 borderRadius: BorderRadius.circular(8)),
            //             backgroundColor: Colors.blue,
            //           ),
            //           onPressed: () {},
            //           child: Text(
            //             'Active Only',
            //             style: TextStyle(color: Colors.white),
            //           )),
            //       ElevatedButton(
            //           style: ElevatedButton.styleFrom(
            //             shape: RoundedRectangleBorder(
            //                 borderRadius: BorderRadius.circular(8)),
            //             backgroundColor: Colors.white,
            //           ),
            //           onPressed: () {},
            //           child: Text(
            //             'Bulk Import',
            //             style: TextStyle(color: Colors.black),
            //           )),
            //     ],
            //   ),
            // ),
            // SizedBox(height: 90),
            // Center(
            //     child:
            //         Icon(Icons.people_alt_sharp, size: 100, color: Colors.black)),
            // Center(
            //   child: Text(
            //     "No patients Found",
            //     style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            //   ),
            // ),
            // Center(
            //   child: Text(
            //     "Add patients to get started",
            //     // style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            //   ),
            // ),
            // SizedBox(height: 20),
            // Center(
            //   child: ElevatedButton(
            //       style: ElevatedButton.styleFrom(
            //         shape: RoundedRectangleBorder(
            //             borderRadius: BorderRadius.circular(8)),
            //         backgroundColor: Colors.blue,
            //       ),
            //       onPressed: () {},
            //       child: Text(
            //         'Add Patient',
            //         style: TextStyle(color: Colors.white),
            //       )),
            // ),
          ],
        ),
      ),
    );
  }

  Widget _tileCard(String title, IconData icon, String subtitle, String _sub) {
    return ListTile(
      isThreeLine: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey.shade300),
      ),
      tileColor: Colors.white,
      title: Text(title,
          style: TextStyle(fontWeight: FontWeight.w500, color: Colors.black)),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.person,
                color: Colors.black,
                size: 15,
              ),
              Text(_sub, style: TextStyle(fontSize: 12, color: Colors.grey)),
            ],
          ),
          SizedBox(height: 5),
          Row(
            children: [
              Icon(
                Icons.location_pin,
                color: Colors.black,
                size: 15,
              ),
              Text(subtitle,
                  style: TextStyle(fontSize: 12, color: Colors.grey)),
            ],
          ),
        ],
      ),
      onTap: () {},
    );
  }
}
