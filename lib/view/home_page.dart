import 'package:expenses_tracker/expenses%20tras/widgets/add_trasn.dart';
import 'package:expenses_tracker/expenses%20tras/widgets/summary_page.dart';
import 'package:expenses_tracker/expenses%20tras/widgets/transactions_list.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Expenses Tracker"),
      ),
      body: Column(
        children: [
          Expanded(child: TransactionsList()),
          SummaryPage(),
        ],
      ),
      floatingActionButton: FloatingActionButton(onPressed: (){
        showModalBottomSheet(context: context, builder: (_)=>AddTransactions());
      },
      child: Icon(Icons.add),
      
      ),
    );
  }
}