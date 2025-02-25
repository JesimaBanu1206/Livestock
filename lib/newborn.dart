import 'package:flutter/material.dart';

void main() {
  runApp(NewbornLivestockApp());
}

class NewbornLivestockApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Newborn Livestock Monitoring',
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      home: NewbornLivestockForm(),
    );
  }
}

class NewbornLivestockForm extends StatefulWidget {
  @override
  _NewbornLivestockFormState createState() => _NewbornLivestockFormState();
}

class _NewbornLivestockFormState extends State<NewbornLivestockForm> {
  final _formKey = GlobalKey<FormState>();

  // Controllers for text fields
  final TextEditingController nameController = TextEditingController();
  final TextEditingController rfidController = TextEditingController();
  final TextEditingController dobController = TextEditingController();
  final TextEditingController motherRfidController = TextEditingController();
  final TextEditingController fatherRfidController = TextEditingController();
  final TextEditingController weightController = TextEditingController();
  final TextEditingController heartRateController = TextEditingController();
  final TextEditingController respiratoryRateController =
      TextEditingController();
  final TextEditingController temperatureController = TextEditingController();
  final TextEditingController colostrumIntakeController =
      TextEditingController();
  final TextEditingController hydrationStatusController =
      TextEditingController();
  final TextEditingController vaccinationStatusController =
      TextEditingController();
  final TextEditingController stoolQualityController = TextEditingController();

  String? livestockType;

  final List<String> livestockTypes = [
    'Calf',
    'Lamb',
    'Kid (Goat)',
    'Piglet',
    'Foal'
  ];

  @override
  void dispose() {
    // Dispose controllers
    nameController.dispose();
    rfidController.dispose();
    dobController.dispose();
    motherRfidController.dispose();
    fatherRfidController.dispose();
    weightController.dispose();
    heartRateController.dispose();
    respiratoryRateController.dispose();
    temperatureController.dispose();
    colostrumIntakeController.dispose();
    hydrationStatusController.dispose();
    vaccinationStatusController.dispose();
    stoolQualityController.dispose();
    super.dispose();
  }

  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF4CAF50), // Green color (#4CAF50)
        title: Text('Newborn Livestock Monitoring'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back), // Back button icon
          onPressed: () {
            Navigator.pop(context); // Navigate back
          },
        ),
      ),
      body: Container(
        color: Colors.green.shade50,
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              Text(
                'Basic Information',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              TextFormField(
                controller: nameController,
                decoration: InputDecoration(labelText: 'Baby Livestock Name'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter the name of the baby livestock';
                  }
                  return null;
                },
              ),
              DropdownButtonFormField<String>(
                value: livestockType,
                items: livestockTypes.map((type) {
                  return DropdownMenuItem(
                    value: type,
                    child: Text(type),
                  );
                }).toList(),
                decoration: InputDecoration(labelText: 'Livestock Type'),
                onChanged: (value) {
                  setState(() {
                    livestockType = value;
                  });
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please select a livestock type';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: rfidController,
                decoration: InputDecoration(labelText: 'RFID Number'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter the RFID number';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: dobController,
                decoration: InputDecoration(
                  labelText: 'Date of Birth',
                  hintText: 'YYYY-MM-DD',
                ),
                keyboardType: TextInputType.datetime,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter the date of birth';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: motherRfidController,
                decoration: InputDecoration(labelText: 'Mother RFID'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter the mother RFID';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: fatherRfidController,
                decoration: InputDecoration(labelText: 'Father RFID'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter the father RFID';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16.0),
              Text(
                'Vital Signs',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              TextFormField(
                controller: weightController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(labelText: 'Weight (kg)'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter the weight';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: heartRateController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(labelText: 'Heart Rate (bpm)'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter heart rate';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: respiratoryRateController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                    labelText: 'Respiratory Rate (breaths/min)'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter respiratory rate';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: temperatureController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(labelText: 'Body Temperature (°C)'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter body temperature';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16.0),
              Text(
                'Feeding and Nutrition',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              TextFormField(
                controller: colostrumIntakeController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(labelText: 'Colostrum Intake (ml)'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter colostrum intake';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: hydrationStatusController,
                decoration: InputDecoration(labelText: 'Hydration Status'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter hydration status';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16.0),
              Text(
                'Immune Health',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              TextFormField(
                controller: vaccinationStatusController,
                decoration: InputDecoration(labelText: 'Vaccination Status'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter vaccination status';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16.0),
              Text(
                'Digestive System',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              TextFormField(
                controller: stoolQualityController,
                decoration: InputDecoration(labelText: 'Stool Quality'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter stool quality';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16.0),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Data submitted successfully')),
                    );
                  }
                },
                child: Text('Submit'),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle_outline),
            label: 'Add Livestock',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.info),
            label: 'About',
          ),
        ],
      ),
    );
  }
}
