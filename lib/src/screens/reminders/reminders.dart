import 'package:flutter/material.dart';

class ReminderHomeScreen extends StatefulWidget {
  @override
  _ReminderHomeScreenState createState() => _ReminderHomeScreenState();
}

class _ReminderHomeScreenState extends State<ReminderHomeScreen> {
  List<String> reminders = ["Pay bills", "Call mom"];
  TextEditingController controller = TextEditingController();

  void addReminder() {
    showDialog(
      context: context,
      builder:
          (_) => AlertDialog(
            title: Text("Add Reminder"),
            content: TextField(
              controller: controller,
              decoration: InputDecoration(hintText: "Enter reminder"),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  controller.clear();
                  Navigator.pop(context);
                },
                child: Text("Cancel"),
              ),
              ElevatedButton(
                onPressed: () {
                  if (controller.text.trim().isNotEmpty) {
                    setState(() {
                      reminders.add(controller.text.trim());
                    });
                  }
                  controller.clear();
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
        Container(
          padding: EdgeInsets.all(16),
          alignment: Alignment.centerLeft,
          child: Text(
            "Reminders",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
        ),

        Expanded(
          child: ListView.builder(
            itemCount: reminders.length,
            itemBuilder: (context, index) {
              return ListTile(
                title: Text(reminders[index]),
                trailing: IconButton(
                  icon: Icon(Icons.delete),
                  onPressed: () {
                    setState(() => reminders.removeAt(index));
                  },
                ),
              );
            },
          ),
        ),

        SizedBox(
          height: 70,
          child: Align(
            alignment: Alignment.bottomRight,
            child: Padding(
              padding: EdgeInsets.all(16),
              child: FloatingActionButton(
                onPressed: addReminder,
                child: Icon(Icons.add),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
