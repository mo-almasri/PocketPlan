class Transaction {
  String title;
  double amount;
  String category;
  String type;
  DateTime date;

  Transaction({
    required this.title,
    required this.amount,
    required this.category,
    required this.type,
    required this.date,
  });
}
