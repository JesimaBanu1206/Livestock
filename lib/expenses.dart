import 'package:flutter/material.dart';

void main() {
  runApp(ExpensesCalculatorApp());
}

class ExpensesCalculatorApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Expenses Calculator',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: ExpensesCalculatorPage(),
    );
  }
}

class ExpensesCalculatorPage extends StatefulWidget {
  @override
  _ExpensesCalculatorPageState createState() => _ExpensesCalculatorPageState();
}

class _ExpensesCalculatorPageState extends State<ExpensesCalculatorPage> {
  final List<Map<String, dynamic>> _expenses = [];
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();

  double get _totalExpenses =>
      _expenses.fold(0, (sum, item) => sum + item['amount']);

  void _addExpense() {
    final String name = _nameController.text.trim();
    final String amountText = _amountController.text.trim();

    if (name.isNotEmpty && amountText.isNotEmpty) {
      final double? amount = double.tryParse(amountText);
      if (amount != null && amount > 0) {
        setState(() {
          _expenses.add({'name': name, 'amount': amount});
        });
        _nameController.clear();
        _amountController.clear();
      } else {
        _showErrorDialog('Please enter a valid amount.');
      }
    } else {
      _showErrorDialog('Both fields are required.');
    }
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Error'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Expenses Calculator'),
        backgroundColor: Color(0xFF4CAF50),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _nameController,
              decoration: InputDecoration(labelText: 'Expense Name'),
            ),
            TextField(
              controller: _amountController,
              decoration: InputDecoration(labelText: 'Amount'),
              keyboardType: TextInputType.numberWithOptions(decimal: true),
            ),
            SizedBox(height: 16.0),
            ElevatedButton(
              onPressed: _addExpense,
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF4CAF50),
              ),
              child: Text('Add Expense'),
            ),
            SizedBox(height: 16.0),
            Text(
              'Today Expenses:',
              style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8.0),
            Text(
              'This Month Expense:',
              style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16.0),
            Text(
              'Total Expenses: ${_totalExpenses.toStringAsFixed(2)}',
              style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16.0),
            Expanded(
              child: ListView.builder(
                itemCount: _expenses.length,
                itemBuilder: (context, index) {
                  final expense = _expenses[index];
                  return ListTile(
                    title: Text(expense['name']),
                    trailing: Text('${expense['amount'].toStringAsFixed(2)}'),
                  );
                },
              ),
            ),
            SizedBox(height: 16.0),
            Text(
              'This Month Revenue:5000',
              style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: [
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
            label: 'MarketPlace',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
        selectedItemColor: Color(0xFF4CAF50),
        unselectedItemColor: Color(0xFF757575),
      ),
    );
  }
}
