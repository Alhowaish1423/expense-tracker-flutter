// the purpus of this class is to take list of expense and print it out ( print a list of expenses not a single expense ) by using  ExpensesItem()

import 'package:flutter/material.dart';
import 'package:third_app/models/expense.dart';
import 'package:third_app/widget/expenses_list/expenses_item.dart';

class ExpensesList extends StatelessWidget {
  const ExpensesList(
      {super.key, required this.expenses, required this.onRemoveExpense});
  final List<Expense> expenses;
  final void Function(Expense expense) onRemoveExpense;
  @override
  Widget build(BuildContext context) {
    // this ListView is used just like colum but it better for outputing lists , because it better pformens. also the ListViwe will make it scrolable by defult
    // .builder -- it will display the llist that have been called only so that if thier 100000 list it will display only the colled one so that the porgram dose not crash
    // => just like retern #########  (){ retern Text } === () => Text
    return ListView.builder(
      itemCount: expenses.length,
      // now the itemBulider will display the every expense in the retern section  itemBuilder: (ctx, index) => Text(expenses[index].title),);  here insted of the text widget
      itemBuilder: (ctx, index) => Dismissible(
          key: ValueKey(expenses[index]),
          // Theme.of(context).colorScheme.error it will use the color of the kColorScheme from the main class
          background: Container(
            color: Theme.of(context).colorScheme.error, // or you can simply make it  const Color.fromARGB(255, 255, 0, 0),
            margin: Theme.of(context).cardTheme.margin,// it will make the red color start form the same card margin not form the start of the screen 
          ),
          child: ExpensesItem(expenses[index]),
          // because the onDismissed need a direction type not asepet functions so we wrip the function with direction
          onDismissed: (direction) {
            onRemoveExpense(expenses[index]);
          }),
    );
  }
}
