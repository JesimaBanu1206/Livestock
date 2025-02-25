import 'package:flutter/material.dart';

// Sample list of doctors
class Doctor {
  final String name;
  final String specialty;
  final String location;

  Doctor({required this.name, required this.specialty, required this.location});
}

class FindDoctorScreen extends StatefulWidget {
  @override
  _FindDoctorScreenState createState() => _FindDoctorScreenState();
}

class _FindDoctorScreenState extends State<FindDoctorScreen> {
  // Sample doctor list
  List<Doctor> doctors = [
    Doctor(
        name: 'Dr. Anil Kumar',
        specialty: 'Small animals and pets',
        location: 'Delhi, India'),
    Doctor(
        name: 'Dr. Vikas Agarwal',
        specialty: 'Small animal veterinarian',
        location: 'Bangalore, India'),
    Doctor(
        name: 'Dr. Pradeep M',
        specialty: 'Large animals and farm animal care ',
        location: 'Chennai, Tamil Nadu, India'),
    Doctor(
        name: 'Dr. Sudhir K Sharma',
        specialty: 'Animal husbandry and livestock',
        location: 'Mumbai, Maharashtra, India'),
    Doctor(
        name: 'Dr. Arvind Kumar',
        specialty: 'Small and large animal care ',
        location: 'Pune, Maharashtra, India'),
  ];

  // List to store search results
  List<Doctor> filteredDoctors = [];
  TextEditingController searchController = TextEditingController();
  int _selectedIndex = 0; // Track the selected index for the bottom navigation

  @override
  void initState() {
    super.initState();
    filteredDoctors = doctors;
  }

  // Function to filter doctors based on search query
  void _searchDoctors(String query) {
    setState(() {
      filteredDoctors = doctors.where((doctor) {
        return doctor.name.toLowerCase().contains(query.toLowerCase()) ||
            doctor.specialty.toLowerCase().contains(query.toLowerCase()) ||
            doctor.location.toLowerCase().contains(query.toLowerCase());
      }).toList();
    });
  }

  // Function to handle bottom navigation bar tap
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  // List of screens for each bottom navigation bar item
  List<Widget> _widgetOptions = <Widget>[
    FindDoctorScreen(), // Home Screen (same as current)
    Center(child: Text('Community')),
    Center(child: Text('Marketplace')),
    Center(child: Text('Settings')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Find Doctors'),
        backgroundColor: Color(0xFF4CAF50), // Setting the app bar color
        leading: IconButton(
          // Adding back button
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context); // Pop the current screen and go back
          },
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: searchController,
              onChanged: _searchDoctors,
              decoration: InputDecoration(
                labelText: 'Search for doctors',
                hintText: 'Enter name, specialty, or location',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: filteredDoctors.length,
                itemBuilder: (context, index) {
                  final doctor = filteredDoctors[index];
                  return Card(
                    margin: EdgeInsets.symmetric(vertical: 8),
                    child: ListTile(
                      title: Text(
                        doctor.name,
                        style: TextStyle(
                            fontWeight: FontWeight.bold), // Make name bold
                      ),
                      subtitle:
                          Text('${doctor.specialty} - ${doctor.location}'),
                      trailing: Icon(Icons.arrow_forward),
                      onTap: () {
                        // Handle doctor tap (e.g., navigate to doctor profile)
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.group),
            label: 'Community',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.store),
            label: 'Marketplace',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
        currentIndex: _selectedIndex, // Current selected index
        selectedItemColor: Color(0xFF4CAF50), // Set the color when selected
        unselectedItemColor:
            Colors.grey, // Set the color when unselected (Grey)
        onTap: _onItemTapped, // Function to change index on tap
      ),
    );
  }
}

void main() {
  runApp(MaterialApp(
    home: FindDoctorScreen(),
  ));
}
