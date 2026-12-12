
import 'package:flutter/material.dart';

import 'models/transaction.dart';
import 'screens/home_screen.dart';
import 'screens/add_transaction_screen.dart';
import 'screens/transactions_screen.dart';
import 'screens/budget_screen.dart';
import 'screens/savings_screen.dart';
import 'screens/reports_screen.dart';
import 'widgets/bottom_navigation.dart';

void main() {
  runApp(const PocketPlanApp());
}

class PocketPlanApp extends StatelessWidget {
  const PocketPlanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PocketPlan',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF101522),
        primaryColor: const Color(0xFFD4AF37),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFD4AF37),
          secondary: Color(0xFFD4AF37),
        ),
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedIndex = 0;

  final List<Transaction> transactions = [];

  double budget = 1000;
  double savingsGoal = 5000;
  double savedAmount = 0;

  double get totalIncome {
    return transactions
        .where((item) => item.type == 'Income')
        .fold(0.0, (sum, item) => sum + item.amount);
  }

  double get totalExpenses {
    return transactions
        .where((item) => item.type == 'Expense')
        .fold(0.0, (sum, item) => sum + item.amount);
  }

  double get balance => totalIncome - totalExpenses;

  Future<void> addTransaction() async {
    final result = await Navigator.push<Transaction>(
      context,
      MaterialPageRoute(
        builder: (context) => const AddTransactionScreen(),
      ),
    );

    if (result != null) {
      setState(() {
        transactions.add(result);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      HomeScreen(
        balance: balance,
        income: totalIncome,
        expenses: totalExpenses,
        onAdd: addTransaction,
        onHistory: () {
          setState(() {
            selectedIndex = 1;
          });
        },
      ),

      TransactionsScreen(
        transactions: transactions,
      ),

      BudgetScreen(
        budget: budget,
        expenses: totalExpenses,
        onBudgetChanged: (value) {
          setState(() {
            budget = value;
          });
        },
      ),

      SavingsScreen(
        goal: savingsGoal,
        saved: savedAmount,
        onGoalChanged: (value) {
          setState(() {
            savingsGoal = value;
          });
        },
        onSavedChanged: (value) {
          setState(() {
            savedAmount = value;
          });
        },
      ),

      ReportsScreen(
        income: totalIncome,
        expenses: totalExpenses,
      ),
    ];

    return Scaffold(
      body: IndexedStack(
        index: selectedIndex,
        children: screens,
      ),
      bottomNavigationBar: BottomNavigation(
        selectedIndex: selectedIndex,
        onItemSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
      ),
    );
  }
}
