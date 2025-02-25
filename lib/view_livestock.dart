import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'community.dart'; // Import your community screen file
import 'market.dart'; // Import your marketplace screen file
import 'settings.dart'; // Import your settings screen file

// Main Entry Point
void main() {
  runApp(ViewLivestockScreenss());
}

// Main App Widget
class ViewLivestockScreenss extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      home: MainScreen(),
    );
  }
}

// Main Screen with Bottom Navigation Bar
class MainScreen extends StatefulWidget {
  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    HomeScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home'), // Changed title to 'Home'
        backgroundColor: Colors.green,
      ),
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home', // Changed label to 'Home'
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.groups),
            label: 'Community',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.pets),
            label: 'Livestock',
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
      ),
    );
  }
}

// Home Screen with Back Button
class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Map<String, dynamic>> livestockList = [
    {
      'id': 1,
      'type': 'Cow',
      'happiness': 'Happy',
      'age': '5 years',
      'gender': 'Female',
      'todayYield': '10 liters',
      'todayEatLevel': 'High',
      'image':
          'https://t4.ftcdn.net/jpg/07/08/68/21/360_F_708682121_Wc4aZa7E4Bxj8yV5OYUd0ZgLXv3CSKcw.jpg',
    },
    {
      'id': 2,
      'type': 'Sheep',
      'happiness': 'Very Happy',
      'age': '3 years',
      'gender': 'Male',
      'todayYield': '2 kg wool',
      'todayEatLevel': 'Moderate',
      'image':
          'https://img.freepik.com/premium-photo/ultradetailed-side-view-sheep-white-background_899449-181972.jpg',
    },
    {
      'id': 3,
      'type': 'Goat',
      'happiness': 'Neutral',
      'age': '2 years',
      'gender': 'Female',
      'todayYield': '1 liter',
      'todayEatLevel': 'Low',
      'image': 'https://via.placeholder.com/300',
    },
    {
      'id': 4,
      'type': 'Chicken',
      'happiness': 'Happy',
      'age': '1 year',
      'gender': 'Male',
      'todayYield': '2 eggs',
      'todayEatLevel': 'Moderate',
      'image': 'https://via.placeholder.com/300',
    },
  ];

  List<int> selectedLivestockIds = [];
  bool showCheckboxes = false;

  void _navigateToLivestockDetailPage(int id) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => LivestockDetailPage(id: id),
      ),
    );
  }

  void _toggleCheckbox(int id) {
    setState(() {
      if (selectedLivestockIds.contains(id)) {
        selectedLivestockIds.remove(id);
      } else if (selectedLivestockIds.length < 2) {
        selectedLivestockIds.add(id);
      }
    });
  }

  void _submitSelection() {
    if (selectedLivestockIds.length != 2) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('Please select exactly 2 livestock for mating.'),
      ));
      return;
    }

    String selectedIds = selectedLivestockIds.join(" and ");
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Mating Eligibility'),
          content: Text(
              'You selected livestock $selectedIds for mating. They are eligible!'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('OK'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home'), // Keep 'Home' as title
        backgroundColor: Colors.green,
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
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Table(
                border: TableBorder.all(color: Colors.grey),
                children: [
                  TableRow(
                    children: [
                      _buildTableHeaderCell('ID'),
                      _buildTableHeaderCell('Type'),
                      _buildTableHeaderCell('Happiness'),
                      _buildTableHeaderCell('Age'),
                      _buildTableHeaderCell('Gender'),
                      _buildTableHeaderCell('Yield'),
                      _buildTableHeaderCell('Eat Level'),
                      _buildTableHeaderCell('Edit'),
                    ],
                  ),
                  ...livestockList.map((livestock) {
                    return TableRow(
                      children: [
                        GestureDetector(
                          onTap: () {
                            _navigateToLivestockDetailPage(livestock['id']);
                          },
                          child: _buildTableCell(livestock['id'].toString()),
                        ),
                        _buildTableCell(livestock['type']),
                        _buildTableCell(livestock['happiness']),
                        _buildTableCell(livestock['age']),
                        _buildTableCell(livestock['gender']),
                        _buildTableCell(livestock['todayYield']),
                        _buildTableCell(livestock['todayEatLevel']),
                        IconButton(
                          icon: Icon(Icons.edit, color: Colors.green),
                          onPressed: () {
                            _editLivestock(livestock);
                          },
                        ),
                      ],
                    );
                  }).toList(),
                ],
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    showCheckboxes = !showCheckboxes;
                  });
                },
                child: Text(
                    showCheckboxes ? 'Hide Checkboxes' : 'Select for Mating'),
              ),
              if (showCheckboxes) ...[
                Column(
                  children: livestockList.map((livestock) {
                    return CheckboxListTile(
                      title:
                          Text('${livestock['type']} (ID: ${livestock['id']})'),
                      value: selectedLivestockIds.contains(livestock['id']),
                      onChanged: (bool? value) {
                        _toggleCheckbox(livestock['id']);
                      },
                    );
                  }).toList(),
                ),
                ElevatedButton(
                  onPressed: _submitSelection,
                  child: Text('Submit'),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTableHeaderCell(String text) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Text(
        text,
        style: TextStyle(fontWeight: FontWeight.bold),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildTableCell(String text) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Text(
        text,
        textAlign: TextAlign.center,
      ),
    );
  }

  void _editLivestock(Map<String, dynamic> livestock) {
    showDialog(
      context: context,
      builder: (context) {
        final TextEditingController typeController =
            TextEditingController(text: livestock['type']);
        final TextEditingController happinessController =
            TextEditingController(text: livestock['happiness']);
        final TextEditingController ageController =
            TextEditingController(text: livestock['age']);
        final TextEditingController genderController =
            TextEditingController(text: livestock['gender']);
        final TextEditingController yieldController =
            TextEditingController(text: livestock['todayYield']);
        final TextEditingController eatLevelController =
            TextEditingController(text: livestock['todayEatLevel']);

        return AlertDialog(
          title: Text('Edit Livestock'),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextField(
                  controller: typeController,
                  decoration: InputDecoration(labelText: 'Type'),
                ),
                TextField(
                  controller: happinessController,
                  decoration: InputDecoration(labelText: 'Happiness'),
                ),
                TextField(
                  controller: ageController,
                  decoration: InputDecoration(labelText: 'Age'),
                ),
                TextField(
                  controller: genderController,
                  decoration: InputDecoration(labelText: 'Gender'),
                ),
                TextField(
                  controller: yieldController,
                  decoration: InputDecoration(labelText: 'Yield'),
                ),
                TextField(
                  controller: eatLevelController,
                  decoration: InputDecoration(labelText: 'Eat Level'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                setState(() {
                  livestock['type'] = typeController.text;
                  livestock['happiness'] = happinessController.text;
                  livestock['age'] = ageController.text;
                  livestock['gender'] = genderController.text;
                  livestock['todayYield'] = yieldController.text;
                  livestock['todayEatLevel'] = eatLevelController.text;
                });
                Navigator.pop(context);
              },
              child: Text('Save Changes'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Cancel'),
            ),
          ],
        );
      },
    );
  }
}

