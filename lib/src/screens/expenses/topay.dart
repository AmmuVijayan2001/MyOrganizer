import 'package:flutter/material.dart';

class MoneyToPayScreen extends StatefulWidget {
  @override
  _MoneyToPayScreenState createState() => _MoneyToPayScreenState();
}

class _MoneyToPayScreenState extends State<MoneyToPayScreen> {
  List<Map<String, dynamic>> list = [
    {"name": "Rent", "amount": 5000, "paid": false},
    {"name": "Electricity", "amount": 1200, "paid": true},
  ];

  TextEditingController nameC = TextEditingController();
  TextEditingController amountC = TextEditingController();

  void addItem() {
    showDialog(
      context: context,
      builder:
          (_) => AlertDialog(
            title: Text("Add Expense"),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameC,
                  decoration: InputDecoration(hintText: "Name"),
                ),
                TextField(
                  controller: amountC,
                  decoration: InputDecoration(hintText: "Amount"),
                  keyboardType: TextInputType.number,
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text("Cancel"),
              ),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    list.add({
                      "name": nameC.text,
                      "amount": int.tryParse(amountC.text) ?? 0,
                      "paid": false,
                    });
                  });
                  nameC.clear();
                  amountC.clear();
                  Navigator.pop(context);
                },
                child: Text("Save"),
              ),
            ],
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // List
        ListView.builder(
          padding: EdgeInsets.only(bottom: 80), // leave space for FAB
          itemCount: list.length,
          itemBuilder: (context, index) {
            return CheckboxListTile(
              title: Text(list[index]['name']),
              subtitle: Text("₹${list[index]['amount']}"),
              value: list[index]['paid'],
              onChanged: (val) => setState(() => list[index]['paid'] = val!),
            );
          },
        ),

        // FAB
        Positioned(
          bottom: 16,
          right: 16,
          child: FloatingActionButton(
            onPressed: addItem,
            child: Icon(Icons.add),
          ),
        ),
      ],
    );
  }
}
