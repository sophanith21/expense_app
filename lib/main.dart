import 'package:expense_app/data/expense_data.dart';
import 'package:expense_app/model/expense.dart';
import 'package:expense_app/ui/expenses/expense_screen.dart';
import 'package:flutter/material.dart';

class ExpenseApp extends StatelessWidget {
  const ExpenseApp(this.initList, {super.key});
  final List<Expense> initList;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ExpenseScreen(initList: initList),
    );
  }
}

void main() {
  runApp(ExpenseApp(expenses));
}
