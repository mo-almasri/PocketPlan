import 'package:flutter/material.dart';

class ReportsScreen extends StatelessWidget {
  final double income;
  final double expenses;

  const ReportsScreen({
    super.key,
    required this.income,
    required this.expenses,
  });

  @override
  Widget build(BuildContext context) {
    final total = income + expenses;
    final incomeProgress = total == 0 ? 0.0 : income / total;
    final expenseProgress = total == 0 ? 0.0 : expenses / total;
    final balance = income - expenses;

    return Scaffold(
      appBar: AppBar(title: const Text('Reports')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Financial Summary', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 24),
            Text('Income: \$${income.toStringAsFixed(2)}'),
            const SizedBox(height: 8),
            LinearProgressIndicator(value: incomeProgress, color: Colors.green, minHeight: 10),
            const SizedBox(height: 20),
            Text('Expenses: \$${expenses.toStringAsFixed(2)}'),
            const SizedBox(height: 8),
            LinearProgressIndicator(value: expenseProgress, color: Colors.redAccent, minHeight: 10),
            const SizedBox(height: 24),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Remaining Balance'),
                    const SizedBox(height: 8),
                    Text('\$${balance.toStringAsFixed(2)}',
                        style: const TextStyle(fontSize: 26, color: Color(0xFFD4AF37), fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
