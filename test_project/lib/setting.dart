import 'package:flutter/material.dart';

class Setting extends StatefulWidget {
  const Setting({super.key});

  @override
  State<Setting> createState() => _SettingState();
}

class _SettingState extends State<Setting> {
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
              "Settings",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text('Customize your app experience',
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 12,
                )),
          ],
        ),
        centerTitle: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Divider(),
            SizedBox(
              height: 10,
            ),
            Text('Appearance',
                style: TextStyle(
                  // color: Colors.grey[],
                  fontSize: 20,
                )),
            SizedBox(
              height: 10,
            ),
            Divider(),
            ListTile(
              leading: Icon(
                Icons.brightness_6,
                color: Colors.green,
              ),
              title: Text('Theme'),
              subtitle: Text(
                'Switch between Light and Dark mode',
                style: TextStyle(fontSize: 12),
              ),
              trailing: Switch(
                  activeColor: Colors.green, value: true, onChanged: (va) {}),
              onTap: () {
                // Handle theme change
              },
            ),
            Divider(),
            ListTile(
              leading: Icon(
                Icons.remove_red_eye,
                color: Colors.green,
              ),
              title: Text('High Contrast'),
              subtitle: Text(
                'Improve visibility with high contrast',
                style: TextStyle(fontSize: 12),
              ),
              trailing: Switch(
                  activeColor: Colors.green, value: true, onChanged: (va) {}),
              onTap: () {
                // Handle theme change
              },
            ),
            Divider(),
            ListTile(
              leading: Icon(
                Icons.font_download,
                color: Colors.green,
              ),
              title: Text('Large Font'),
              subtitle: Text(
                'Increse Text Size for better readability',
                style: TextStyle(fontSize: 12),
              ),
              trailing: Switch(
                  activeColor: Colors.green, value: true, onChanged: (va) {}),
              onTap: () {
                // Handle theme change
              },
            ),
            SizedBox(
              height: 10,
            ),
            Text('Connectivity',
                style: TextStyle(
                  // color: Colors.grey[],
                  fontSize: 20,
                )),
            SizedBox(
              height: 10,
            ),
            ListTile(
              leading: Icon(
                Icons.wifi,
                color: Colors.green,
              ),
              title: Text('Offline Mode'),
              subtitle: Text(
                'Wprk Without internet connection',
                style: TextStyle(fontSize: 12),
              ),
              trailing: Switch(
                  activeColor: Colors.green, value: true, onChanged: (va) {}),
              onTap: () {
                // Handle theme change
              },
            ),
            SizedBox(
              height: 10,
            ),
            Text('Defalt Settings',
                style: TextStyle(
                  // color: Colors.grey[],
                  fontSize: 20,
                )),
            SizedBox(
              height: 10,
            ),
            ListTile(
              leading: Icon(
                Icons.location_off,
                color: Colors.green,
              ),
              title: Text('Defalut Start Location'),
              subtitle: Text(
                "Not yet",
                style: TextStyle(fontSize: 12),
              ),
              // trailing: Switch(value: true, onChanged: (va) {}),
              onTap: () {
                // Handle theme change
              },
            ),
          ],
        ),
      ),
    );
  }
}
