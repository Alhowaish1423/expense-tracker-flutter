// this is the main class

import 'package:flutter/material.dart';
import 'package:third_app/widget/chart/chart.dart';
import 'package:third_app/widget/expenses_list/expenses_list.dart';
import 'package:third_app/models/expense.dart';
import 'package:third_app/widget/new_expense.dart';

class Expenses extends StatefulWidget {
  const Expenses({super.key});

  @override
  State<Expenses> createState() {
    return _ExpensesState();
  }
}

class _ExpensesState extends State<Expenses> {
  final List<Expense> _regesterdExpenses = [
    // Expense(
    //     title: 'game',
    //     amount: 69.99,
    //     date: DateTime.now(),
    //     category: Category.fun),
    // Expense(
    //     title: 'albake',
    //     amount: 17,
    //     date: DateTime.now(),
    //     category: Category.food)
  ];

  void _openAddExpenseOverlay() {
    // this will make the add button opens another page
    showModalBottomSheet(
        isScrollControlled:
            true, // this will make the page take the full secreen
        context: context,
        builder: (context) {
          // or you can ues (ctx) => Text('heloooooo');
          return NewExpense(
            onAddExpense: _addExpense,
          );
        });
  }

// this function is to add an new expense to the list
// we will take this function and send it to the new_expense class so the we can use it there
  void _addExpense(Expense expense) {
    setState(() {
      _regesterdExpenses.add(expense);
    });
  }

  void _removeExpense(Expense expense) {
    final indexOfExpense = _regesterdExpenses.indexOf(expense);
    setState(() {
      _regesterdExpenses.remove(expense);
    });
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 4),
        content: const Text('expnese deleted'),
        action: SnackBarAction(
            label: 'إلغاء الحذف',
            onPressed: () {
              setState(() {
                _regesterdExpenses.insert(indexOfExpense, expense);
              });
            }),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget mainContent = const Center(
        child: Text('No Expnese avalible, click the + to add Expnses'));

    if (_regesterdExpenses.isNotEmpty) {
      mainContent = ExpensesList(
        expenses: _regesterdExpenses,
        onRemoveExpense: _removeExpense,
      );
    }

    // scaffold is to make a whaite screen
    return Scaffold(
      //const Text('first part (the AppBar)'),
      appBar: AppBar(
        title: const Text('first part (the AppBar)'),
        actions: [
          IconButton(
              onPressed: _openAddExpenseOverlay, icon: const Icon(Icons.add))
        ],
       // backgroundColor: const Color.fromARGB(255, 0, 136, 255) used in the main class
      ),
      body: Column(
        children: [
          //const Text('second part (the chart of expenses)'),
          Chart(expenses: _regesterdExpenses),

          //  const Text('third part (the list of expenses)'),
          // we wrap the Expenseslist with expanded because we have a column insied a column and it will display nothing
          // column line 32 and in expenseslist thier a listView (like colume) we can solve this problem using Expanded widget
          Expanded(child: mainContent),
        ],
      ),
    );
  }
}
