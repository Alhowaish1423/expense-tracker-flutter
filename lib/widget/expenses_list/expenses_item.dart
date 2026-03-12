// this class is used to ready the the content of a single expens to print it in the expenses_list class

import 'package:flutter/material.dart';
import 'package:third_app/models/expense.dart';

class ExpensesItem extends StatelessWidget {
  const ExpensesItem(this.expense, {super.key});

  // to reseve a expense ( date , tital , amount , ets)
  final Expense expense;

  @override
  Widget build(BuildContext context) {
    // this Card widget ust to display the content in a nice Card look
    // used for styling porpses
    return Card(
      child:
          // we usd wrap the text with padding because the card widget dose not have a padding argument
          // padding is the internal space
          Padding(
        padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 16),
        // here we want to outpout all the expense atteribute not just the title , so we used the colume
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,// will shift the card text to the left 
          children: [
            Text(expense.title, 
            style: Theme.of(context).textTheme.titleLarge), //this will take the theme of the text form the main class (titleLarge object in the main class)
            const SizedBox(height: 4),

            Row(
              children: [
                // to add $ into the string
                Text(
                    '\$ ${(expense.amount).toStringAsFixed(2)} ' /* 12.2395 -> 12.23 */),

                // its puts bettwen a column and row widget to take all the space bettwen them

                const Spacer(),

                // to gruob the date and category togather also but it in the right cornar of the card(box)
                Row(
                  children: [
                    Icon(categoryIcons[expense.category]),
                    const SizedBox(width: 10),
                    Text(expense.formattedTime),
                  ],
                ),

                //
              ],
            ),
            // Text(expense.title),
            // Text((expense.amount).toString()),
            // Text((expense.date).toString()),
            // Text((expense.category).toString())
          ],
        ),
      ),
    );
  }
}
