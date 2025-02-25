import 'package:flutter/material.dart';
import 'home_screen.dart';

void main() {
  runApp(const InsuranceScreen());
}

class InsuranceScreen extends StatelessWidget {
  const InsuranceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Livestock Insurance Scheme',
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      home: const NavigationPage(),
    );
  }
}

class NavigationPage extends StatefulWidget {
  const NavigationPage({super.key});

  @override
  State<NavigationPage> createState() => _NavigationPageState();
}

class _NavigationPageState extends State<NavigationPage> {
  int _currentIndex = 0;

  // List of pages for navigation
  final List<Widget> _pages = [
    const LivestockInsurancePage(),
    const PlaceholderPage(title: 'Community'),
    const PlaceholderPage(title: 'Market'),
    const PlaceholderPage(title: 'Settings'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex], // Display the selected page
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex, // Active tab
        onTap: (index) {
          setState(() {
            _currentIndex = index; // Update active tab
          });
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: const Color(0xFF4CAF50), // Active tab color
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.people),
            label: 'Community',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Market',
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

class LivestockInsurancePage extends StatelessWidget {
  const LivestockInsurancePage({super.key});

  final List<Map<String, String>> insuranceData = const [
    {
      'title': 'Mortality Insurance',
      'description':
          'Covers death of livestock due to accidents, diseases, natural calamities, or unforeseen events.'
    },
    {
      'title': 'Livestock Theft Insurance',
      'description':
          'Provides coverage for theft or loss of animals due to burglary or malicious acts.'
    },
    {
      'title': 'Livestock Transit Insurance',
      'description':
          'Covers risks during the transportation of animals, including accidents, injuries, or deaths.'
    },
    {
      'title': 'Infertility Insurance',
      'description':
          'Covers loss in case livestock becomes infertile (common in dairy animals, breeding stock, etc.).'
    },
    {
      'title': 'Accident and Illness Coverage',
      'description':
          'Provides compensation for treatment costs if livestock are injured or fall ill.'
    },
    {
      'title': 'Herd Insurance',
      'description':
          'Covers a group of animals (like a herd of cattle, sheep, or goats) under a single policy.'
    },
    {
      'title': 'Livestock Fire Insurance',
      'description':
          'Protects against the loss of livestock due to fire hazards in barns or shelters.'
    },
    {
      'title': 'Poultry Insurance',
      'description':
          'Covers losses for poultry birds (like chickens, turkeys, ducks) due to diseases, accidents, or natural calamities.'
    },
    {
      'title': 'Aquaculture/Fishery Insurance',
      'description':
          'Coverage for fish farming (e.g., shrimp, trout, etc.) due to diseases, water contamination, or other risks.'
    },
    {
      'title': 'Dairy Cattle Insurance',
      'description':
          'Specific for dairy cattle, covering milk production loss, disease, or accidents.'
    },
    {
      'title': 'Sheep and Goat Insurance',
      'description':
          'Tailored for sheep and goats, covering risks like diseases, predation, or theft.'
    },
    {
      'title': 'Camel Insurance',
      'description':
          'Covers camels for injuries, diseases, or accidents (common in desert regions).'
    },
    {
      'title': 'Equine Insurance',
      'description':
          'Insurance for horses, ponies, donkeys, etc., covering mortality, theft, or accidents.'
    },
    {
      'title': 'Swine Insurance',
      'description':
          'Coverage for pigs and hogs against diseases, accidents, or epidemics.'
    },
    {
      'title': 'Exotic Livestock Insurance',
      'description':
          'Covers rare or exotic livestock breeds with higher market value.'
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Livestock Insurance Scheme'),
        backgroundColor: const Color(0xFF4CAF50), // Hex color for #4CAF50
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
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
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: insuranceData.map((insurance) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: InsuranceBox(
                  title: insurance['title']!,
                  description: insurance['description']!,
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}

class InsuranceBox extends StatelessWidget {
  final String title;
  final String description;

  const InsuranceBox({
    super.key,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.black54,
            ),
          ),
          const SizedBox(height: 16),
          Align(
            alignment: Alignment.centerRight,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
              ),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Applied for $title'),
                  ),
                );
              },
              child: const Text('Apply'),
            ),
          ),
        ],
      ),
    );
  }
}

class PlaceholderPage extends StatelessWidget {
  final String title;

  const PlaceholderPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: const Color(0xFF4CAF50),
        centerTitle: true,
      ),
      body: Center(
        child: Text(
          'Welcome to $title Page!',
          style: const TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
