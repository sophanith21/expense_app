import 'package:expense_app/model/expense.dart';
import 'package:expense_app/ui/expenses/expense_form.dart';
import 'package:expense_app/ui/expenses/expense_list.dart';
import 'package:expense_app/ui/expenses/expense_statistic.dart';
import 'package:flutter/material.dart';

class ExpenseScreen extends StatefulWidget {
  const ExpenseScreen({super.key, required this.initList});

  final List<Expense> initList;
  @override
  State<ExpenseScreen> createState() => _ExpenseScreenState();
}

class _ExpenseScreenState extends State<ExpenseScreen> {
  List<Expense> registeredExpenses = [];
  List<Expense> get expenseList {
    switch (filterType) {
      case ExpenseType.FOOD:
        return registeredExpenses
            .where((e) => e.category == ExpenseType.FOOD)
            .toList();

      case ExpenseType.LEISURE:
        return registeredExpenses
            .where((e) => e.category == ExpenseType.LEISURE)
            .toList();

      case ExpenseType.TRAVEL:
        return registeredExpenses
            .where((e) => e.category == ExpenseType.TRAVEL)
            .toList();

      case ExpenseType.WORK:
        return registeredExpenses
            .where((e) => e.category == ExpenseType.WORK)
            .toList();
      default:
        return registeredExpenses;
    }
  }

  ExpenseType? filterType;

  @override
  void initState() {
    super.initState();
    registeredExpenses.addAll(widget.initList);
  }

  void filter(ExpenseType? type) {
    setState(() {
      filterType = type;
    });
  }

  void addNewExpense({required Expense newExpense, int? index}) {
    setState(() {
      if (index == null) {
        registeredExpenses.add(newExpense);
      } else {
        registeredExpenses.insert(index, newExpense);
      }
    });
  }

  MapEntry<int, Function>? removeExpenseItem(String expenseId) {
    int index = registeredExpenses.indexWhere((e) => e.id == expenseId);
    if (index != -1) {
      setState(() {
        registeredExpenses.removeAt(index);
      });
      return MapEntry(index, addNewExpense);
    }
    return null;
  }

  Map<ExpenseType, double> get statisticData {
    Map<ExpenseType, double> data = {};
    data[ExpenseType.FOOD] = 0;
    data[ExpenseType.LEISURE] = 0;
    data[ExpenseType.TRAVEL] = 0;
    data[ExpenseType.WORK] = 0;
    for (Expense expense in registeredExpenses) {
      switch (expense.category) {
        case ExpenseType.FOOD:
          data.update(ExpenseType.FOOD, (prev) => prev + expense.amount);
        case ExpenseType.LEISURE:
          data.update(ExpenseType.LEISURE, (prev) => prev + expense.amount);
        case ExpenseType.TRAVEL:
          data.update(ExpenseType.TRAVEL, (prev) => prev + expense.amount);
        case ExpenseType.WORK:
          data.update(ExpenseType.WORK, (prev) => prev + expense.amount);
      }
    }
    return data;
  }

  Future<void> onAddPress() async {
    Expense? newExpense = await showModalBottomSheet<Expense>(
      context: context,
      builder: (BuildContext context) {
        // You'll need to make sure ExpensesForm is imported
        return const ExpensesForm();
      },
    );

    if (newExpense != null) {
      addNewExpense(newExpense: newExpense);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade100,
      appBar: AppBar(
        title: const Text(
          "Ronan the BEst",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.blue,
        actions: [
          IconButton(icon: const Icon(Icons.add), onPressed: onAddPress),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: ExpenseStatistic(statisticData: statisticData),
            ),
            Expanded(
              child: ExpensesList(
                expenseList: expenseList,
                handleFilter: filter,
                filterType: filterType,
                removeExpenseItem: removeExpenseItem,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
