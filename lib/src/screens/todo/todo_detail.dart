import 'package:flutter/material.dart';

class TodoDetailsScreen extends StatefulWidget {
  final String date;
  final List<Map<String, dynamic>> tasks;

  const TodoDetailsScreen({required this.date, required this.tasks});

  @override
  _TodoDetailsScreenState createState() => _TodoDetailsScreenState();
}

class _TodoDetailsScreenState extends State<TodoDetailsScreen> {
  late List<Map<String, dynamic>> tasks;

  @override
  void initState() {
    super.initState();
    tasks = List<Map<String, dynamic>>.from(widget.tasks);
  }

  void toggleTask(int index) {
    setState(() {
      tasks[index]['completed'] = !(tasks[index]['completed'] ?? false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Tasks for ${widget.date}"),
        backgroundColor: Colors.blue,
        actions: [
          IconButton(
            icon: Icon(Icons.save),
            onPressed: () {
              Navigator.pop(context, tasks);
            },
          ),
        ],
      ),
      body:
          tasks.isEmpty
              ? Center(child: Text("No tasks"))
              : ListView.builder(
                itemCount: tasks.length,
                itemBuilder: (_, index) {
                  final task = tasks[index];

                  // Make sure the key is 'title'
                  final taskTitle = task['title'] ?? '';

                  return ListTile(
                    title: Text(
                      taskTitle,
                      style: TextStyle(
                        decoration:
                            (task['completed'] ?? false)
                                ? TextDecoration.lineThrough
                                : TextDecoration.none,
                      ),
                    ),
                    leading: Checkbox(
                      value: task['completed'] ?? false,
                      onChanged: (_) => toggleTask(index),
                    ),
                  );
                },
              ),
    );
  }
}
