import 'package:flutter/material.dart';

class MoneyToGetScreen extends StatefulWidget {
  @override
  _MoneyToGetScreenState createState() => _MoneyToGetScreenState();
}

class _MoneyToGetScreenState extends State<MoneyToGetScreen> {
  List<Map<String, dynamic>> list = [
    {"name": "Rahul", "amount": 2000, "paid": false},
    {"name": "Asha", "amount": 1500, "paid": true},
  ];

  TextEditingController nameC = TextEditingController();
  TextEditingController amountC = TextEditingController();

  void addItem() {
    showDialog(
      context: context,
      builder:
          (_) => AlertDialog(
            title: Text("Add Entry"),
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
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            itemCount: list.length,
            itemBuilder: (context, index) {
              return CheckboxListTile(
                title: Text(list[index]['name']),
                subtitle: Text("₹${list[index]['amount']}"),
                value: list[index]['paid'],
                onChanged: (val) {
                  setState(() => list[index]['paid'] = val!);
                },
              );
            },
          ),
        ),

        // Floating Action Button replacement
        SizedBox(
          height: 60,
          child: Align(
            alignment: Alignment.bottomRight,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: FloatingActionButton(
                onPressed: addItem,
                child: Icon(Icons.add),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
