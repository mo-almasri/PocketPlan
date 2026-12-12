import 'package:flutter/material.dart';
import 'models/transaction.dart';
import 'screens/home_screen.dart';
import 'screens/transactions_screen.dart';
import 'screens/budget_screen.dart';
import 'screens/savings_screen.dart';
import 'screens/reports_screen.dart';
import 'screens/add_transaction_screen.dart';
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
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF10131C),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFD4AF37),
          brightness: Brightness.dark,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF171D2B),
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
        cardTheme: const CardTheme(
          color: Color(0xFF171D2B),
          margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
  double monthlyBudget = 1000;
  double savingsGoal = 2000;
  double savedAmount = 500;

  double get totalIncome => transactions
      .where((item) => item.type == 'Income')
      .fold(0, (sum, item) => sum + item.amount);

  double get totalExpenses => transactions
      .where((item) => item.type == 'Expense')
      .fold(0, (sum, item) => sum + item.amount);

  double get balance => totalIncome - totalExpenses;

  void addTransaction(Transaction newTransaction) {
    setState(() {
      transactions.add(newTransaction);
    });
  }

  Future<void> openAddTransaction() async {
    final newTransaction = await Navigator.push<Transaction>(
      context,
      MaterialPageRoute(
        builder: (context) => const AddTransactionScreen(),
      ),
    );
    if (newTransaction != null) {
      addTransaction(newTransaction);
    }
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      HomeScreen(
        balance: balance,
        income: totalIncome,
        expenses: totalExpenses,
        onAdd: openAddTransaction,
        onHistory: () => setState(() => selectedIndex = 1),
      ),
      TransactionsScreen(transactions: transactions),
      BudgetScreen(
        budget: monthlyBudget,
        expenses: totalExpenses,
        onBudgetChanged: (value) => setState(() => monthlyBudget = value),
      ),
      SavingsScreen(
        goal: savingsGoal,
        saved: savedAmount,
        onGoalChanged: (value) => setState(() => savingsGoal = value),
        onSavedChanged: (value) => setState(() => savedAmount = value),
      ),
      ReportsScreen(income: totalIncome, expenses: totalExpenses),
    ];

    return Scaffold(
      body: SafeArea(child: screens[selectedIndex]),
      bottomNavigationBar: BottomNavigation(
        selectedIndex: selectedIndex,
        onItemSelected: (index) => setState(() => selectedIndex = index),
      ),
    );
  }
}
