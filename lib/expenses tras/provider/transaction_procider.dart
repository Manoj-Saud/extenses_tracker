import 'package:expenses_tracker/expenses%20tras/model/data_model.dart';
import 'package:flutter/material.dart';

class TransactionProvider with ChangeNotifier{
  final List<Transactions> _transactions =[];
//acquiring the private data to public data 
   List<Transactions> get transactions  =>_transactions ;
// for sum of total icomes
double get totalIncome => _transactions.where((tx)=> tx.isIncome).fold(0,(sum ,tx)=> sum+tx.amount);


// same bt easy for me
// double get totalIncome {
//   double sum = 0;
//   for (var transaction in _transactions) {
//     if (transaction.isIncome == true) {
//       sum = sum + transaction.amount;
//     }
//   }
//   return sum;
// }
// for calculating total expensese
double get totalExpenses => _transactions.where((tx)=> !tx.isIncome).fold(0,(sum ,tx)=> sum+tx.amount);

// for calcualting remaing balance
double get remaingBalance => totalIncome - totalExpenses;

// if adding new transactions
void addTransactions(String title, double amount, bool isIncome) {
  final newTransactions = Transactions(
      id: DateTime.now().toString(),
      title: title,
      amount: amount,
      date: DateTime.now(),
      isIncome: isIncome);

  _transactions.insert(0, newTransactions);
  notifyListeners();
}

   // delete the transactions
    void removeTransactions(String id){
      _transactions.removeWhere((tx) => tx.id == id);
      notifyListeners();

    
}

}