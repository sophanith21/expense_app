import 'package:expense_app/model/expense.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ExpensesList extends StatelessWidget {
  const ExpensesList({
    super.key,
    required this.expenseList,
    required this.handleFilter,
    required this.filterType,
    required this.removeExpenseItem,
  });

  final List<Expense> expenseList;
  final ValueChanged<ExpenseType?> handleFilter;
  final MapEntry<int, Function>? Function(String) removeExpenseItem;
  final ExpenseType? filterType;

  Widget? itemWidget(BuildContext context, int index) {
    return ExpenseItem(
      expense: expenseList[index],
      removeExpenseItem: removeExpenseItem,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 10,
      children: [
        DropdownButton<ExpenseType?>(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          borderRadius: BorderRadius.circular(12),
          hint: const Text("Filter"),
          value: filterType,
          items: const [
            DropdownMenuItem(
              value: ExpenseType.FOOD,
              child: Text("Filter by food"),
            ),
            DropdownMenuItem(
              value: ExpenseType.LEISURE,
              child: Text("Filter by leisure"),
            ),
            DropdownMenuItem(
              value: ExpenseType.TRAVEL,
              child: Text("Filter by travel"),
            ),
            DropdownMenuItem(
              value: ExpenseType.WORK,
              child: Text("Filter by work"),
            ),
            DropdownMenuItem(value: null, child: Text("No filter")),
          ],
          onChanged: handleFilter,
        ),
        Expanded(
          child: expenseList.isNotEmpty
              ? ListView.builder(
                  itemCount: expenseList.length,
                  itemBuilder: itemWidget,
                )
              : Center(
                  child: const Text("No EXPENSES found. Start adding some!"),
                ),
        ),
      ],
    );
  }
}

class ExpenseItem extends StatelessWidget {
  const ExpenseItem({
    super.key,
    required this.expense,
    required this.removeExpenseItem,
  });
  final MapEntry<int, Function>? Function(String) removeExpenseItem;

  String get formattedDate => DateFormat('MM/dd/yyyy').format(expense.date);
  IconData get expenseIcon {
    switch (expense.category) {
      case ExpenseType.FOOD:
        return Icons.dinner_dining;
      case ExpenseType.LEISURE:
        return Icons.movie;
      case ExpenseType.TRAVEL:
        return Icons.travel_explore;
      case ExpenseType.WORK:
        return Icons.work;
    }
  }

  final Expense expense;

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey(expense.id),
      direction: DismissDirection.endToStart,
      onDismissed: (DismissDirection direction) {
        MapEntry<int, Function>? addBack = removeExpenseItem(expense.id);
        ScaffoldMessenger.of(context).clearSnackBars();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${expense.title} removed'),
            duration: const Duration(seconds: 3),
            action: SnackBarAction(
              label: 'Undo',
              onPressed: () {
                if (addBack != null) {
                  addBack.value(newExpense: expense, index: addBack.key);
                }
              },
            ),
          ),
        );
      },
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(3.0),
          child: ListTile(
            title: Text(
              expense.title,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text('\$${expense.amount.toStringAsFixed(2)}'),
            trailing: Row(
              spacing: 10,
              mainAxisSize: MainAxisSize.min,
              children: [Icon(expenseIcon), Text(formattedDate)],
            ),
          ),
        ),
      ),
    );
  }
}
