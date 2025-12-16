import 'package:expense_app/model/expense.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

class ExpensesForm extends StatefulWidget {
  const ExpensesForm({super.key});

  @override
  State<ExpensesForm> createState() => _ExpensesFormState();
}

class _ExpensesFormState extends State<ExpensesForm> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();
  ExpenseType expenseType = ExpenseType.FOOD;
  DateTime? date;

  String getDate() {
    if (date != null) {
      return "Date: ${DateFormat("MM/dd/yyyy").format(date!)}";
    }
    return "No date selected";
  }

  Future<void> onSubmit(BuildContext context) async {
    String title = _titleController.text;
    double? amount = double.tryParse(_amountController.text);
    if (title.isEmpty || amount == null) {
      return await showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text(
              'Empty Field Detected',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            content: Text('Please make sure to fill all the fields.'),
            actions: [
              TextButton(
                child: const Text('Understood'),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
            ],
          );
        },
      );
    }

    if (amount < 0) {
      return await showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return AlertDialog(
            title: const Text(
              'Invalid Amount',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            content: Text('The amount should not be negative.'),
            actions: [
              TextButton(
                child: const Text('Understood'),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
            ],
          );
        },
      );
    }

    Expense newExpense = Expense(
      title: _titleController.text,
      amount: double.parse(_amountController.text),
      category: expenseType,
      date: date ?? DateTime.now(),
    );
    Navigator.pop<Expense>(context, newExpense);
  }

  void onExpenseTypeChange(ExpenseType? newExpenseType) {
    if (newExpenseType != null) {
      setState(() {
        expenseType = newExpenseType;
      });
    }
  }

  Future<void> onSelectDate(BuildContext context) async {
    DateTime? newDate = await showDatePicker(
      context: context,
      firstDate: DateTime.now().subtract(const Duration(days: 365)),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (newDate != null) {
      setState(() {
        date = newDate;
      });
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(30),
      child: Column(
        spacing: 20,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            decoration: const InputDecoration(label: Text("Title")),
            maxLength: 50,
            controller: _titleController,
          ),
          Row(
            spacing: 10,
            children: [
              Expanded(
                child: TextField(
                  decoration: const InputDecoration(
                    label: Text("Amount"),
                    prefix: Text("\$ "),
                  ),
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'^-?\d*\.?\d*')),
                  ],
                  maxLength: 50,
                  controller: _amountController,
                ),
              ),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      getDate(),
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    IconButton(
                      onPressed: () => onSelectDate(context),
                      icon: const Icon(Icons.date_range),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              DropdownButton<ExpenseType>(
                hint: const Text("Category"),
                value: expenseType,
                onChanged: onExpenseTypeChange,
                items: [
                  DropdownMenuItem(
                    value: ExpenseType.FOOD,
                    child: Text(ExpenseType.FOOD.name),
                  ),
                  DropdownMenuItem(
                    value: ExpenseType.LEISURE,
                    child: Text(ExpenseType.LEISURE.name),
                  ),
                  DropdownMenuItem(
                    value: ExpenseType.TRAVEL,
                    child: Text(ExpenseType.TRAVEL.name),
                  ),
                  DropdownMenuItem(
                    value: ExpenseType.WORK,
                    child: Text(ExpenseType.WORK.name),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 10,
                children: [
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text("Cancel"),
                  ),
                  const SizedBox(height: 5),
                  ElevatedButton(
                    onPressed: () => onSubmit(context),
                    child: const Text("Save Expense"),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
