import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'dart:io';
import 'home_screen.dart';

void main() => runApp(AddLivestockScreen());

class AddLivestockScreen extends StatelessWidget {
  const AddLivestockScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'New Livestock Add Screen',
      home: const NewLivestockScreen(),
    );
  }
}

class NewLivestockScreen extends StatefulWidget {
  const NewLivestockScreen({Key? key}) : super(key: key);

  @override
  State<NewLivestockScreen> createState() => _NewLivestockScreenState();
}

class _NewLivestockScreenState extends State<NewLivestockScreen> {
  final _formKey = GlobalKey<FormState>();
  File? _profileImage;

  String? _animalName;
  String? _animalId;
  String? _animalType;
  String? _breedType;
  DateTime? _dob;
  DateTime? _vaccinationDate;

  final List<String> _animalTypes = ['Cow', 'Sheep', 'Goat', 'Buffalo'];
  final Map<String, List<String>> _breedOptions = {
    'Cow': ['Holstein', 'Jersey', 'Sahiwal'],
    'Sheep': ['Merino', 'Dorper', 'Rambouillet'],
    'Goat': ['Boer', 'Nubian', 'Alpine'],
    'Buffalo': ['Murrah', 'Surti', 'Jafarabadi']
  };
  List<String> _breedTypes = [];

  Future<void> _pickDate(BuildContext context, {required bool isDOB}) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (pickedDate != null) {
      setState(() {
        if (isDOB) {
          _dob = pickedDate;
        } else {
          _vaccinationDate = pickedDate;
        }
      });
    }
  }

  String _calculateNextVaccinationDate() {
    if (_vaccinationDate != null) {
      return DateFormat('yyyy-MM-dd').format(
        _vaccinationDate!.add(const Duration(days: 365)),
      );
    }
    return 'Not Done';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green, // Set app bar color to green
        title: const Text('Add New Livestock'),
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
      body: Container(
        color: Colors.white, // Set the background color of the screen to white
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: GestureDetector(
                    child: CircleAvatar(
                      radius: 60,
                      backgroundImage: _profileImage != null
                          ? FileImage(_profileImage!)
                          : null,
                      backgroundColor: Colors.white,
                      child: _profileImage == null
                          ? const Icon(Icons.camera_alt, size: 50)
                          : null,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: 'Animal Name',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) => value == null || value.isEmpty
                      ? 'Please enter animal name'
                      : null,
                  onSaved: (value) => _animalName = value,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: 'RFID ID',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) => value == null || value.isEmpty
                      ? 'Please enter RFID ID'
                      : null,
                  onSaved: (value) => _animalId = value,
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  decoration: const InputDecoration(
                    labelText: 'Animal Type',
                    border: OutlineInputBorder(),
                  ),
                  items: _animalTypes.map((type) {
                    return DropdownMenuItem(
                      value: type,
                      child: Text(type),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      _animalType = value;
                      _breedTypes = _breedOptions[value!] ?? [];
                      _breedType =
                          null; // Reset breed type when animal type changes
                    });
                  },
                  validator: (value) =>
                      value == null ? 'Please select an animal type' : null,
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  decoration: const InputDecoration(
                    labelText: 'Breed Type',
                    border: OutlineInputBorder(),
                  ),
                  items: _breedTypes.map((breed) {
                    return DropdownMenuItem(
                      value: breed,
                      child: Text(breed),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      _breedType = value;
                    });
                  },
                  validator: (value) =>
                      value == null ? 'Please select a breed type' : null,
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'DOB: ${_dob != null ? DateFormat('yyyy-MM-dd').format(_dob!) : 'Select Date'}',
                      ),
                    ),
                    TextButton(
                      onPressed: () => _pickDate(context, isDOB: true),
                      child: const Text('Select'),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Vaccination Date: ${_vaccinationDate != null ? DateFormat('yyyy-MM-dd').format(_vaccinationDate!) : 'Select Date'}',
                      ),
                    ),
                    TextButton(
                      onPressed: () => _pickDate(context, isDOB: false),
                      child: const Text('Select'),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  'Next Vaccination Date: ${_calculateNextVaccinationDate()}',
                  style: const TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 16),
                Center(
                  child: ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        _formKey.currentState!.save();
                        print('Animal Name: $_animalName');
                        print('RFID ID: $_animalId');
                        print('Animal Type: $_animalType');
                        print('Breed Type: $_breedType');
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Livestock added successfully'),
                          ),
                        );
                      }
                    },
                    child: const Text('Submit'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
