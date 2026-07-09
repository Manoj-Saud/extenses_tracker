import 'package:expenses_tracker/expenses%20tras/provider/transaction_procider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SummaryPage extends StatefulWidget {
  const SummaryPage({super.key});

  @override
  State<SummaryPage> createState() => _SummaryPageState();
}

class _SummaryPageState extends State<SummaryPage> {
  @override
  Widget build(BuildContext context) {
     final transactionProvider = Provider.of< TransactionProvider>(context);

    return Card(
    margin: EdgeInsets.all(12),
    child: Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          Text("Monthly Summary", style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 15,
          ),),
          SizedBox(height: 5),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
             Text('Total Incomes: \$${transactionProvider.totalIncome.toStringAsFixed(2)}', style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.green,
                      ),),

               Text('Total Expenses: \$${transactionProvider.totalExpenses.toStringAsFixed(2)}',  style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.redAccent,
          ),),
            ],
          ),
          SizedBox(height: 10,),
          Text("Remainig Balance : \$${transactionProvider.remaingBalance.toStringAsFixed(2)}", style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 17,
          ),)
        ],
      ),
    ),
    );
  }
}