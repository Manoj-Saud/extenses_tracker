import 'package:expenses_tracker/expenses%20tras/provider/transaction_procider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


class TransactionsList extends StatefulWidget {
  const TransactionsList({super.key});

  @override
  State<TransactionsList> createState() => _TransactionsListState();
}

class _TransactionsListState extends State<TransactionsList> {
  @override
  Widget build(BuildContext context) {
final transactionProvider = Provider.of< TransactionProvider>(context);
    return ListView.builder(
      itemCount: transactionProvider.transactions.length,
      itemBuilder:(ctx, index){
      final tx = transactionProvider.transactions[index];
      return GestureDetector(
        onLongPress: (){
          transactionProvider.removeTransactions(tx.id);
                  },
                child: ListTile(
                  title: Text(tx.title),
                  subtitle: Text(tx.date.toString()),
                  trailing: Text('\$${tx.amount.toString()}', style: TextStyle(
                    color: tx.isIncome?Colors.green : Colors.red,
                    fontWeight: FontWeight.bold,
                  ),),
                ),  
      );  
      }
       );
    
  }
}