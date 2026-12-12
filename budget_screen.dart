import 'package:flutter/material.dart';

class BudgetScreen extends StatelessWidget {
  final double budget;
  final double expenses;
  final ValueChanged<double> onBudgetChanged;

  const BudgetScreen({
    super.key,
    required this.budget,
    required this.expenses,
    required this.onBudgetChanged,
  });

  void changeBudget(BuildContext context) {
    final controller = TextEditingController(text: budget.toStringAsFixed(0));
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Change Monthly Budget'),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: 'Budget amount'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              final value = double.tryParse(controller.text);
              if (value != null && value > 0) {
                onBudgetChanged(value);
                Navigator.pop(context);
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final progress = budget <= 0
    ? 0.0
    : (expenses / budget).clamp(0.0, 1.0).toDouble();
    final remaining = budget - expenses;

    return Scaffold(
      appBar: AppBar(title: const Text('Monthly Budget')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Budget: \$${budget.toStringAsFixed(2)}', style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 20),
            LinearProgressIndicator(value: progress, minHeight: 12, color: const Color(0xFFD4AF37)),
            const SizedBox(height: 20),
            Text('Spent: \$${expenses.toStringAsFixed(2)}'),
            const SizedBox(height: 10),
            Text('Remaining: \$${remaining.toStringAsFixed(2)}',
                style: TextStyle(color: remaining < 0 ? Colors.red : Colors.green)),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => changeBudget(context),
              child: const Text('Change Budget'),
            ),
            if (remaining < 0)
              const Padding(
                padding: EdgeInsets.only(top: 16),
                child: Text('You have exceeded your budget!',
                    style: TextStyle(color: Colors.red)),
              ),
          ],
        ),
      ),
    );
  }
}
