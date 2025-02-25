import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'community.dart';
import 'view_livestock.dart';
import 'settings.dart';

void main() {
  runApp(MaterialApp(
    home: MarketScreen(),
  ));
}

class MarketScreen extends StatefulWidget {
  @override
  _MarketScreenState createState() => _MarketScreenState();
}

class _MarketScreenState extends State<MarketScreen> {
  bool showLivestock = true;
  bool isSelling = false;
  String searchQuery = '';
  int selectedIndex = 0;

  final List<Map<String, dynamic>> livestock = [
    {
      'name': 'Cow',
      'description': 'Healthy cow for sale.',
      'owner': 'John',
      'price': '₹12000',
      'image': 'https://via.placeholder.com/100'
    },
    {
      'name': 'Sheep',
      'description': 'Fluffy sheep ready for farming.',
      'owner': 'Jane',
      'price': '₹5000',
      'image': 'https://via.placeholder.com/100'
    },
    {
      'name': 'Goat',
      'description': 'Friendly goat for sale.',
      'owner': 'Mike',
      'price': '₹7000',
      'image': 'https://via.placeholder.com/100'
    },
    {
      'name': 'Horse',
      'description': 'Strong horse for transport.',
      'owner': 'Sarah',
      'price': '₹25000',
      'image': 'https://via.placeholder.com/100'
    },
  ];

  final List<Map<String, dynamic>> products = [
    {
      'name': 'Milk',
      'description': 'Fresh cow milk.',
      'owner': 'Dairy Farm',
      'price': '₹30',
      'image': 'https://via.placeholder.com/100'
    },
    {
      'name': 'Eggs',
      'description': 'Organic chicken eggs.',
      'owner': 'Egg Farm',
      'price': '₹20',
      'image': 'https://via.placeholder.com/100'
    },
    {
      'name': 'Cheese',
      'description': 'Delicious cheddar cheese.',
      'owner': 'Cheese House',
      'price': '₹100',
      'image': 'https://via.placeholder.com/100'
    },
    {
      'name': 'Yogurt',
      'description': 'Creamy yogurt packed with probiotics.',
      'owner': 'Dairy Farm',
      'price': '₹50',
      'image': 'https://via.placeholder.com/100'
    },
  ];

  List<Map<String, dynamic>> get filteredItems {
    List<Map<String, dynamic>> items = showLivestock ? livestock : products;
    if (searchQuery.isNotEmpty) {
      return items.where((item) {
        return item['name'].toLowerCase().contains(searchQuery.toLowerCase());
      }).toList();
    }
    return items;
  }

  void _showAddDialog() {
    // Add Item dialog implementation...
  }

  void _showItemDetail(String name, String description, String owner,
      String price, String image) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(name),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.network(image),
              Text('Description: $description'),
              Text('Owner: $owner'),
              Text('Price: $price'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text('Close'),
            ),
          ],
        );
      },
    );
  }

  void _showNextItem() {
    setState(() {
      isSelling = true; // Change the state to show the individual item
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: Text('Marketplace'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back), // Back button
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                  builder: (context) => HomeScreens()), // Go back to HomeScreen
            );
          },
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(8.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search...',
                prefixIcon: Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: Icon(Icons.filter_list),
                  onPressed: () {
                    // Handle filter action here
                  },
                ),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
            ),
          ),
          // Show sell button interface
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    showLivestock = true;
                  });
                },
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                child: Text('View Livestock'),
              ),
              SizedBox(width: 20),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    showLivestock = false;
                  });
                },
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                child: Text('View Products'),
              ),
              SizedBox(width: 20),
              ElevatedButton(
                onPressed: () {
                  _showNextItem(); // Show the next item when "Sell" is clicked
                },
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                child: Text('Sell'),
              ),
            ],
          ),
          Expanded(
            child: isSelling
                ? SingleChildScrollView(
                    child: Column(
                      children: [
                        for (var item
                            in filteredItems) // Show each item one by one
                          Card(
                            child: ListTile(
                              leading: Image.network(
                                item['image'],
                                width: 50,
                                height: 50,
                                fit: BoxFit.cover,
                              ),
                              title: Text(item['name']),
                              subtitle: Text(item['price']),
                              onTap: () {
                                _showItemDetail(
                                    item['name'],
                                    item['description'],
                                    item['owner'],
                                    item['price'],
                                    item['image']);
                              },
                            ),
                          ),
                      ],
                    ),
                  )
                : Container(), // Empty container if not in selling mode
          ),
        ],
      ),
      bottomNavigationBar: BottomAppBar(
  child: Row(
    mainAxisAlignment: MainAxisAlignment.spaceAround,
    children: [
      IconButton(
        icon: Icon(
          Icons.home,
          color: Colors.black, // Set home icon color to black
        ),
        onPressed: () {
          setState(() {
            selectedIndex = 0; // Update selected index
          });
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
                builder: (context) =>
                    HomeScreen()), // Mock implementation
          );
        },
      ),
      IconButton(
        icon: Icon(
          Icons.group,
          color: selectedIndex == 1 ? Color(0xFF23ED11) : Colors.black,
        ),
        onPressed: () {
          setState(() {
            selectedIndex = 1; // Update selected index
          });
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
                builder: (context) =>
                    CommunityScreenss()), // Mock implementation
          );
        },
      ),
      IconButton(
        icon: Icon(
          Icons.pets,
          color: selectedIndex == 2 ? Color(0xFF23ED11) : Colors.black,
        ),
        onPressed: () {
          setState(() {
            selectedIndex = 2; // Update selected index
          });
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
                builder: (context) =>
                    ViewLivestockScreenss()), // Mock implementation
          );
        },
      ),
      IconButton(
        icon: Icon(
          Icons.shop,
          color: Colors.green, // Set market icon color to green by default
        ),
        onPressed: () {
          setState(() {
            selectedIndex = 3; // Update selected index
          });
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
                builder: (context) =>
                    MarketScreen()), // Reload the same screen
          );
        },
      ),
      IconButton(
        icon: Icon(
          Icons.settings,
          color: selectedIndex == 4 ? Color(0xFF23ED11) : Colors.black,
        ),
        onPressed: () {
          setState(() {
            selectedIndex = 4; // Update selected index
          });
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
                builder: (context) =>
                    SettingsScreenss()), // Mock implementation
          );
        },
      ),
    ],
  ),
),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddDialog,
        child: Icon(Icons.add),
      ),
    );
  }
}
