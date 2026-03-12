import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:third_app/models/expense.dart';

class NewExpense extends StatefulWidget {
  const NewExpense({super.key, required this.onAddExpense});

  final void Function(Expense expense) onAddExpense;

  @override
  State<NewExpense> createState() {
    return _NewExpenseState();
  }
}

class _NewExpenseState extends State<NewExpense> {
// this is to save user input
  final _titalController = TextEditingController();
  final _amountController = TextEditingController();
  DateTime? _selectedDate;
  Category _selectedCategory = Category.gas;

// and must use this dispose function so the new expense screen come up again it will deleted the old user text
  @override
  void dispose() {
    _titalController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  void _presentDatePicker() async {
    final now = DateTime.now();
    // firstDate is the oldes date you can pick
    final FD = DateTime(now.year - 1, now.month, now.day);
    // firstDate is the last futrue date you can pick
    final LD = DateTime(now.year + 1, now.month, now.day);

    final pickedDate = await showDatePicker(
        context: context, initialDate: now, firstDate: FD, lastDate: LD);
    /*          // this will excute when the date has been picked or you can use async and await , it will wait until the user pick a date then it will store it in the pickedDate varable 

        .then((value) {
          
        });
  */

    setState(() {
      _selectedDate = pickedDate;
    });
  }

  void _submitExpenseData() {
    final enterdAmount = double.tryParse(_amountController
        .text); // .tryParse(" hwllo ") => null ,  .tryParse("32.64") => 32.64
    final amountIsInvalid = enterdAmount == null || enterdAmount < 0;

    // if any of these is ture ==> wrong input
    if (_titalController.text.trim().isEmpty ||
        amountIsInvalid ||
        _selectedDate == null) {
      showDialog(
          context: context,
          builder: (ctx) => AlertDialog(
                title: const Text('Are you Stupid?'),
                content: const Text(
                    'you have to enter the title and the amount and the date you pice of SHIT !'),
                actions: [
                  TextButton(
                      onPressed: () {
                        Navigator.pop(ctx);
                      },
                      child: const Text('I\'m not stopid'))
                ],
              ));

      return;
    }
    // to excute the function in the statefullwidget
    widget.onAddExpense(Expense(
        title: _titalController.text,
        amount: enterdAmount,
        date: _selectedDate!,
        category: _selectedCategory));

        Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16,64,16,16),
      child: Column(
        children: [
          // so the user can enter text
          TextField(
            maxLength: 50,
            // when the user cilck to type , the kybord will be the defult one not the phone call keybord
            keyboardType: TextInputType.text,
            decoration: const InputDecoration(
                label: Text('title'),
                prefixText: 'optional ',
                prefixStyle:
                    TextStyle(color: Color.fromARGB(255, 171, 171, 171))),
            // onChanged: functun  ======== this onchanged will store the text you enterd to a varable in a functoun see vid 109

            controller: _titalController,
          ),

          Row(
            children: [
              Expanded(
                child: TextField(
                  // maxLength: 50,
                  // when the user cilck to type , the kybord will be the defult one not the phone call keybord
                  keyboardType: TextInputType.number,
                  controller: _amountController,
                  decoration: const InputDecoration(
                    label: Text('amount'),
                    prefixText: '\$',
                    prefixStyle: TextStyle(
                      color: Color.fromARGB(255, 171, 171, 171),
                    ),
                  ),
                  // onChanged: functun  ======== this onchanged will store the text you enterd to a varable in a functoun see vid 109
                ),
              ),
              const SizedBox(
                width: 16,
              ),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(_selectedDate == null
                        ? 'No Date Selected'
                        : formatter.format(
                            _selectedDate!)), // the ! to till the system that the varable will not be null
                    IconButton(
                        onPressed: _presentDatePicker,
                        icon: const Icon(Icons.edit_calendar_sharp))
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 20,
          ),
          Row(
            children: [
              DropdownButton(
                  //the value which it will display
                  value: _selectedCategory,
                  //to list ALL THE cateory items in the dropdown button
                  items: Category
                      .values // the .map(category) any name you can put in here you don't have to use the category name
                      .map((category) => DropdownMenuItem(
                             value: category,
                             child: Text(category.name.toUpperCase()),
                          ))
                      .toList(),

                  // when select a catagory
                  onChanged: (value) {
                    if (value == null) {
                      return;
                    }
                    // it will run the DropdownButton code again if the user selects anothr value
                    setState(() {
                      _selectedCategory = value;
                    });
                  }),
              const Spacer(),
              ElevatedButton(
                  onPressed: _submitExpenseData,
                  child: const Text('save data')),
              TextButton(
                  onPressed: () {
                    Navigator.pop(
                        context); // it will get out of the current context (((( the new expense secreen ))))
                  },
                  child: const Text('cancel'))
            ],
          )
        ],
      ),
    );
  }
}
