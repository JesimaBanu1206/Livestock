import 'package:flutter/material.dart';
import 'home_screen.dart';

void main() {
  runApp(InventoryScreen());
}

class InventoryScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Livestock Inventory Management',
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      home: AddInventoryPage(), // Start with the AddInventoryPage
    );
  }
}

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        backgroundColor: const Color(0xFF4CAF50),
      ),
      body: Center(
        child: Text('Welcome to the Livestock Inventory Home!'),
      ),
    );
  }
}

class AddInventoryPage extends StatefulWidget {
  @override
  _AddInventoryPageState createState() => _AddInventoryPageState();
}

class _AddInventoryPageState extends State<AddInventoryPage> {
  final _formKey = GlobalKey<FormState>();

  // Controllers for text fields
  final TextEditingController feedTypeController = TextEditingController();
  final TextEditingController feedQuantityController = TextEditingController();
  final TextEditingController feedUsageRateController = TextEditingController();
  final TextEditingController feedExpiryController = TextEditingController();
  final TextEditingController feedSupplierController = TextEditingController();
  final TextEditingController livestockCountController =
      TextEditingController();
  final TextEditingController rfidController = TextEditingController();
  final TextEditingController healthRecordsController = TextEditingController();
  final TextEditingController housingController = TextEditingController();
  final TextEditingController waterUsageController = TextEditingController();
  final TextEditingController waterQualityController = TextEditingController();
  final TextEditingController breedingDetailsController =
      TextEditingController();
  final TextEditingController costController = TextEditingController();
  final TextEditingController revenueController = TextEditingController();

  @override
  void dispose() {
    feedTypeController.dispose();
    feedQuantityController.dispose();
    feedUsageRateController.dispose();
    feedExpiryController.dispose();
    feedSupplierController.dispose();
    livestockCountController.dispose();
    rfidController.dispose();
    healthRecordsController.dispose();
    housingController.dispose();
    waterUsageController.dispose();
    waterQualityController.dispose();
    breedingDetailsController.dispose();
    costController.dispose();
    revenueController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF4CAF50),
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
        title: const Text('Add Livestock Inventory'),
      ),
      body: Container(
        color: Colors.green.shade50,
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              const Text(
                'Feed Inventory',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              TextFormField(
                controller: feedTypeController,
                decoration: const InputDecoration(labelText: 'Type of Feed'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter the type of feed';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: feedQuantityController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                    labelText: 'Quantity Available (kg/tons)'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter the quantity available';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: feedUsageRateController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                    labelText: 'Feed Usage Rate (daily/weekly)'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter the feed usage rate';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: feedExpiryController,
                decoration:
                    const InputDecoration(labelText: 'Feed Expiry Date'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter the feed expiry date';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: feedSupplierController,
                decoration:
                    const InputDecoration(labelText: 'Supplier Details'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter supplier details';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16.0),
              const Text(
                'Livestock Details',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              TextFormField(
                controller: livestockCountController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Livestock Count'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter the livestock count';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: rfidController,
                decoration: const InputDecoration(labelText: 'RFID Number'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter RFID number';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: healthRecordsController,
                decoration: const InputDecoration(labelText: 'Health Records'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter health records';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16.0),
              const Text(
                'Water Resources',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              TextFormField(
                controller: waterUsageController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                    labelText: 'Water Consumption Rate (liters/day)'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter water consumption rate';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: waterQualityController,
                decoration: const InputDecoration(labelText: 'Water Quality'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter water quality details';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16.0),
              const Text(
                'Financial Parameters',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              TextFormField(
                controller: costController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Costs'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter costs';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: revenueController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Revenue'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter revenue';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16.0),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4CAF50),
                ),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Data saved successfully')),
                    );
                  }
                },
                child: const Text('Save Inventory Data'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
