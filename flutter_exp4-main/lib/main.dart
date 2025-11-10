import 'package:flutter/material.dart';

void main() {
  runApp(const BudgetApp());
}

class BudgetApp extends StatelessWidget {
  const BudgetApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Budget Calculator',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const BudgetCalculator(),
    );
  }
}

class BudgetCalculator extends StatefulWidget {
  const BudgetCalculator({super.key});

  @override
  _BudgetCalculatorState createState() => _BudgetCalculatorState();
}

class _BudgetCalculatorState extends State<BudgetCalculator> {
  final _formKey = GlobalKey<FormState>();
  final _incomeController = TextEditingController();
  final _rentController = TextEditingController();
  final _foodController = TextEditingController();
  final _transportController = TextEditingController();
  final _othersController = TextEditingController();

  double? _balance;
  String _message = "";

  void _calculateBalance() {
    if (_formKey.currentState!.validate()) {
      double income = double.parse(_incomeController.text);
      double rent = double.parse(_rentController.text);
      double food = double.parse(_foodController.text);
      double transport = double.parse(_transportController.text);
      double others = double.parse(_othersController.text);

      double expenses = rent + food + transport + others;
      double balance = income - expenses;

      setState(() {
        _balance = balance;
        if (balance < 0) {
          _message = "You are overspending!";
        } else {
          _message = "Good job! You are saving money.";
        }
      });
    }
  }

  Widget _buildTextFormField(String label, TextEditingController controller,
      {bool isIncomeField = false}) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter a value.';
        }
        final number = double.tryParse(value);
        if (number == null) {
          return 'Please enter a valid number.';
        }
        if (isIncomeField && number <= 0) {
          return 'Income must be a positive number.';
        }
        return null;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Budget Calculator"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                _buildTextFormField("Monthly Income", _incomeController,
                    isIncomeField: true),
                const SizedBox(height: 10),
                _buildTextFormField("Rent / EMI", _rentController),
                const SizedBox(height: 10),
                _buildTextFormField("Food Expenses", _foodController),
                const SizedBox(height: 10),
                _buildTextFormField("Transport Expenses", _transportController),
                const SizedBox(height: 10),
                _buildTextFormField("Other Expenses", _othersController),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _calculateBalance,
                  child: const Text("Calculate Balance"),
                ),
                const SizedBox(height: 20),
                if (_balance != null)
                Card(
                  elevation: 20,
                  color: const Color.fromARGB(255, 0, 0, 0),
                  child:Padding(
                    padding: const EdgeInsets.all(16.0),
                  child:Text(
                    "Remaining Balance: ₹${_balance!.toStringAsFixed(2)}\n$_message",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      color: _balance! < 0 ? Colors.red : Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),))
              ],
            ),
          ),
        ),
      ),
    );
  }
}