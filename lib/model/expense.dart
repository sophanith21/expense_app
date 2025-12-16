import 'package:uuid/uuid.dart';

Uuid uuid = Uuid();

enum ExpenseType { FOOD, TRAVEL, LEISURE, WORK }

class Expense {
  final String id;
  final String title;
  final double amount;
  final DateTime date;
  final ExpenseType category;

  Expense({
    String? id,
    required this.title,
    required this.amount,
    required this.category,
    required this.date,
  }) : id = id ?? uuid.v4();
}
