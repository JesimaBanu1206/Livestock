import 'package:flutter/material.dart';
import 'home_screen.dart'; // Import the HomeScreen

void main() {
  runApp(CommunityScreenss());
}

class CommunityScreenss extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Livestock Community',
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      home: BottomNavScreen(),
    );
  }
}

class BottomNavScreen extends StatefulWidget {
  @override
  _BottomNavScreenState createState() => _BottomNavScreenState();
}

class _BottomNavScreenState extends State<BottomNavScreen> {
  int _selectedIndex = 1; // Start with CommunityPage selected

  // List of pages to display based on selected index
  static final List<Widget> _pages = [
    Center(child: Text('Home Page')), // Placeholder for Home Page
    CommunityPage(), // Actual Community Page
    Center(child: Text('Livestock Page')), // Placeholder for Livestock Page
    Center(child: Text('Marketplace Page')), // Placeholder for Marketplace Page
    Center(child: Text('Settings Page')), // Placeholder for Settings Page
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index; // Update the selected index
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex], // Display the selected page
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex, // Highlight the selected index
        onTap: _onItemTapped, // Handle taps on the bottom navigation
        selectedItemColor:
            Colors.green, // Set selected item color to green for Community
        unselectedItemColor: Colors.black, // Set unselected item color to black
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home, color: Colors.black),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.groups,
              color: _selectedIndex == 1
                  ? Colors.green
                  : Colors.black, // Set community icon color
            ),
            label: 'Community',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.pets, color: Colors.black), // Livestock icon
            label: 'Livestock',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.store, color: Colors.black), // Marketplace icon
            label: 'Marketplace',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings, color: Colors.black), // Settings icon
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}

class CommunityPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF4CAF50), // Set AppBar color to #4CAF50
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                  builder: (context) =>
                      HomeScreens()), // Navigate to HomeScreen
              (Route<dynamic> route) => false, // Remove all previous routes
            );
          },
        ),
        title: Text('Livestock Community'), // Title of the Community Page
      ),
      body: Container(
        color: Colors.lightGreen[50],
        child: ListView(
          children: [
            _buildUpdateCard(
              title: 'Health Tips for Cattle',
              description:
                  'Ensure your cattle have access to clean water and regular health checkups.',
              icon: Icons.health_and_safety,
            ),
            _buildUpdateCard(
              title: 'Market Updates',
              description:
                  'Livestock prices have increased by 5% this week in the local market.',
              icon: Icons.attach_money,
            ),
            _buildUpdateCard(
              title: 'Insemination Schedule',
              description: 'Next insemination cycle starts on January 15th.',
              icon: Icons.calendar_today,
            ),
            _buildUpdateCard(
              title: 'Disease Alert',
              description:
                  'There is a reported outbreak of foot-and-mouth disease in the nearby area. Take precautions!',
              icon: Icons.warning,
              isAlert: true,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Action to add new updates
          print('Add new update clicked'); // Placeholder action
        },
        child: Icon(Icons.add), // FAB with add icon
      ),
    );
  }

  // Helper method to build update cards
  Widget _buildUpdateCard({
    required String title,
    required String description,
    required IconData icon,
    bool isAlert = false,
  }) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: isAlert ? Colors.red[100] : Colors.white,
      child: ListTile(
        leading: Icon(icon, color: isAlert ? Colors.red : Colors.green),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: isAlert ? Colors.red : Colors.black,
          ),
        ),
        subtitle: Text(description),
      ),
    );
  }
}
