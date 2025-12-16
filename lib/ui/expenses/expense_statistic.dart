import 'package:expense_app/model/expense.dart';
import 'package:flutter/material.dart';

class ExpenseStatistic extends StatelessWidget {
  const ExpenseStatistic({super.key, required this.statisticData});
  final Map<ExpenseType, double> statisticData;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 20,
      children: [
        ...statisticData.entries.map(
          (entry) => StatisticCard(type: entry.key, totalAmount: entry.value),
        ),
      ],
    );
  }
}

class StatisticCard extends StatelessWidget {
  const StatisticCard({
    super.key,
    required this.type,
    required this.totalAmount,
  });
  final ExpenseType type;
  final double totalAmount;

  IconData get iconData {
    switch (type) {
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

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 5,
      children: [Text("${totalAmount.toStringAsFixed(2)}\$"), Icon(iconData)],
    );
  }
}
