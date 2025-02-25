import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'signin_screen.dart';

void main() => runApp(SettingsScreenss());

class SettingsScreenss extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Settings Screen',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: SettingsScreen(),
    );
  }
}

class SettingsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Settings'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back), // Back button
          onPressed: () {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    HomeScreens(), // Navigate to HomeScreen, ensure you've defined it
              ),
              (route) => false, // Remove all previous routes
            );
          },
        ),
      ),
      body: ListView(
        children: [
          ListTile(
            leading: Icon(Icons.account_circle),
            title: Text('Account'),
            onTap: () {
              // Navigate to Account screen or perform action
            },
          ),
          ListTile(
            leading: Icon(Icons.lock),
            title: Text('Privacy'),
            onTap: () {
              // Navigate to Privacy screen or perform action
            },
          ),
          ListTile(
            leading: Icon(Icons.contact_mail),
            title: Text('Contact us'),
            onTap: () {
              // Navigate to Contact Us screen or perform action
            },
          ),
          ListTile(
            leading: Icon(Icons.help),
            title: Text('Help'),
            onTap: () {
              // Navigate to Help screen or perform action
            },
          ),
          ListTile(
            leading: Icon(Icons.info),
            title: Text('About us'),
            onTap: () {
              // Navigate to About Us screen or perform action
            },
          ),
          ListTile(
            leading: Icon(Icons.star_rate),
            title: Text('Rate us'),
            onTap: () {
              // Navigate to Rate Us screen or perform action
            },
          ),
          Divider(), // Optional divider
          ListTile(
            leading: Icon(Icons.logout),
            title: Text('Logout'),
            onTap: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                    builder: (context) => MyApp()), // Navigate to HomeScreen
                (Route<dynamic> route) => false, // Remove all previous routes
              );
            },
          ),
        ],
      ),
    );
  }
}