// Livestock Detail Page
class LivestockDetailPage extends StatelessWidget {
  final int id;

  LivestockDetailPage({required this.id});

  // Data for livestock
  final List<Map<String, dynamic>> livestockList = [
    {
      'id': 1,
      'type': 'Cow',
      'happiness': 'Happy',
      'age': '5 years',
      'gender': 'Female',
      'todayYield': '10 liters',
      'todayEatLevel': 'High',
      'image':
          'https://t4.ftcdn.net/jpg/07/08/68/21/360_F_708682121_Wc4aZa7E4Bxj8yV5OYUd0ZgLXv3CSKcw.jpg',
    },
    {
      'id': 2,
      'type': 'Sheep',
      'happiness': 'Very Happy',
      'age': '3 years',
      'gender': 'Male',
      'todayYield': '2 kg wool',
      'todayEatLevel': 'Moderate',
      'image':
          'https://img.freepik.com/premium-photo/ultradetailed-side-view-sheep-white-background_899449-181972.jpg',
    },
    {
      'id': 3,
      'type': 'Goat',
      'happiness': 'Neutral',
      'age': '2 years',
      'gender': 'Female',
      'todayYield': '1 liter',
      'todayEatLevel': 'Low',
      'image': 'https://via.placeholder.com/300',
    },
    {
      'id': 4,
      'type': 'Chicken',
      'happiness': 'Happy',
      'age': '1 year',
      'gender': 'Male',
      'todayYield': '2 eggs',
      'todayEatLevel': 'Moderate',
      'image': 'https://via.placeholder.com/300',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final livestock = livestockList.firstWhere((item) => item['id'] == id);

    return Scaffold(
      appBar: AppBar(
        title: Text('Livestock Detail ${livestock['id']}'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.network(livestock['image']),
            ),
            SizedBox(height: 20),
            Text('Type: ${livestock['type']}', style: TextStyle(fontSize: 18)),
            Text('Happiness: ${livestock['happiness']}',
                style: TextStyle(fontSize: 18)),
            Text('Age: ${livestock['age']}', style: TextStyle(fontSize: 18)),
            Text('Gender: ${livestock['gender']}',
                style: TextStyle(fontSize: 18)),
            Text('Today Yield: ${livestock['todayYield']}',
                style: TextStyle(fontSize: 18)),
            Text('Today Eat Level: ${livestock['todayEatLevel']}',
                style: TextStyle(fontSize: 18)),
            SizedBox(height: 20),
            Text('History:',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            Text('No historical data available for this livestock.',
                style: TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
