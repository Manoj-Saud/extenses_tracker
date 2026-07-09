import 'package:expenses_tracker/expenses%20tras/provider/transaction_procider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AddTransactions extends StatefulWidget {
  const AddTransactions({super.key});

  @override
  State<AddTransactions> createState() => _AddTransactionsState();
}

class _AddTransactionsState extends State<AddTransactions> {
  final _titleController = TextEditingController();
 final _amountController = TextEditingController();
bool _isIncome= true;

void submitData(){
final title = _titleController.text;
final amount =double.tryParse(_amountController.text)??0;


if(title.isEmpty || amount<=0) return;
Provider.of<TransactionProvider>(context, listen: false)
.addTransactions(title, amount ,_isIncome);
Navigator.pop(context);
}


  @override
  Widget build(BuildContext context) {
    return Padding(
padding: EdgeInsets.all(15),
child: Column(
  children: [
    TextField(
      controller: _titleController,
      decoration: InputDecoration(
        labelText: "Title "
      ),
    ),
    SizedBox(height: 10,),

 TextField(
      controller: _amountController,
      decoration: InputDecoration(
        labelText: "Amount "
      ),
    ),
    Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
Text("Income", style: TextStyle(
  color: _isIncome== true? Colors.green : Colors.black12,
),),

Switch(value: _isIncome, onChanged:(val){
  setState(() {
    _isIncome = val;
  });
}),

Text("Expenses", style: TextStyle(
    color: _isIncome== false? Colors.red : Colors.black12,

),),

      ],
    ),
    ElevatedButton(onPressed: submitData, child: Text("Add New "))
  ],
),
    );
  }
}