import 'package:flutter/material.dart';
import '../../models/expense.dart';
import 'package:intl/intl.dart';

class ExpenseForm extends StatefulWidget {
  const ExpenseForm({super.key, required this.onExpenseCreated});
  final Function(Expense) onExpenseCreated;//Ex1


  @override
  State<ExpenseForm> createState() => _ExpenseFormState();
}

class _ExpenseFormState extends State<ExpenseForm> {
 
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();

  Category _selectedCategory = Category.food;
  DateTime? _selectedDate;

  @override
  void dispose(){
    super.dispose();

    _titleController.dispose();
    _amountController.dispose();
  }

  void _presentDatePicker() async{
    final now = DateTime.now();
    final firstDate = DateTime(now.year -1,now.month,now.day);
    final pickedDate = await showDatePicker(
    context: context, 
    initialDate: now,
    firstDate: firstDate, 
    lastDate: now);

    if (pickedDate !=null){
      setState(() {
        _selectedDate = pickedDate;
      });
    }
  }

  void onCreate() {
    //  1 Build an expense
    String  title = _titleController.text;
    double? amount = double.tryParse(_amountController.text);             // for now..
    // Category category =Category.food;   // for now..
    Category category = _selectedCategory;
    // DateTime date = DateTime.now();
    DateTime date = _selectedDate ?? DateTime.now();
    
    // ignore: unused_local_variable
    Expense newExpense = Expense(title: title, amount: amount ?? 0, date: date, category: category);


    // TODO YOUR CODE HERE
    widget.onExpenseCreated(newExpense);
    Navigator.pop(context);

  }
  
  void onCancel() {
   
    // Close the modal
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            controller: _titleController,
            decoration: InputDecoration(label: Text("Title")),
            maxLength: 50,
          ),
            TextField(
            controller: _amountController,
            decoration: InputDecoration(label: Text("Amount"), prefixText: '\$',),
            maxLength: 50,
            keyboardType: TextInputType.number,
          ),
          SizedBox(height: 20),

          Row(children: [
            Expanded(child: Row(
              children: [
                Text(_selectedDate == null ? 'No date selected' : DateFormat.yMd().format(_selectedDate!)),
                IconButton(onPressed: _presentDatePicker, icon: Icon(Icons.calendar_month))
              ],
            ))

          ],),

          Row(children: [
            Text('Category: '),
            SizedBox(width: 10),
            DropdownButton<Category>(
                value: _selectedCategory,
                
                items: Category.values.map((category) {
                  return DropdownMenuItem<Category>(
                    value: category,
                    child: Text(category.name.toUpperCase()),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      _selectedCategory = value;
                    });
                  }
                },
              ),
          ],),//Ex-3
          
          Row(
             children: [
              
              ElevatedButton(onPressed: onCancel, child: Text("Cancel")),
              SizedBox(width: 10,),
              ElevatedButton(onPressed: onCreate, child: Text("Create")),
             ],
           ),
        ],
      ),
    );
  }
}
