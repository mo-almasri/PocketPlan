import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  final double balance;
  final double income;
  final double expenses;
  final VoidCallback onAdd;
  final VoidCallback onHistory;

  const HomeScreen({
    super.key,
    required this.balance,
    required this.income,
    required this.expenses,
    required this.onAdd,
    required this.onHistory,
  });

  Widget moneyCard(String title, double amount, Color color, IconData icon) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: color),
              const SizedBox(height: 10),
              Text(title, style: const TextStyle(color: Colors.white70)),
              const SizedBox(height: 6),
              Text('\$${amount.toStringAsFixed(2)}',
                  style: TextStyle(color: color, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('PocketPlan')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Welcome Back',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                children: [
                  const Text('Total Balance', style: TextStyle(color: Colors.white70)),
                  const SizedBox(height: 10),
                  Text('\$${balance.toStringAsFixed(2)}',
                      style: const TextStyle(
                          fontSize: 32, fontWeight: FontWeight.bold,
                          color: Color(0xFFD4AF37))),
                ],
              ),
            ),
          ),
          Row(
            children: [
              moneyCard('Income', income, Colors.green, Icons.arrow_downward),
              moneyCard('Expenses', expenses, Colors.redAccent, Icons.arrow_upward),
            ],
          ),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: onAdd,
            icon: const Icon(Icons.add),
            label: const Text('Add Transaction'),
          ),
          OutlinedButton.icon(
            onPressed: onHistory,
            icon: const Icon(Icons.history),
            label: const Text('View Transactions'),
          ),
        ],
      ),
    );
  }
}
