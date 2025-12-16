import 'package:expense_app/model/expense.dart';

// A more diverse list of expenses
List<Expense> expenses = [
  // FOOD
  Expense(
    title: "Weekly Groceries",
    amount: 85.50,
    category: ExpenseType.FOOD,
    date: DateTime.now().subtract(const Duration(days: 1)),
  ),
  Expense(
    title: "Coffee Shop",
    amount: 4.25,
    category: ExpenseType.FOOD,
    date: DateTime.now().subtract(const Duration(hours: 3)),
  ),
  Expense(
    title: "Dinner with friends",
    amount: 45.00,
    category: ExpenseType.FOOD,
    date: DateTime.now().subtract(const Duration(days: 4)),
  ),

  // TRAVEL
  Expense(
    title: "Train Ticket (Commute)",
    amount: 12.80,
    category: ExpenseType.TRAVEL,
    date: DateTime.now().subtract(const Duration(hours: 5)),
  ),
  Expense(
    title: "Gas Refill",
    amount: 55.00,
    category: ExpenseType.TRAVEL,
    date: DateTime.now().subtract(const Duration(days: 2)),
  ),
  Expense(
    title: "Taxi to Airport",
    amount: 22.50,
    category: ExpenseType.TRAVEL,
    date: DateTime.now().subtract(const Duration(days: 10)),
  ),

  // LEISURE
  Expense(
    title: "Cinema Tickets",
    amount: 25.00,
    category: ExpenseType.LEISURE,
    date: DateTime.now().subtract(const Duration(days: 1)),
  ),
  Expense(
    title: "New Book",
    amount: 15.99,
    category: ExpenseType.LEISURE,
    date: DateTime.now().subtract(const Duration(days: 6)),
  ),
];
