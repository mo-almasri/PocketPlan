import 'package:flutter/material.dart';

class SavingsScreen extends StatelessWidget {
  final double goal;
  final double saved;
  final ValueChanged<double> onGoalChanged;
  final ValueChanged<double> onSavedChanged;

  const SavingsScreen({
    super.key,
    required this.goal,
    required this.saved,
    required this.onGoalChanged,
    required this.onSavedChanged,
  });

  void showAmountDialog(
    BuildContext context, String title, double current, ValueChanged<double> onSave
  ) {
    final controller = TextEditingController(text: current.toStringAsFixed(0));
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(labelText: 'Amount'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              final value = double.tryParse(controller.text);
              if (value != null && value >= 0) {
                onSave(value);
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
    final progress = goal <= 0
    ? 0.0
    : (saved / goal).clamp(0.0, 1.0).toDouble();

    return Scaffold(
      appBar: AppBar(title: const Text('Savings')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Savings Goal: \$${goal.toStringAsFixed(2)}',
                style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 12),
            Text('Saved Amount: \$${saved.toStringAsFixed(2)}'),
            const SizedBox(height: 20),
            LinearProgressIndicator(value: progress, minHeight: 12, color: const Color(0xFFD4AF37)),
            const SizedBox(height: 12),
            Text('${(progress * 100).toStringAsFixed(0)}% completed'),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => showAmountDialog(context, 'Change Savings Goal', goal, onGoalChanged),
              child: const Text('Change Goal'),
            ),
            const SizedBox(height: 10),
            OutlinedButton(
              onPressed: () => showAmountDialog(context, 'Update Saved Amount', saved, onSavedChanged),
              child: const Text('Update Saved Amount'),
            ),
          ],
        ),
      ),
    );
  }
}
