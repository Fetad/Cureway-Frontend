import 'package:flutter/material.dart';

class Routes extends StatefulWidget {
  const Routes({super.key});

  @override
  State<Routes> createState() => _RoutesState();
}

class _RoutesState extends State<Routes> {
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
              "Routes",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text('0 Routes',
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
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Padding(
          //   padding: const EdgeInsets.all(12.0),
          //   child: TextFormField(
          //     decoration: InputDecoration(
          //       prefixIcon: Icon(Icons.search),
          //       hintText: 'Search patients',
          //       border: OutlineInputBorder(
          //         borderRadius: BorderRadius.circular(8.0),
          //         borderSide: BorderSide.none,
          //       ),
          //       filled: true,
          //       fillColor: Colors.grey[200],
          //     ),
          //   ),
          // ),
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
          //             '+ Create Route',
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
          //             'Optimize Routes',
          //             style: TextStyle(color: Colors.black),
          //           )),
          //     ],
          //   ),
          // ),
          SizedBox(height: 90),
          Center(
              child:
                  Icon(Icons.route_outlined, size: 100, color: Colors.black)),
          Center(
            child: Text(
              "No routes created yet",
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
          ),
          Center(
            child: Text(
              "Create your first route to get started",
              // style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(height: 20),
          Center(
            child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                  backgroundColor: Colors.green,
                ),
                onPressed: () {},
                child: Text(
                  'Add Patient',
                  style: TextStyle(color: Colors.white),
                )),
          ),
        ],
      ),
    );
  }
}
