import 'package:flutter/material.dart';
import 'home_screen.dart';

void main() => runApp(SchemesScreen());

class SchemesScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SubsidyPage(),
    );
  }
}

class SubsidyPage extends StatelessWidget {
  final List<Map<String, String>> subsidies = [
    {
      "title": "Animal Husbandry Infrastructure Development Fund",
      "description":
          "Provides support for dairy infrastructure and cold chain logistics.",
    },
    {
      "title": "Rural Backyard Poultry Development Scheme",
      "description":
          "Focuses on improving poultry farming for rural households.",
    },
    {
      "title": "Livestock Health and Disease Control Programme",
      "description": "Ensures vaccination and control of livestock diseases.",
    },
    {
      "title": "National Livestock Mission",
      "description":
          "Promotes sustainable livestock production and genetic improvement.",
    },
    {
      "title": "Dairy Entrepreneurship Development Scheme",
      "description":
          "Encourages self-employment in the dairy sector with financial assistance.",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Livestock Subsidy Schemes"),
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
      body: Container(
        color: Colors.lightGreen[50],
        padding: const EdgeInsets.all(16.0),
        child: ListView.builder(
          itemCount: subsidies.length,
          itemBuilder: (context, index) {
            final subsidy = subsidies[index];
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 10.0),
              elevation: 4.0,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      subsidy['title']!,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.green[900],
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      subsidy['description']!,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.black87,
                      ),
                    ),
                    SizedBox(height: 12),
                    Align(
                      alignment: Alignment.centerRight,
                      child: ElevatedButton(
                        onPressed: () {
                          final snackBar = SnackBar(
                              content: Text("Applied for ${subsidy['title']}"));
                          ScaffoldMessenger.of(context).showSnackBar(snackBar);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                        ),
                        child: Text("Apply"),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
