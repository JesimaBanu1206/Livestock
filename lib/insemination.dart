import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Insemination Schedules',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const InseminationScheduleScreen(),
    );
  }
}

class InseminationScheduleScreen extends StatefulWidget {
  const InseminationScheduleScreen({Key? key}) : super(key: key);

  @override
  State<InseminationScheduleScreen> createState() =>
      _InseminationScheduleScreenState();
}

class _InseminationScheduleScreenState
    extends State<InseminationScheduleScreen> {
  final _formKey = GlobalKey<FormState>();

  // Data variables
  DateTime? _lastHeatDate;
  int _estrusCycleDuration = 21; // Default duration in days
  DateTime? _inseminationDate;
  String? _semenBatchNumber;
  String? _sireDetails;
  String _inseminationType = 'Artificial Insemination';
  DateTime? _pregnancyDiagnosisDate;
  String _pregnancyStatus = 'Not Confirmed';
  DateTime? _expectedCalvingDate;
  DateTime? _previousCalvingDate;

  // Method to format dates
  String formatDate(DateTime? date) {
    return date != null
        ? DateFormat('yyyy-MM-dd').format(date)
        : 'Not Selected';
  }

  // Method to pick a date
  Future<void> _selectDate(
      BuildContext context, ValueChanged<DateTime> onDateSelected) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      onDateSelected(pickedDate);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Insemination Schedules')),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue, Colors.lightBlueAccent],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Reproductive Cycle Information',
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                            'Last Heat Date: ${formatDate(_lastHeatDate)}',
                            style: const TextStyle(color: Colors.white)),
                      ),
                      TextButton(
                        onPressed: () => _selectDate(context, (date) {
                          setState(() {
                            _lastHeatDate = date;
                          });
                        }),
                        child: const Text('Select Date'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    initialValue: '$_estrusCycleDuration',
                    decoration: const InputDecoration(
                      labelText: 'Estrus Cycle Duration (days)',
                      filled: true,
                      fillColor: Colors.white,
                    ),
                    keyboardType: TextInputType.number,
                    onChanged: (value) {
                      setState(() {
                        _estrusCycleDuration = int.tryParse(value) ?? 21;
                      });
                    },
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Insemination Details',
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                            'Insemination Date: ${formatDate(_inseminationDate)}',
                            style: const TextStyle(color: Colors.white)),
                      ),
                      TextButton(
                        onPressed: () => _selectDate(context, (date) {
                          setState(() {
                            _inseminationDate = date;
                          });
                        }),
                        child: const Text('Select Date'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    decoration: const InputDecoration(
                      labelText: 'Semen Batch Number',
                      filled: true,
                      fillColor: Colors.white,
                    ),
                    onChanged: (value) {
                      setState(() {
                        _semenBatchNumber = value;
                      });
                    },
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    decoration: const InputDecoration(
                      labelText: 'Sire Details',
                      filled: true,
                      fillColor: Colors.white,
                    ),
                    onChanged: (value) {
                      setState(() {
                        _sireDetails = value;
                      });
                    },
                  ),
                  const SizedBox(height: 10),
                  DropdownButtonFormField<String>(
                    value: _inseminationType,
                    items: const [
                      DropdownMenuItem(
                          value: 'Artificial Insemination',
                          child: Text('Artificial Insemination')),
                      DropdownMenuItem(
                          value: 'Natural Service',
                          child: Text('Natural Service')),
                    ],
                    decoration: const InputDecoration(
                      labelText: 'Insemination Type',
                      filled: true,
                      fillColor: Colors.white,
                    ),
                    onChanged: (value) {
                      setState(() {
                        _inseminationType = value ?? 'Artificial Insemination';
                      });
                    },
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Pregnancy Monitoring',
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                            'Pregnancy Diagnosis Date: ${formatDate(_pregnancyDiagnosisDate)}',
                            style: const TextStyle(color: Colors.white)),
                      ),
                      TextButton(
                        onPressed: () => _selectDate(context, (date) {
                          setState(() {
                            _pregnancyDiagnosisDate = date;
                          });
                        }),
                        child: const Text('Select Date'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  DropdownButtonFormField<String>(
                    value: _pregnancyStatus,
                    items: const [
                      DropdownMenuItem(
                          value: 'Confirmed', child: Text('Confirmed')),
                      DropdownMenuItem(
                          value: 'Not Confirmed', child: Text('Not Confirmed')),
                      DropdownMenuItem(
                          value: 'Miscarried', child: Text('Miscarried')),
                    ],
                    decoration: const InputDecoration(
                      labelText: 'Pregnancy Status',
                      filled: true,
                      fillColor: Colors.white,
                    ),
                    onChanged: (value) {
                      setState(() {
                        _pregnancyStatus = value ?? 'Not Confirmed';
                      });
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
