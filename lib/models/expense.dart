import 'package:flutter/material.dart';

import 'package:uuid/uuid.dart';
import 'package:intl/intl.dart';

const uuid = Uuid();

final formatter = DateFormat.yMd();

enum Category { food, gas, travel, fun }

final categoryIcons = {
  Category.food: Icons.fastfood,
  Category.gas: Icons.local_gas_station,
  Category.travel: Icons.airplanemode_active,
  Category.fun: Icons.sports_esports,
};

class Expense {
  Expense(
      {required this.title,
      required this.amount,
      required this.date,
      required this.category})
      //this is how to wright inishilizer
      : id = uuid.v4();

  final String id;
  final String title;
  final double amount;
  final DateTime date;
  //final String category;  the type String for this atterbuite is too flixable and it maybe will couse an erorres in the future
  // so we will use a fixed string list and the user must choose betwen them only
  final Category category;

  String get formattedTime {
    return formatter.format(date);
  }
}

class ExpenseBucket {
  const ExpenseBucket({required this.category, required this.expenses});

  ExpenseBucket.forCategory(List<Expense> allExpenses, this.category)
      : expenses = allExpenses
            .where((expense) => expense.category == category)
            .toList();

  final Category category;
  final List<Expense> expenses;

  double get totalExpenses {
    double sum = 0; 

    for (final expense in expenses) {
      sum = sum + expense.amount;
    }
    return sum;
  }
}
