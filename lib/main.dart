import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Expense Tracker',
      home: const ExpenseHomePage(),
    );
  }
}

class ExpenseHomePage extends StatefulWidget {
  const ExpenseHomePage({super.key});

  @override
  State<ExpenseHomePage> createState() => _ExpenseHomePageState();
}

class _ExpenseHomePageState extends State<ExpenseHomePage> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController amountController = TextEditingController();
  List<Map<String, dynamic>> expenses = [];
  double total = 0;
  void addExpense() {
    String title = titleController.text;
    double amount = double.parse(amountController.text);
    setState(() {
      expenses.add({'title': title, 'amount': amount});
      total += amount;
      titleController.clear();
      amountController.clear();
    });
  }

  void deleteExpense(int index) {
    setState(() {
      total -= expenses[index]['amount'];
      expenses.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Expense Tracker'), centerTitle: true),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            TextField(
              controller: titleController,

              decoration: const InputDecoration(
                labelText: 'Expense Title',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,

              decoration: const InputDecoration(
                labelText: 'Amount',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,

              child: ElevatedButton(
                onPressed: addExpense,
                child: const Text('Add Expense'),
              ),
            ),

            const SizedBox(height: 20),

            Text(
              'Total: \$${total.toStringAsFixed(2)}',

              style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: expenses.length,

                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      title: Text(expenses[index]['title']),

                      subtitle: Text('\$${expenses[index]['amount']}'),

                      trailing: IconButton(
                        onPressed: () {
                          deleteExpense(index);
                        },

                        icon: const Icon(Icons.delete, color: Colors.red),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
