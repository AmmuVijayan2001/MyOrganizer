import 'package:flutter/material.dart';
import 'package:remindmytodo/src/screens/expenses/toget.dart';
import 'package:remindmytodo/src/screens/expenses/topay.dart';

class ExpenseHomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(16),
            alignment: Alignment.centerLeft,
            child: Text(
              "Expenses",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),
          TabBar(
            labelColor: Colors.blue,
            unselectedLabelColor: Colors.black,
            tabs: const [Tab(text: "To Pay"), Tab(text: "To Get")],
          ),
          Expanded(
            child: TabBarView(
              children: [MoneyToPayScreen(), MoneyToGetScreen()],
            ),
          ),
        ],
      ),
    );
  }
}
